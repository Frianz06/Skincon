<?php

namespace Tests\Feature;

use App\Models\Clinic;
use App\Models\ClinicHoliday;
use App\Models\Tenant;
use App\Models\User;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Support\Facades\Artisan;
use Tests\TestCase;

class ClinicHolidayApiTest extends TestCase
{
    use RefreshDatabase;

    protected Tenant $tenant;
    protected Clinic $clinic;
    protected User $owner;
    protected User $staffUser;

    protected function setUp(): void
    {
        parent::setUp();

        Artisan::call('db:seed', ['--class' => 'RolePermissionSeeder']);

        $this->tenant = Tenant::factory()->create();
        $this->clinic = Clinic::factory()->create(['tenant_id' => $this->tenant->id]);

        $this->owner = User::factory()->create([
            'tenant_id' => $this->tenant->id,
            'user_type' => 'owner',
        ]);
        $this->owner->assignRole('owner');

        $this->staffUser = User::factory()->create([
            'tenant_id' => $this->tenant->id,
            'user_type' => 'staff',
        ]);
        $this->staffUser->assignRole('staff');
    }

    public function test_owner_can_create_holiday(): void
    {
        $response = $this->actingAs($this->owner)->postJson('/api/clinic-holidays', [
            'clinic_id' => $this->clinic->id,
            'name' => 'Christmas Day',
            'date' => '2026-12-25',
            'type' => 'holiday',
            'is_recurring' => true,
            'reason' => 'National holiday',
        ]);

        $response->assertStatus(201)
            ->assertJson(['success' => true]);

        $this->assertDatabaseHas('clinic_holidays', [
            'name' => 'Christmas Day',
        ]);
    }

    public function test_owner_can_list_holidays(): void
    {
        ClinicHoliday::create([
            'tenant_id' => $this->tenant->id,
            'clinic_id' => $this->clinic->id,
            'name' => 'New Year',
            'date' => '2026-01-01',
            'type' => 'holiday',
            'is_recurring' => true,
        ]);

        $response = $this->actingAs($this->owner)->getJson('/api/clinic-holidays');

        $response->assertStatus(200)
            ->assertJson(['success' => true]);
    }

    public function test_owner_can_update_holiday(): void
    {
        $holiday = ClinicHoliday::create([
            'tenant_id' => $this->tenant->id,
            'clinic_id' => $this->clinic->id,
            'name' => 'Old Name',
            'date' => '2026-06-12',
            'type' => 'holiday',
        ]);

        $response = $this->actingAs($this->owner)->putJson("/api/clinic-holidays/{$holiday->id}", [
            'name' => 'Independence Day',
            'type' => 'holiday',
        ]);

        $response->assertStatus(200);
        $this->assertDatabaseHas('clinic_holidays', ['id' => $holiday->id, 'name' => 'Independence Day']);
    }

    public function test_owner_can_delete_holiday(): void
    {
        $holiday = ClinicHoliday::create([
            'tenant_id' => $this->tenant->id,
            'clinic_id' => $this->clinic->id,
            'name' => 'To Delete',
            'date' => '2026-03-01',
            'type' => 'blackout',
        ]);

        $response = $this->actingAs($this->owner)->deleteJson("/api/clinic-holidays/{$holiday->id}");

        $response->assertStatus(200);
    }

    public function test_can_filter_holidays_by_year(): void
    {
        ClinicHoliday::create([
            'tenant_id' => $this->tenant->id,
            'clinic_id' => $this->clinic->id,
            'name' => 'Holiday 2026',
            'date' => '2026-05-01',
            'type' => 'holiday',
        ]);

        $response = $this->actingAs($this->owner)->getJson('/api/clinic-holidays?year=2026');

        $response->assertStatus(200);
    }

    public function test_can_filter_holidays_by_type(): void
    {
        ClinicHoliday::create([
            'tenant_id' => $this->tenant->id,
            'clinic_id' => $this->clinic->id,
            'name' => 'Blackout Date',
            'date' => '2026-04-01',
            'type' => 'blackout',
        ]);

        $response = $this->actingAs($this->owner)->getJson('/api/clinic-holidays?type=blackout');

        $response->assertStatus(200);
    }

    public function test_holiday_calendar_endpoint(): void
    {
        ClinicHoliday::create([
            'tenant_id' => $this->tenant->id,
            'clinic_id' => $this->clinic->id,
            'name' => 'Test Holiday',
            'date' => '2026-07-04',
            'type' => 'holiday',
        ]);

        $response = $this->actingAs($this->owner)->getJson('/api/clinic-holidays/calendar/2026');

        $response->assertStatus(200);
    }
}
