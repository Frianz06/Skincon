<?php

namespace App\Mail;

use App\Models\HrInterview;
use Illuminate\Bus\Queueable;
use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Mail\Mailable;
use Illuminate\Mail\Mailables\Content;
use Illuminate\Mail\Mailables\Envelope;
use Illuminate\Queue\SerializesModels;

class InterviewScheduledMail extends Mailable implements ShouldQueue
{
    use Queueable, SerializesModels;

    public HrInterview $interview;
    public string $applicantName;
    public string $jobTitle;
    public string $clinicName;
    public string $scheduledAt;
    public string $interviewType;
    public ?string $location;
    public int $duration;

    public function __construct(HrInterview $interview)
    {
        $this->interview = $interview;

        $application = $interview->application;
        $jobPosting = $application->jobPosting;

        $this->applicantName = $application->applicant_name;
        $this->jobTitle = $jobPosting?->title ?? 'Open Position';
        $this->clinicName = $jobPosting?->clinic?->name ?? 'the clinic';
        $this->scheduledAt = $interview->scheduled_at->format('l, F j, Y \a\t g:i A');
        $this->interviewType = match ($interview->type) {
            'video' => 'Video Call',
            'phone' => 'Phone Call',
            default => 'In Person',
        };
        $this->location = $interview->location ?: $interview->meeting_link;
        $this->duration = $interview->duration_minutes ?? 60;
    }

    public function envelope(): Envelope
    {
        return new Envelope(
            subject: "Interview Scheduled - {$this->jobTitle} at {$this->clinicName}",
        );
    }

    public function content(): Content
    {
        return new Content(
            markdown: 'emails.interview-scheduled',
        );
    }
}
