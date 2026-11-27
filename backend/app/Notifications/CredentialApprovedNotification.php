<?php

namespace App\Notifications;

use App\Models\CredentialSubmission;
use Illuminate\Bus\Queueable;
use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Notifications\Messages\MailMessage;
use Illuminate\Notifications\Notification;

class CredentialApprovedNotification extends Notification implements ShouldQueue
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
            ->subject('Credentials Approved - Welcome to DermaApp')
            ->line('Congratulations! Your credentials have been approved.')
            ->line('You now have full access to all dermatologist features.')
            ->action('Go to Dashboard', $frontendUrl . '/dashboard')
            ->line('Thank you for joining DermaApp!');
    }

    public function toArray($notifiable)
    {
        return [
            'submission_id' => $this->submission->id,
            'message' => 'Your credentials have been approved!',
        ];
    }
}
