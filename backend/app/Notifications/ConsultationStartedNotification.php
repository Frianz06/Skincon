<?php

namespace App\Notifications;

use App\Models\Consultation;
use Illuminate\Bus\Queueable;
use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Notifications\Messages\MailMessage;
use Illuminate\Notifications\Notification;

class ConsultationStartedNotification extends Notification implements ShouldQueue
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
            ->subject('Consultation Started - ' . $this->consultation->consultation_number)
            ->greeting('Hello ' . $notifiable->name . '!')
            ->line('Your consultation with Dr. ' . $dermatologistName . ' has started.')
            ->line('The chat is now open. You can send messages and images.')
            ->action('Join Chat', config('app.frontend_url', 'http://localhost:5173') . '/consultations/' . $this->consultation->id . '/chat')
            ->line('The dermatologist is ready to assist you.');
    }

    public function toArray($notifiable)
    {
        return [
            'type' => 'consultation_started',
            'consultation_id' => $this->consultation->id,
            'consultation_number' => $this->consultation->consultation_number,
            'dermatologist_name' => $this->consultation->dermatologist->name ?? 'Dermatologist',
            'message' => 'Your consultation has started! Chat is now open.',
        ];
    }
}
