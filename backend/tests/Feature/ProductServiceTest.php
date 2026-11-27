<?php

namespace Tests\Feature;

use App\Models\Clinic;
use App\Models\Product;
use App\Models\Service;
use App\Models\User;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Http\UploadedFile;
use Illuminate\Support\Facades\Artisan;
use Illuminate\Support\Facades\Storage;
use Tests\TestCase;

class ProductServiceTest extends TestCase
{
    use RefreshDatabase;

    protected User $clinicAdmin;
    protected Clinic $clinic;

    protected function setUp(): void
    {
        parent::setUp();

        // Create roles
        $clinicAdminRole = \Spatie\Permission\Models\Role::create(['name' => 'clinic_admin']);

        // Create clinic admin user
        $this->clinicAdmin = User::factory()->create([
            'user_type' => 'clinic_admin',
            'email_verified_at' => now(),
        ]);
        $this->clinicAdmin->assignRole($clinicAdminRole);

        // Create clinic
        $this->clinic = Clinic::factory()->create([
            'owner_id' => $this->clinicAdmin->id,
        ]);

        // Attach user to clinic
        $this->clinic->users()->attach($this->clinicAdmin->id, [
            'role_in_clinic' => 'owner',
        ]);

        Storage::fake('public');
    }

    public function test_clinic_admin_can_create_product(): void
    {
        $response = $this->actingAs($this->clinicAdmin)
            ->postJson('/api/products', [
                'clinic_id' => $this->clinic->id,
                'name' => 'Vitamin C Serum',
                'description' => 'Brightening serum with 15% Vitamin C',
                'category' => 'Serum',
                'brand' => 'DermaCare',
                'price' => 1299.99,
                'stock_quantity' => 50,
                'low_stock_threshold' => 10,
                'is_active' => true,
            ]);

        $response->assertStatus(201)
            ->assertJsonStructure([
                'success',
                'message',
                'data' => [
                    'id',
                    'clinic_id',
                    'name',
                    'slug',
                    'sku',
                    'price',
                    'stock_quantity',
                    'is_active',
                ],
            ]);

        $this->assertDatabaseHas('products', [
            'clinic_id' => $this->clinic->id,
            'name' => 'Vitamin C Serum',
            'slug' => 'vitamin-c-serum',
        ]);
    }

    public function test_clinic_admin_can_list_their_products(): void
    {
        // Create products for the clinic
        Product::factory()->count(3)->create(['clinic_id' => $this->clinic->id]);

        $response = $this->actingAs($this->clinicAdmin)
            ->getJson('/api/products');

        $response->assertStatus(200)
            ->assertJsonStructure([
                'success',
                'data' => [
                    '*' => ['id', 'name', 'price', 'clinic_id'],
                ],
                'meta',
            ]);

        $this->assertCount(3, $response->json('data'));
    }

    public function test_clinic_admin_can_update_product(): void
    {
        $product = Product::factory()->create(['clinic_id' => $this->clinic->id]);

        $response = $this->actingAs($this->clinicAdmin)
            ->putJson("/api/products/{$product->id}", [
                'name' => 'Updated Product Name',
                'price' => 999.99,
            ]);

        $response->assertStatus(200)
            ->assertJson([
                'success' => true,
                'message' => 'Product updated successfully',
            ]);

        $this->assertDatabaseHas('products', [
            'id' => $product->id,
            'name' => 'Updated Product Name',
            'price' => 999.99,
        ]);
    }

    public function test_clinic_admin_can_delete_product(): void
    {
        $product = Product::factory()->create(['clinic_id' => $this->clinic->id]);

        $response = $this->actingAs($this->clinicAdmin)
            ->deleteJson("/api/products/{$product->id}");

        $response->assertStatus(200)
            ->assertJson([
                'success' => true,
                'message' => 'Product deleted successfully',
            ]);

        $this->assertSoftDeleted('products', ['id' => $product->id]);
    }

    public function test_clinic_admin_can_create_service(): void
    {
        $response = $this->actingAs($this->clinicAdmin)
            ->postJson('/api/services', [
                'clinic_id' => $this->clinic->id,
                'name' => 'Facial Treatment',
                'description' => 'Deep cleansing facial with extraction',
                'category' => 'Facial',
                'price' => 2500.00,
                'duration_minutes' => 60,
                'max_daily_slots' => 5,
                'is_active' => true,
            ]);

        $response->assertStatus(201)
            ->assertJsonStructure([
                'success',
                'message',
                'data' => [
                    'id',
                    'clinic_id',
                    'name',
                    'slug',
                    'price',
                    'duration_minutes',
                    'is_active',
                ],
            ]);

        $this->assertDatabaseHas('services', [
            'clinic_id' => $this->clinic->id,
            'name' => 'Facial Treatment',
            'slug' => 'facial-treatment',
        ]);
    }

