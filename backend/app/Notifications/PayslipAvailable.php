<?php

namespace App\Notifications;

use App\Models\HrPayslip;
use Illuminate\Bus\Queueable;
use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Notifications\Messages\MailMessage;
use Illuminate\Notifications\Notification;

class PayslipAvailable extends Notification implements ShouldQueue
{
    use Queueable;

    public function __construct(
        private readonly HrPayslip $payslip
    ) {}

    public function via(object $notifiable): array
    {
        return ['mail', 'database'];
    }

    public function toMail(object $notifiable): MailMessage
    {
        return (new MailMessage)
            ->subject('Your Payslip is Available - ' . $this->payslip->payslip_number)
            ->line('Your payslip is now available for viewing.')
            ->line('**Payslip #:** ' . $this->payslip->payslip_number)
            ->line('**Net Pay:** ₱' . number_format($this->payslip->net_pay, 2))
            ->action('View Payslip', config('app.frontend_url', 'http://localhost:5173') . '/hr/my-payslips')
            ->line('Thank you.');
    }

    public function toArray(object $notifiable): array
    {
        return [
            'type' => 'payslip_available',
            'payslip_id' => $this->payslip->id,
            'payslip_number' => $this->payslip->payslip_number,
            'net_pay' => $this->payslip->net_pay,
            'message' => 'Your payslip ' . $this->payslip->payslip_number . ' is now available.',
        ];
    }
}
