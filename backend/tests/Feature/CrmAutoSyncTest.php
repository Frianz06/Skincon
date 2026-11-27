<?php

namespace Tests\Feature;

use App\Models\Appointment;
use App\Models\Cart;
use App\Models\Clinic;
use App\Models\Consultation;
use App\Models\CrmCustomer;
use App\Models\CrmInteraction;
use App\Models\Order;
use App\Models\Product;
use App\Models\Service;
use App\Models\Tenant;
use App\Models\User;
use App\Services\CrmCustomerService;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Support\Facades\Artisan;
use Mockery;
use Tests\TestCase;

class CrmAutoSyncTest extends TestCase
{
    use RefreshDatabase;

    private Tenant $tenant;
    private User $patient;
    private Clinic $clinic;

    protected function setUp(): void
    {
        parent::setUp();

        Artisan::call('db:seed', ['--class' => 'RolePermissionSeeder']);

        $this->tenant = Tenant::factory()->create();
        $this->clinic = Clinic::factory()->create(['tenant_id' => $this->tenant->id]);

        $this->patient = User::factory()->create(['tenant_id' => $this->tenant->id]);
        $this->patient->assignRole('patient');
    }

    public function test_order_creation_auto_creates_crm_customer(): void
    {
        $this->assertDatabaseMissing('crm_customers', [
            'user_id' => $this->patient->id,
            'tenant_id' => $this->tenant->id,
        ]);

        Order::create([
            'tenant_id' => $this->tenant->id,
            'user_id' => $this->patient->id,
            'clinic_id' => $this->clinic->id,
            'status' => 'pending',
            'payment_status' => 'unpaid',
            'subtotal' => 1000,
            'total_amount' => 1000,
        ]);

        $this->assertDatabaseHas('crm_customers', [
            'user_id' => $this->patient->id,
            'tenant_id' => $this->tenant->id,
        ]);
    }

    public function test_order_creation_auto_logs_purchase_interaction(): void
    {
        $order = Order::create([
            'tenant_id' => $this->tenant->id,
            'user_id' => $this->patient->id,
            'clinic_id' => $this->clinic->id,
            'status' => 'pending',
            'payment_status' => 'unpaid',
            'subtotal' => 500,
            'total_amount' => 500,
        ]);

        // 'order' is the value the crm_interactions.type enum allows; 'purchase'
        // is not, and the observer's try/catch swallowed the resulting failure.
        $this->assertDatabaseHas('crm_interactions', [
            'type' => 'order',
            'related_type' => Order::class,
            'related_id' => $order->id,
        ]);
    }

    public function test_order_creation_increments_total_orders_and_lifetime_value(): void
    {
        Order::create([
            'tenant_id' => $this->tenant->id,
            'user_id' => $this->patient->id,
            'clinic_id' => $this->clinic->id,
            'status' => 'pending',
            'payment_status' => 'unpaid',
            'subtotal' => 2500,
            'total_amount' => 2500,
        ]);

        $customer = CrmCustomer::where('user_id', $this->patient->id)
            ->where('tenant_id', $this->tenant->id)
            ->first();

        $this->assertNotNull($customer);
        $this->assertEquals(1, $customer->total_orders);
        $this->assertEquals(2500, (float) $customer->lifetime_value);
    }

    public function test_consultation_creation_auto_creates_crm_customer(): void
    {
        $dermatologist = User::factory()->create(['tenant_id' => $this->tenant->id]);
        $dermatologist->assignRole('dermatologist');

        Consultation::create([
            'tenant_id' => $this->tenant->id,
            'patient_id' => $this->patient->id,
            'dermatologist_id' => $dermatologist->id,
            'clinic_id' => $this->clinic->id,
            'type' => 'text',
            'status' => 'pending',
            'chief_complaint' => 'Skin rash',
            'consultation_fee' => 500,
        ]);

        $customer = CrmCustomer::where('user_id', $this->patient->id)
            ->where('tenant_id', $this->tenant->id)
            ->first();

        $this->assertNotNull($customer);
        $this->assertEquals(1, $customer->total_consultations);
    }

    public function test_appointment_creation_auto_creates_crm_customer(): void
    {
        $service = Service::factory()->forClinic($this->clinic)->create();

        Appointment::create([
            'tenant_id' => $this->tenant->id,
            'patient_id' => $this->patient->id,
            'clinic_id' => $this->clinic->id,
            'service_id' => $service->id,
            'service_price' => $service->price,
            'total_amount' => $service->price,
            'appointment_number' => 'APT-TEST-0001',
            'appointment_date' => now()->addDays(3),
            'appointment_time' => '10:00:00',
            'duration_minutes' => 30,
            'status' => 'pending',
            'payment_status' => 'unpaid',
        ]);

        $customer = CrmCustomer::where('user_id', $this->patient->id)
            ->where('tenant_id', $this->tenant->id)
            ->first();

        $this->assertNotNull($customer);
        $this->assertEquals(1, $customer->total_appointments);
    }

    public function test_duplicate_order_does_not_create_duplicate_customer(): void
    {
        Order::create([
            'tenant_id' => $this->tenant->id,
            'user_id' => $this->patient->id,
            'clinic_id' => $this->clinic->id,
            'status' => 'pending',
            'payment_status' => 'unpaid',
            'subtotal' => 1000,
            'total_amount' => 1000,
        ]);

        Order::create([
            'tenant_id' => $this->tenant->id,
            'user_id' => $this->patient->id,
            'clinic_id' => $this->clinic->id,
            'status' => 'pending',
            'payment_status' => 'unpaid',
            'subtotal' => 500,
            'total_amount' => 500,
        ]);

        $count = CrmCustomer::where('user_id', $this->patient->id)
            ->where('tenant_id', $this->tenant->id)
            ->count();

        $this->assertEquals(1, $count);
    }

    public function test_observer_fault_tolerance(): void
    {
        // Mock the CrmCustomerService to throw
        $mockService = Mockery::mock(CrmCustomerService::class);
        $mockService->shouldReceive('findOrCreateForUser')->andThrow(new \RuntimeException('CRM down'));
        $this->app->instance(CrmCustomerService::class, $mockService);

        // Order should still be created successfully
        $order = Order::create([
            'tenant_id' => $this->tenant->id,
            'user_id' => $this->patient->id,
            'clinic_id' => $this->clinic->id,
            'status' => 'pending',
            'payment_status' => 'unpaid',
            'subtotal' => 1000,
            'total_amount' => 1000,
        ]);

        $this->assertDatabaseHas('orders', ['id' => $order->id]);
    }

}
