<?php

namespace App\Notifications;

use App\Models\Consultation;
use Illuminate\Bus\Queueable;
use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Notifications\Messages\MailMessage;
use Illuminate\Notifications\Notification;

class ConsultationCompletedNotification extends Notification implements ShouldQueue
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

        return (new MailMessage)
            ->subject('Consultation Completed - ' . $this->consultation->consultation_number)
            ->greeting('Hello ' . $notifiable->name . '!')
            ->line('Your consultation with Dr. ' . $dermatologistName . ' has been completed.')
            ->line('The chat is now closed, but you can still view the conversation history.')
            ->action('View Consultation', config('app.frontend_url', 'http://localhost:5173') . '/consultations/' . $this->consultation->id)
            ->line('We hope you found the consultation helpful. Please rate your experience.');
    }

    public function toArray($notifiable)
    {
        return [
            'type' => 'consultation_completed',
            'consultation_id' => $this->consultation->id,
            'consultation_number' => $this->consultation->consultation_number,
            'dermatologist_name' => $this->consultation->dermatologist->name ?? 'Dermatologist',
            'message' => 'Your consultation has been completed. Please rate your experience.',
        ];
    }
}
