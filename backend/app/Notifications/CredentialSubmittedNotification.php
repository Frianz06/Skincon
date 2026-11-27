<?php

namespace App\Notifications;

use App\Models\CredentialSubmission;
use Illuminate\Bus\Queueable;
use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Notifications\Messages\MailMessage;
use Illuminate\Notifications\Notification;

class CredentialSubmittedNotification extends Notification implements ShouldQueue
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
        return (new MailMessage)
            ->subject('New Credential Submission')
            ->line('A new dermatologist has submitted credentials for verification.')
            ->line('Name: ' . $this->submission->user->name)
            ->line('Email: ' . $this->submission->user->email)
            ->line('Specialization: ' . $this->submission->specialization)
            ->action('Review Submission', config('app.frontend_url', 'http://localhost:5173') . '/credentials/' . $this->submission->id)
            ->line('Please review and approve/reject the submission.');
    }

    public function toArray($notifiable)
    {
        return [
            'submission_id' => $this->submission->id,
            'user_name' => $this->submission->user->name,
            'message' => 'New credential submission from ' . $this->submission->user->name,
        ];
    }
}
