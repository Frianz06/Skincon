<?php

namespace App\Notifications;

use App\Models\CredentialSubmission;
use Illuminate\Bus\Queueable;
use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Notifications\Messages\MailMessage;
use Illuminate\Notifications\Notification;

class CredentialRejectedNotification extends Notification implements ShouldQueue
{
    use Queueable;

    protected $submission;

    public function __construct(CredentialSubmission $submission)
    {
        $this->submission = $submission;
    }

    public function via($notifiable)
    {
        return ['mail', 'database'];
    }

    public function toMail($notifiable)
    {
        $frontendUrl = config('app.frontend_url', 'http://localhost:5173');
        
        return (new MailMessage)
            ->subject('Credential Submission Requires Updates - DermaApp')
            ->greeting('Hello ' . $notifiable->name . ',')
            ->line('Unfortunately, your credential submission requires some updates before it can be approved.')
            ->line('**Reason for rejection:**')
            ->line($this->submission->admin_notes)
            ->action('Resubmit Credentials', $frontendUrl . '/credential-submission')
            ->line('Please address the issues mentioned above and resubmit your credentials.')
            ->line('If you have any questions, please contact our support team.')
            ->salutation('Best regards, The DermaApp Team');
    }

    public function toArray($notifiable)
    {
        return [
            'submission_id' => $this->submission->id,
            'rejection_reason' => $this->submission->admin_notes,
            'message' => 'Your credential submission was rejected. Please resubmit.',
        ];
    }
}
