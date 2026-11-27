<?php

namespace Tests\Feature;

use App\Models\Clinic;
use App\Models\Consultation;
use App\Models\ConsultationMessage;
use App\Models\CrmConversation;
use App\Models\CrmMessage;
use App\Models\Tenant;
use App\Models\User;
use Carbon\Carbon;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Support\Facades\Artisan;
use Tests\TestCase;

class ChatAutoReplyTest extends TestCase
{
    use RefreshDatabase;

    private Tenant $tenant;
    private Clinic $clinic;
    private User $patient;
    private User $dermatologist;

    protected function setUp(): void
    {
        parent::setUp();

        Artisan::call('db:seed', ['--class' => 'RolePermissionSeeder']);
        Carbon::setTestNow('2026-09-13 09:00:00');

        $this->tenant = Tenant::factory()->create();
        $this->clinic = Clinic::factory()->create(['tenant_id' => $this->tenant->id]);

        $this->patient = User::factory()->create([
            'tenant_id' => $this->tenant->id,
            'user_type' => 'patient',
        ]);
        $this->patient->assignRole('patient');

        $this->dermatologist = User::factory()->create([
            'tenant_id' => $this->tenant->id,
            'user_type' => 'dermatologist',
        ]);
        $this->dermatologist->assignRole('dermatologist');
    }

    protected function tearDown(): void
    {
        Carbon::setTestNow();
        parent::tearDown();
    }

    private function openConsultation(): Consultation
    {
        return Consultation::create([
            'tenant_id' => $this->tenant->id,
            'patient_id' => $this->patient->id,
            'dermatologist_id' => $this->dermatologist->id,
            'clinic_id' => $this->clinic->id,
            'type' => 'online_chat',
            'status' => 'in_progress',
            'chief_complaint' => 'Itchy patches on the neck.',
            'scheduled_at' => null, // walk-in: chat is open immediately
        ]);
    }

    private function patientSends(Consultation $consultation, string $text)
    {
        return $this->actingAs($this->patient)
            ->postJson("/api/consultations/{$consultation->id}/messages", ['message' => $text]);
    }

    private function autoReplies(int $consultationId)
    {
        return ConsultationMessage::where('consultation_id', $consultationId)
            ->where('is_auto_reply', true)
            ->get();
    }

    public function test_a_patients_first_consultation_message_gets_one_auto_reply(): void
    {
        $consultation = $this->openConsultation();

        $this->patientSends($consultation, 'Hello doc, is this serious?')->assertStatus(201);

        $replies = $this->autoReplies($consultation->id);

        $this->assertCount(1, $replies);
        $this->assertSame('dermatologist', $replies->first()->sender_type);
        $this->assertNotEmpty($replies->first()->message);
    }

    public function test_a_follow_up_message_minutes_later_does_not_trigger_a_second_reply(): void
    {
        $consultation = $this->openConsultation();

        $this->patientSends($consultation, 'Hello doc.')->assertStatus(201);

        Carbon::setTestNow('2026-09-13 09:04:00');
        $this->patientSends($consultation, 'Sorry, one more thing.')->assertStatus(201);

        $this->assertCount(1, $this->autoReplies($consultation->id));
    }

    public function test_a_message_after_the_quiet_gap_triggers_another_reply(): void
    {
        $consultation = $this->openConsultation();

        $this->patientSends($consultation, 'Hello doc.')->assertStatus(201);

        Carbon::setTestNow('2026-09-13 22:00:00'); // 13h later
        $this->patientSends($consultation, 'Any update po?')->assertStatus(201);

        $this->assertCount(2, $this->autoReplies($consultation->id));
    }

    public function test_the_dermatologists_own_message_never_triggers_an_auto_reply(): void
    {
        $consultation = $this->openConsultation();

        $this->actingAs($this->dermatologist)
            ->postJson("/api/consultations/{$consultation->id}/messages", ['message' => 'Good morning.'])
            ->assertStatus(201);

        $this->assertCount(0, $this->autoReplies($consultation->id));
    }