    public function test_clinic_admin_can_list_their_services(): void
    {
        Service::factory()->count(3)->create(['clinic_id' => $this->clinic->id]);

        $response = $this->actingAs($this->clinicAdmin)
            ->getJson('/api/services');

        $response->assertStatus(200)
            ->assertJsonStructure([
                'success',
                'data' => [
                    '*' => ['id', 'name', 'price', 'duration_minutes', 'clinic_id'],
                ],
                'meta',
            ]);

        $this->assertCount(3, $response->json('data'));
    }

    public function test_clinic_admin_can_update_service(): void
    {
        $service = Service::factory()->create(['clinic_id' => $this->clinic->id]);

        $response = $this->actingAs($this->clinicAdmin)
            ->putJson("/api/services/{$service->id}", [
                'name' => 'Updated Service Name',
                'price' => 3000.00,
                'duration_minutes' => 90,
            ]);

        $response->assertStatus(200)
            ->assertJson([
                'success' => true,
                'message' => 'Service updated successfully',
            ]);

        $this->assertDatabaseHas('services', [
            'id' => $service->id,
            'name' => 'Updated Service Name',
            'price' => 3000.00,
            'duration_minutes' => 90,
        ]);
    }

    public function test_clinic_admin_can_delete_service(): void
    {
        $service = Service::factory()->create(['clinic_id' => $this->clinic->id]);

        $response = $this->actingAs($this->clinicAdmin)
            ->deleteJson("/api/services/{$service->id}");

        $response->assertStatus(200)
            ->assertJson([
                'success' => true,
                'message' => 'Service deleted successfully',
            ]);

        $this->assertSoftDeleted('services', ['id' => $service->id]);
    }

    public function test_clinic_admin_cannot_access_other_clinic_products(): void
    {
        $otherClinic = Clinic::factory()->create();
        $product = Product::factory()->create(['clinic_id' => $otherClinic->id]);

        $response = $this->actingAs($this->clinicAdmin)
            ->getJson('/api/products');

        $productIds = collect($response->json('data'))->pluck('id')->toArray();
        $this->assertNotContains($product->id, $productIds);
    }

    public function test_unauthenticated_user_cannot_access_products(): void
    {
        $response = $this->getJson('/api/products');
        $response->assertStatus(401);
    }

    public function test_product_validation_works(): void
    {
        $response = $this->actingAs($this->clinicAdmin)
            ->postJson('/api/products', [
                'clinic_id' => $this->clinic->id,
                // Missing required 'name' and 'price'
            ]);

        $response->assertStatus(422)
            ->assertJsonValidationErrors(['name', 'price']);
    }

    public function test_service_validation_works(): void
    {
        $response = $this->actingAs($this->clinicAdmin)
            ->postJson('/api/services', [
                'clinic_id' => $this->clinic->id,
                // Missing required 'name', 'price', 'duration_minutes'
            ]);

        $response->assertStatus(422)
            ->assertJsonValidationErrors(['name', 'price', 'duration_minutes']);
    }

    public function test_can_search_products(): void
    {
        Product::factory()->create([
            'clinic_id' => $this->clinic->id,
            'name' => 'Vitamin C Serum',
        ]);
        Product::factory()->create([
            'clinic_id' => $this->clinic->id,
            'name' => 'Retinol Cream',
        ]);

        $response = $this->actingAs($this->clinicAdmin)
            ->getJson('/api/products?search=vitamin');

        $response->assertStatus(200);
        $this->assertCount(1, $response->json('data'));
        $this->assertEquals('Vitamin C Serum', $response->json('data.0.name'));
    }

    public function test_can_filter_products_by_category(): void
    {
        Product::factory()->create([
            'clinic_id' => $this->clinic->id,
            'category' => 'Serum',
        ]);
        Product::factory()->create([
            'clinic_id' => $this->clinic->id,
            'category' => 'Cream',
        ]);

        $response = $this->actingAs($this->clinicAdmin)
            ->getJson('/api/products?category=Serum');

        $response->assertStatus(200);
        $this->assertCount(1, $response->json('data'));
    }
}
