<?php

namespace App\Notifications;

use App\Models\HrLeaveRequest;
use Illuminate\Bus\Queueable;
use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Notifications\Messages\MailMessage;
use Illuminate\Notifications\Notification;

class LeaveRequestSubmitted extends Notification implements ShouldQueue
{
    use Queueable;

    public function __construct(
        private readonly HrLeaveRequest $leaveRequest
    ) {}

    public function via(object $notifiable): array
    {
        return ['mail', 'database'];
    }

    public function toMail(object $notifiable): MailMessage
    {
        $employee = $this->leaveRequest->employee;
        $leaveType = $this->leaveRequest->leaveType;

        return (new MailMessage)
            ->subject('Leave Request Submitted - ' . ($employee->user->name ?? 'Employee'))
            ->line(($employee->user->name ?? 'An employee') . ' has submitted a leave request.')
            ->line('**Leave Type:** ' . ($leaveType->name ?? 'N/A'))
            ->line('**Period:** ' . $this->leaveRequest->start_date . ' to ' . $this->leaveRequest->end_date)
            ->line('**Days:** ' . $this->leaveRequest->total_days)
            ->line('**Reason:** ' . $this->leaveRequest->reason)
            ->action('Review Request', config('app.frontend_url', 'http://localhost:5173') . '/hr/leaves')
            ->line('Please review and take action on this leave request.');
    }

    public function toArray(object $notifiable): array
    {
        return [
            'type' => 'leave_request_submitted',
            'leave_request_id' => $this->leaveRequest->id,
            'employee_name' => $this->leaveRequest->employee->user->name ?? 'Employee',
            'leave_type' => $this->leaveRequest->leaveType->name ?? 'N/A',
            'start_date' => $this->leaveRequest->start_date,
            'end_date' => $this->leaveRequest->end_date,
            'total_days' => $this->leaveRequest->total_days,
            'message' => ($this->leaveRequest->employee->user->name ?? 'An employee') . ' submitted a leave request.',
        ];
    }
}
