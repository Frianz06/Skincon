<?php

namespace App\Services;

use App\Models\Consultation;
use App\Models\ConsultationMessage;
use App\Models\CrmConversation;
use App\Models\CrmMessage;
use Carbon\Carbon;

/**
 * Acknowledges a waiting patient so they know roughly when a human will answer.
 *
 * One rule governs both chat systems: reply only when no automated reply has
 * been sent in this thread for QUIET_GAP_HOURS. That covers the patient's first
 * message (none exists yet) and a later chase-up, while keeping quiet when a
 * patient types several lines in a row or a human is already answering.
 */
class ChatAutoReplyService
{
    public const QUIET_GAP_HOURS = 12;

    public function replyToConsultation(Consultation $consultation): ?ConsultationMessage
    {
        // Chat only opens once a dermatologist is assigned, but never attribute
        // a message to nobody on a table that requires a sender.
        if (!$consultation->dermatologist_id) {
            return null;
        }

        $recentAutoReply = ConsultationMessage::where('consultation_id', $consultation->id)
            ->where('is_auto_reply', true)
            ->where('created_at', '>=', $this->quietGapStart())
            ->exists();

        if ($recentAutoReply) {
            return null;
        }

        return ConsultationMessage::create([
            'consultation_id' => $consultation->id,
            'sender_id' => $consultation->dermatologist_id,
            'sender_type' => 'dermatologist',
            'message_type' => ConsultationMessage::TYPE_TEXT,
            'is_auto_reply' => true,
            'message' => $this->consultationText($consultation),
            'is_read' => false,
        ]);
    }

    public function replyToSupport(CrmConversation $conversation): ?CrmMessage
    {
        $recentAutoReply = CrmMessage::where('conversation_id', $conversation->id)
            ->where('is_auto_reply', true)
            ->where('created_at', '>=', $this->quietGapStart())
            ->exists();

        if ($recentAutoReply) {
            return null;
        }

        return CrmMessage::create([
            'conversation_id' => $conversation->id,
            'sender_id' => $conversation->assigned_to, // null while unassigned
            'sender_type' => CrmMessage::SENDER_STAFF,
            'message_type' => CrmMessage::TYPE_TEXT,
            'is_auto_reply' => true,
            'message' => $this->supportText(),
            'is_read' => false,
        ]);
    }

    private function quietGapStart(): Carbon
    {
        return Carbon::now()->subHours(self::QUIET_GAP_HOURS);
    }

    /**
     * No "your consultation starts at X" variant: the chat stays locked until
     * the scheduled time passes, so by the time a patient can send anything
     * the appointment has already started.
     */
    private function consultationText(Consultation $consultation): string
    {
        $doctor = $consultation->dermatologist?->name;
        $who = $doctor ? "Dr. {$doctor}" : 'Your dermatologist';

        return "Thank you for your message. {$who} has been notified and will reply as soon as they "
            . "are available. If this is a medical emergency, please go to the nearest hospital. "
            . "This is an automated reply.";
    }

    private function supportText(): string
    {
        return 'Thank you for reaching out to clinic support. We have received your message and a '
            . 'member of our team will get back to you as soon as possible. This is an automated reply.';
    }
}
