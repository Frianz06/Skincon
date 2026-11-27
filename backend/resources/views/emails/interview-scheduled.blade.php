<x-mail::message>
# Interview Scheduled

Hello {{ $applicantName }},

We are pleased to inform you that an interview has been scheduled for the **{{ $jobTitle }}** position at **{{ $clinicName }}**.

<x-mail::panel>
**Date & Time:** {{ $scheduledAt }}

**Interview Type:** {{ $interviewType }}

**Duration:** {{ $duration }} minutes

@if($location)
**Location / Link:** {{ $location }}
@endif
</x-mail::panel>

Please make sure to be available at the scheduled time. If you need to reschedule, please contact us as soon as possible.

@if($interviewType === 'Video Call' && $location && str_starts_with($location, 'http'))
<x-mail::button :url="$location">
Join Meeting
</x-mail::button>
@endif

Good luck with your interview!

Thanks,<br>
{{ $clinicName }} via {{ config('app.name') }}
</x-mail::message>