    private function supportConversation(?User $assignee = null): CrmConversation
    {
        return CrmConversation::create([
            'tenant_id' => $this->tenant->id,
            'user_id' => $this->patient->id,
            'assigned_to' => $assignee?->id,
            'subject' => 'Question about my order',
            'category' => CrmConversation::CATEGORY_ORDER,
            'status' => CrmConversation::STATUS_OPEN,
            'last_message_at' => now(),
        ]);
    }

    public function test_a_support_message_gets_an_auto_reply(): void
    {
        $conversation = $this->supportConversation();

        $this->actingAs($this->patient)
            ->postJson("/api/patient/support/conversations/{$conversation->id}/messages", [
                'message' => 'Has my order shipped?',
            ])
            ->assertStatus(201);

        $replies = CrmMessage::where('conversation_id', $conversation->id)
            ->where('is_auto_reply', true)
            ->get();

        $this->assertCount(1, $replies);
        $this->assertSame(CrmMessage::SENDER_STAFF, $replies->first()->sender_type);
    }

    public function test_an_unassigned_support_conversation_still_gets_a_reply(): void
    {
        $conversation = $this->supportConversation(null);

        $this->actingAs($this->patient)
            ->postJson("/api/patient/support/conversations/{$conversation->id}/messages", [
                'message' => 'Anyone there?',
            ])
            ->assertStatus(201);

        $reply = CrmMessage::where('conversation_id', $conversation->id)
            ->where('is_auto_reply', true)
            ->firstOrFail();

        $this->assertNull($reply->sender_id);
    }

    public function test_a_failing_auto_reply_still_lets_the_patient_message_through(): void
    {
        $consultation = $this->openConsultation();

        $this->mock(\App\Services\ChatAutoReplyService::class, function ($mock) {
            $mock->shouldReceive('replyToConsultation')
                ->andThrow(new \RuntimeException('auto-reply exploded'));
        });

        $this->patientSends($consultation, 'Hello doc.')->assertStatus(201);

        $this->assertDatabaseHas('consultation_messages', [
            'consultation_id' => $consultation->id,
            'message' => 'Hello doc.',
        ]);
    }

    public function test_opening_a_support_conversation_gets_an_auto_reply(): void
    {
        // The very first message is created by store(), not sendMessage() -
        // this is the "patient just reached out" case the feature exists for.
        $response = $this->actingAs($this->patient)
            ->postJson('/api/patient/support/conversations', [
                'tenant_id' => $this->tenant->id,
                'subject' => 'Question about my recent order',
                'category' => 'order',
                'message' => 'Hi po, has my order been shipped na?',
            ]);

        $response->assertStatus(201);

        $conversationId = $response->json('data.id');

        $replies = CrmMessage::where('conversation_id', $conversationId)
            ->where('is_auto_reply', true)
            ->get();

        $this->assertCount(1, $replies, 'Opening a conversation should acknowledge the patient.');
        $this->assertSame(CrmMessage::SENDER_STAFF, $replies->first()->sender_type);
    }

    public function test_the_first_reply_does_not_repeat_on_the_next_message(): void
    {
        $conversationId = $this->actingAs($this->patient)
            ->postJson('/api/patient/support/conversations', [
                'tenant_id' => $this->tenant->id,
                'subject' => 'Question about my recent order',
                'category' => 'order',
                'message' => 'Hi po, has my order been shipped na?',
            ])->json('data.id');

        Carbon::setTestNow('2026-09-13 09:03:00');

        $this->actingAs($this->patient)
            ->postJson("/api/patient/support/conversations/{$conversationId}/messages", [
                'message' => 'Sorry, following up lang po.',
            ])->assertStatus(201);

        $this->assertCount(1, CrmMessage::where('conversation_id', $conversationId)
            ->where('is_auto_reply', true)->get());
    }
}
