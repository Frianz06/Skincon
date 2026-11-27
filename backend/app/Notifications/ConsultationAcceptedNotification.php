<?php

namespace App\Notifications;

use App\Models\Consultation;
use Illuminate\Bus\Queueable;
use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Notifications\Messages\MailMessage;
use Illuminate\Notifications\Notification;

class ConsultationAcceptedNotification extends Notification implements ShouldQueue
{
    use Queueable;

    protected $consultation;

    public function __construct(Consultation $consultation)
    {
        $this->consultation = $consultation;
    }

    public function via($notifiable)
    {
        return ['mail', 'database'];
    }

    public function toMail($notifiable)
    {
        $scheduledAt = $this->consultation->scheduled_at
            ? $this->consultation->scheduled_at->format('M d, Y \a\t g:i A')
            : 'To be confirmed';

        $dermatologistName = $this->consultation->dermatologist->name ?? 'Your dermatologist';

        return (new MailMessage)
            ->subject('Consultation Accepted - ' . $this->consultation->consultation_number)
            ->greeting('Hello ' . $notifiable->name . '!')
            ->line('Great news! Your consultation request has been accepted.')
            ->line('**Dermatologist:** Dr. ' . $dermatologistName)
            ->line('**Scheduled:** ' . $scheduledAt)
            ->line('**Consultation Fee:** ₱' . number_format($this->consultation->consultation_fee, 2))
            ->action('View Consultation', config('app.frontend_url', 'http://localhost:5173') . '/consultations/' . $this->consultation->id)
            ->line('The dermatologist will start the consultation at the scheduled time.');
    }

    public function toArray($notifiable)
    {
        return [
            'type' => 'consultation_accepted',
            'consultation_id' => $this->consultation->id,
            'consultation_number' => $this->consultation->consultation_number,
            'dermatologist_name' => $this->consultation->dermatologist->name ?? 'Dermatologist',
            'scheduled_at' => $this->consultation->scheduled_at?->toIso8601String(),
            'message' => 'Your consultation has been accepted by Dr. ' . ($this->consultation->dermatologist->name ?? 'your dermatologist'),
        ];
    }
}
