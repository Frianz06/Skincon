<?php

namespace App\Notifications;

use App\Models\Consultation;
use Illuminate\Bus\Queueable;
use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Notifications\Messages\MailMessage;
use Illuminate\Notifications\Notification;

class PaymentConfirmedNotification extends Notification implements ShouldQueue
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
        return (new MailMessage)
            ->subject('Payment Received - ' . $this->consultation->consultation_number)
            ->greeting('Hello Dr. ' . $notifiable->name . '!')
            ->line('Payment has been received for consultation ' . $this->consultation->consultation_number)
            ->line('**Patient:** ' . $this->consultation->patient->name)
            ->line('**Amount:** ₱' . number_format($this->consultation->consultation_fee, 2))
            ->line('**Reference:** ' . $this->consultation->payment_reference)
            ->action('View Consultation', config('app.frontend_url', 'http://localhost:5173') . '/consultations/' . $this->consultation->id)
            ->line('You can now start the consultation at the scheduled time.');
    }

    public function toArray($notifiable)
    {
        return [
            'type' => 'payment_confirmed',
            'consultation_id' => $this->consultation->id,
            'consultation_number' => $this->consultation->consultation_number,
            'patient_name' => $this->consultation->patient->name,
            'amount' => $this->consultation->consultation_fee,
            'payment_reference' => $this->consultation->payment_reference,
            'message' => 'Payment received for consultation ' . $this->consultation->consultation_number,
        ];
    }
}
