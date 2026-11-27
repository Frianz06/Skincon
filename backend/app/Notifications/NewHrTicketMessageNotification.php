<?php

namespace App\Notifications;

use App\Models\HrTicket;
use App\Models\HrTicketMessage;
use Illuminate\Bus\Queueable;
use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Notifications\Notification;

class NewHrTicketMessageNotification extends Notification implements ShouldQueue
{
    use Queueable;

    protected $message;
    protected $ticket;

    public function __construct(HrTicketMessage $message, HrTicket $ticket)
    {
        $this->message = $message;
        $this->ticket = $ticket;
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
            'type' => 'new_support_ticket_message',
            'ticket_id' => $this->ticket->id,
            'message_id' => $this->message->id,
            'sender_name' => $senderName,
            'sender_type' => $this->message->sender_type,
            'subject' => $this->ticket->subject,
            'preview' => $preview,
            'message' => $senderName . ': ' . $preview,
        ];
    }
}
