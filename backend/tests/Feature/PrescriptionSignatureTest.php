<?php

namespace Tests\Feature;

use App\Models\CredentialSubmission;
use App\Models\User;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Http\UploadedFile;
use Illuminate\Support\Facades\Storage;
use Spatie\Permission\Models\Role;
use Tests\TestCase;

class PrescriptionSignatureTest extends TestCase
{
    use RefreshDatabase;

    protected User $dermatologist;

    protected function setUp(): void
    {
        parent::setUp();

        Storage::fake('public');
        Role::findOrCreate('dermatologist', 'web');
        // The controller notifies platform admins on submit.
        Role::findOrCreate('platform_admin', 'web');

        $this->dermatologist = User::factory()->create([
            'user_type' => 'dermatologist',
            'email_verified_at' => now(),
        ]);
        $this->dermatologist->assignRole('dermatologist');
    }

    private function submissionPayload(array $overrides = []): array
    {
        return array_merge([
            'medical_license' => UploadedFile::fake()->create('license.pdf', 100, 'application/pdf'),
            'government_id' => UploadedFile::fake()->create('id.pdf', 100, 'application/pdf'),
            'selfie_photo' => UploadedFile::fake()->image('selfie.jpg'),
            'prc_license_number' => '1234567',
            'medical_license_number' => 'ML-1234567',
            'government_id_number' => '1234-5678-9012',
            'specializations' => json_encode(['General Dermatology']),
            'years_of_experience' => 8,
        ], $overrides);
    }

    public function test_dermatologist_can_upload_a_signature_with_their_credentials(): void
    {
        $response = $this->actingAs($this->dermatologist)->postJson('/api/credentials/submit', $this->submissionPayload([
            'signature' => UploadedFile::fake()->image('signature.png', 600, 200),
        ]));

        $response->assertStatus(201);

        $submission = CredentialSubmission::where('user_id', $this->dermatologist->id)->firstOrFail();
        $this->assertNotNull($submission->signature_path, 'signature_path should be persisted');
        Storage::disk('public')->assertExists($submission->signature_path);
    }

    public function test_signature_is_optional(): void
    {
        $response = $this->actingAs($this->dermatologist)->postJson('/api/credentials/submit', $this->submissionPayload());

        $response->assertStatus(201);
        $this->assertNull(CredentialSubmission::where('user_id', $this->dermatologist->id)->value('signature_path'));
    }

    public function test_a_pdf_is_rejected_as_a_signature(): void
    {
        $response = $this->actingAs($this->dermatologist)->postJson('/api/credentials/submit', $this->submissionPayload([
            'signature' => UploadedFile::fake()->create('signature.pdf', 100, 'application/pdf'),
        ]));

        $response->assertStatus(422)->assertJsonValidationErrors('signature');
    }

    public function test_signature_is_only_exposed_once_the_credential_is_approved(): void
    {
        CredentialSubmission::create([
            'user_id' => $this->dermatologist->id,
            'credential_type' => 'dermatologist',
            'prc_license_number' => '1234567',
            'signature_path' => 'credentials/signatures/pending.png',
            'status' => 'under_review',
            'submitted_at' => now(),
        ]);

        $this->assertNull($this->dermatologist->approvedSignaturePath());
        $this->assertNull($this->dermatologist->approvedPrcLicenseNumber());

        CredentialSubmission::where('user_id', $this->dermatologist->id)->update([
            'status' => 'approved',
            'reviewed_at' => now(),
        ]);

        $fresh = $this->dermatologist->fresh();
        $this->assertSame('credentials/signatures/pending.png', $fresh->approvedSignaturePath());
        $this->assertSame('1234567', $fresh->approvedPrcLicenseNumber());
    }
}
