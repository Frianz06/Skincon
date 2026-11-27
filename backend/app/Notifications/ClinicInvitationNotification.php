<?php

namespace App\Notifications;

use App\Models\ClinicInvitation;
use Illuminate\Bus\Queueable;
use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Notifications\Messages\MailMessage;
use Illuminate\Notifications\Notification;

class ClinicInvitationNotification extends Notification implements ShouldQueue
{
    use Queueable;

    protected ClinicInvitation $invitation;

    /**
     * Create a new notification instance.
     */
    public function __construct(ClinicInvitation $invitation)
    {
        $this->invitation = $invitation;
    }

    /**
     * Get the notification's delivery channels.
     */
    public function via(object $notifiable): array
    {
        return ['mail'];
    }

    /**
     * Get the mail representation of the notification.
     */
    public function toMail(object $notifiable): MailMessage
    {
        $clinic = $this->invitation->clinic;
        $inviter = $this->invitation->inviter;
        $role = ucfirst($this->invitation->role);
        
        $acceptUrl = config('app.frontend_url') . '/invitation/' . $this->invitation->token;

        $mail = (new MailMessage)
            ->subject("You're invited to join {$clinic->name} on DermaApp")
            ->greeting('Hello' . ($this->invitation->first_name ? ' ' . $this->invitation->first_name : '') . '!')
            ->line("{$inviter->name} has invited you to join **{$clinic->name}** as a **{$role}**.")
            ->line('DermaApp is a platform connecting patients with dermatology clinics and specialists.');

        if ($this->invitation->message) {
            $mail->line('**Message from the clinic owner:**')
                ->line('"' . $this->invitation->message . '"');
        }

        $mail->action('Accept Invitation', $acceptUrl)
            ->line('This invitation will expire on ' . $this->invitation->expires_at->format('F j, Y') . '.')
            ->line('If you did not expect this invitation, you can ignore this email.');

        return $mail;
    }

    /**
     * Get the array representation of the notification.
     */
    public function toArray(object $notifiable): array
    {
        return [
            'type' => 'clinic_invitation',
            'invitation_id' => $this->invitation->id,
            'clinic_id' => $this->invitation->clinic_id,
            'clinic_name' => $this->invitation->clinic->name,
            'role' => $this->invitation->role,
            'message' => 'You have been invited to join ' . $this->invitation->clinic->name . ' as ' . ucfirst($this->invitation->role) . '.',
        ];
    }
}
