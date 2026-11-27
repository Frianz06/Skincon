<?php

namespace App\Notifications;

use App\Models\HrLeaveRequest;
use Illuminate\Bus\Queueable;
use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Notifications\Messages\MailMessage;
use Illuminate\Notifications\Notification;

class LeaveRequestActioned extends Notification implements ShouldQueue
{
    use Queueable;

    public function __construct(
        private readonly HrLeaveRequest $leaveRequest,
        private readonly string $action
    ) {}

    public function via(object $notifiable): array
    {
        return ['mail', 'database'];
    }

    public function toMail(object $notifiable): MailMessage
    {
        $status = $this->action === 'approved' ? 'Approved' : 'Rejected';
        $leaveType = $this->leaveRequest->leaveType;

        $mail = (new MailMessage)
            ->subject("Leave Request {$status}")
            ->line("Your leave request has been **{$status}**.")
            ->line('**Leave Type:** ' . ($leaveType->name ?? 'N/A'))
            ->line('**Period:** ' . $this->leaveRequest->start_date . ' to ' . $this->leaveRequest->end_date);

        if ($this->leaveRequest->reviewer_notes) {
            $mail->line('**Remarks:** ' . $this->leaveRequest->reviewer_notes);
        }

        return $mail
            ->action('View My Leaves', config('app.frontend_url', 'http://localhost:5173') . '/hr/leave/my')
            ->line('Thank you.');
    }

    public function toArray(object $notifiable): array
    {
        return [
            'type' => 'leave_request_actioned',
            'leave_request_id' => $this->leaveRequest->id,
            'action' => $this->action,
            'leave_type' => $this->leaveRequest->leaveType->name ?? 'N/A',
            'start_date' => $this->leaveRequest->start_date,
            'end_date' => $this->leaveRequest->end_date,
            'reviewer_notes' => $this->leaveRequest->reviewer_notes,
            'message' => "Your leave request has been {$this->action}.",
        ];
    }
}
