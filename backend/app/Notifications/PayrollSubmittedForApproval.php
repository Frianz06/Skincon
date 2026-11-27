<?php

namespace App\Notifications;

use App\Models\HrPayrollRun;
use Illuminate\Bus\Queueable;
use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Notifications\Messages\MailMessage;
use Illuminate\Notifications\Notification;

class PayrollSubmittedForApproval extends Notification implements ShouldQueue
{
    use Queueable;

    public function __construct(
        private readonly HrPayrollRun $payrollRun
    ) {}

    public function via(object $notifiable): array
    {
        return ['mail', 'database'];
    }

    public function toMail(object $notifiable): MailMessage
    {
        return (new MailMessage)
            ->subject('Payroll Submitted for Approval - ' . $this->payrollRun->payroll_number)
            ->line('A payroll run has been submitted for your approval.')
            ->line('**Payroll #:** ' . $this->payrollRun->payroll_number)
            ->line('**Period:** ' . $this->payrollRun->period_start . ' to ' . $this->payrollRun->period_end)
            ->line('**Total Employees:** ' . $this->payrollRun->total_employees)
            ->line('**Total Net Pay:** ₱' . number_format($this->payrollRun->total_net_pay, 2))
            ->action('Review Payroll', config('app.frontend_url', 'http://localhost:5173') . '/hr/payroll/' . $this->payrollRun->id)
            ->line('Please review and approve or reject this payroll run.');
    }

    public function toArray(object $notifiable): array
    {
        return [
            'type' => 'payroll_submitted_for_approval',
            'payroll_run_id' => $this->payrollRun->id,
            'payroll_number' => $this->payrollRun->payroll_number,
            'period_start' => $this->payrollRun->period_start,
            'period_end' => $this->payrollRun->period_end,
            'total_net_pay' => $this->payrollRun->total_net_pay,
            'message' => 'Payroll ' . $this->payrollRun->payroll_number . ' submitted for approval.',
        ];
    }
}
