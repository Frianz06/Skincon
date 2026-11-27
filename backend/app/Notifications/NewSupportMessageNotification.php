<?php

namespace App\Notifications;

use App\Models\CrmConversation;
use App\Models\CrmMessage;
use Illuminate\Bus\Queueable;
use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Notifications\Notification;

class NewSupportMessageNotification extends Notification implements ShouldQueue
{
    use Queueable;

    protected $message;
    protected $conversation;

    public function __construct(CrmMessage $message, CrmConversation $conversation)
    {
        $this->message = $message;
        $this->conversation = $conversation;
    }

    public function via($notifiable)
    {
        return ['database'];
    }

    public function toArray($notifiable)
    {
        $senderName = $this->message->sender->name ?? 'Someone';
        $preview = $this->message->message_type === 'image'
            ? 'Sent an image'
            : (strlen($this->message->message) > 50
                ? substr($this->message->message, 0, 50) . '...'
                : $this->message->message);

        return [
            'type' => 'new_support_message',
            'conversation_id' => $this->conversation->id,
            'message_id' => $this->message->id,
            'sender_name' => $senderName,
            'sender_type' => $this->message->sender_type,
            'subject' => $this->conversation->subject,
            'preview' => $preview,
            'message' => $senderName . ': ' . $preview,
        ];
    }
}
