<?php

namespace App\Notifications;

use App\Models\Consultation;
use Illuminate\Bus\Queueable;
use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Notifications\Messages\MailMessage;
use Illuminate\Notifications\Notification;

class ConsultationCancelledNotification extends Notification implements ShouldQueue
{
    use Queueable;

    protected $consultation;
    protected $cancelledBy;

    public function __construct(Consultation $consultation, string $cancelledBy = 'user')
    {
        $this->consultation = $consultation;
        $this->cancelledBy = $cancelledBy;
    }

    public function via($notifiable)
    {
        return ['mail', 'database'];
    }

    public function toMail($notifiable)
    {
        $frontendUrl = config('app.frontend_url', 'http://localhost:5173');

        return (new MailMessage)
            ->subject('Consultation Cancelled - ' . $this->consultation->consultation_number)
            ->greeting('Hello ' . $notifiable->name . '!')
            ->line('A consultation has been cancelled.')
            ->line('**Consultation:** ' . $this->consultation->consultation_number)
            ->line('**Reason:** ' . ($this->consultation->cancellation_reason ?? 'No reason provided'))
            ->action('View Details', $frontendUrl . '/consultations/' . $this->consultation->id)
            ->line('If you have any questions, please contact support.');
    }

    public function toArray($notifiable)
    {
        return [
            'type' => 'consultation_cancelled',
            'consultation_id' => $this->consultation->id,
            'consultation_number' => $this->consultation->consultation_number,
            'cancelled_by' => $this->cancelledBy,
            'message' => 'Consultation ' . $this->consultation->consultation_number . ' has been cancelled.',
        ];
    }
}
