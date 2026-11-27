<?php

namespace App\Notifications;

use App\Models\Consultation;
use Illuminate\Bus\Queueable;
use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Notifications\Messages\MailMessage;
use Illuminate\Notifications\Notification;

class ConsultationRescheduledNotification extends Notification implements ShouldQueue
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
        $dermatologistName = $this->consultation->dermatologist->name ?? 'Your dermatologist';
        $newDate = $this->consultation->scheduled_at?->format('F j, Y \a\t g:i A') ?? 'TBD';

        return (new MailMessage)
            ->subject('Consultation Rescheduled - ' . $this->consultation->consultation_number)
            ->greeting('Hello ' . $notifiable->name . '!')
            ->line('Your consultation with Dr. ' . $dermatologistName . ' has been rescheduled.')
            ->line('New schedule: ' . $newDate)
            ->action('View Consultation', config('app.frontend_url', 'http://localhost:5173') . '/my-consultations/' . $this->consultation->id)
            ->line('If you have any concerns, please contact the clinic.');
    }

    public function toArray($notifiable)
    {
        return [
            'type' => 'consultation_rescheduled',
            'consultation_id' => $this->consultation->id,
            'consultation_number' => $this->consultation->consultation_number,
            'dermatologist_name' => $this->consultation->dermatologist->name ?? 'Dermatologist',
            'scheduled_at' => $this->consultation->scheduled_at?->toIso8601String(),
            'message' => 'Your consultation has been rescheduled to ' . ($this->consultation->scheduled_at?->format('M j, Y g:i A') ?? 'a new time') . '.',
        ];
    }
}
