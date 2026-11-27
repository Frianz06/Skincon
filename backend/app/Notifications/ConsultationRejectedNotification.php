<?php

namespace App\Notifications;

use App\Models\Consultation;
use Illuminate\Bus\Queueable;
use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Notifications\Messages\MailMessage;
use Illuminate\Notifications\Notification;

class ConsultationRejectedNotification extends Notification implements ShouldQueue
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
        $frontendUrl = config('app.frontend_url', 'http://localhost:5173');
        $dermatologistName = $this->consultation->dermatologist->name ?? 'The dermatologist';

        return (new MailMessage)
            ->subject('Consultation Declined - ' . $this->consultation->consultation_number)
            ->greeting('Hello ' . $notifiable->name . '!')
            ->line($dermatologistName . ' has declined your consultation request.')
            ->line('**Consultation:** ' . $this->consultation->consultation_number)
            ->line('**Reason:** ' . ($this->consultation->cancellation_reason ?? 'No reason provided'))
            ->action('Book Another Consultation', $frontendUrl . '/consultations')
            ->line('You can book a consultation with another dermatologist.');
    }

    public function toArray($notifiable)
    {
        return [
            'type' => 'consultation_rejected',
            'consultation_id' => $this->consultation->id,
            'consultation_number' => $this->consultation->consultation_number,
            'dermatologist_name' => $this->consultation->dermatologist->name ?? 'Dermatologist',
            'message' => 'Your consultation request has been declined by ' . ($this->consultation->dermatologist->name ?? 'the dermatologist') . '.',
        ];
    }
}
