<?php

namespace App\Notifications;

use App\Models\Consultation;
use Illuminate\Bus\Queueable;
use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Notifications\Messages\MailMessage;
use Illuminate\Notifications\Notification;

class ConsultationBookedNotification extends Notification implements ShouldQueue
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
            : 'To be determined';

        return (new MailMessage)
            ->subject('New Consultation Request - ' . $this->consultation->consultation_number)
            ->greeting('Hello Dr. ' . $notifiable->name . '!')
            ->line('You have received a new consultation request.')
            ->line('**Patient:** ' . $this->consultation->patient->name)
            ->line('**Chief Complaint:** ' . $this->consultation->chief_complaint)
            ->line('**Scheduled:** ' . $scheduledAt)
            ->action('View Consultation', config('app.frontend_url', 'http://localhost:5173') . '/consultations/' . $this->consultation->id)
            ->line('Please review and accept the consultation at your earliest convenience.');
    }

    public function toArray($notifiable)
    {
        return [
            'type' => 'consultation_booked',
            'consultation_id' => $this->consultation->id,
            'consultation_number' => $this->consultation->consultation_number,
            'patient_name' => $this->consultation->patient->name,
            'chief_complaint' => $this->consultation->chief_complaint,
            'scheduled_at' => $this->consultation->scheduled_at?->toIso8601String(),
            'message' => 'New consultation request from ' . $this->consultation->patient->name,
        ];
    }
}
