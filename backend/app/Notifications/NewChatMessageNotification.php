<?php

namespace App\Notifications;

use App\Models\ConsultationMessage;
use Illuminate\Bus\Queueable;
use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Notifications\Notification;

class NewChatMessageNotification extends Notification implements ShouldQueue
{
    use Queueable;

    protected $message;

    public function __construct(ConsultationMessage $message)
    {
        $this->message = $message;
    }

    public function via($notifiable)
    {
        // Only database notification for chat messages (too frequent for email)
        return ['database'];
    }

    public function toArray($notifiable)
    {
        $senderName = $this->message->sender->name ?? 'Someone';
        $preview = $this->message->message_type === 'image'
            ? '📷 Sent an image'
            : (strlen($this->message->message) > 50
                ? substr($this->message->message, 0, 50) . '...'
                : $this->message->message);

        return [
            'type' => 'new_chat_message',
            'consultation_id' => $this->message->consultation_id,
            'message_id' => $this->message->id,
            'sender_name' => $senderName,
            'sender_type' => $this->message->sender_type,
            'message_type' => $this->message->message_type,
            'preview' => $preview,
            'message' => $senderName . ': ' . $preview,
        ];
    }
}
