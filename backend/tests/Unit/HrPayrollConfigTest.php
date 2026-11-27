<?php

namespace Tests\Unit;

use App\Models\HrPayrollConfig;
use App\Models\Tenant;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Tests\TestCase;

class HrPayrollConfigTest extends TestCase
{
    use RefreshDatabase;

    private Tenant $tenant;

    protected function setUp(): void
    {
        parent::setUp();

        $this->tenant = Tenant::withoutGlobalScopes()->firstOrCreate(
            ['slug' => 'test-payroll-tenant'],
            [
                'name' => 'Test Payroll Tenant',
                'slug' => 'test-payroll-tenant',
                'is_active' => true,
            ]
        );
    }

    public function test_config_belongs_to_tenant(): void
    {
        $config = HrPayrollConfig::withoutGlobalScopes()->create([
            'tenant_id' => $this->tenant->id,
            'grace_period_minutes' => 15,
            'late_deduction_type' => 'per_minute_salary',
            'late_deduction_rate' => 0,
            'ot_regular_multiplier' => 1.25,
        ]);

        $this->assertInstanceOf(Tenant::class, $config->tenant);
        $this->assertEquals($this->tenant->id, $config->tenant->id);
    }

    public function test_config_has_default_values(): void
    {
        $config = HrPayrollConfig::getForTenant($this->tenant->id);

        $this->assertEquals(15, $config->grace_period_minutes);
        $this->assertEquals('per_minute_salary', $config->late_deduction_type);
        $this->assertEquals('1.25', $config->ot_regular_multiplier);
        $this->assertEquals('1.30', $config->ot_rest_day_multiplier);
        $this->assertEquals('2.00', $config->ot_regular_holiday_multiplier);
        $this->assertEquals('1.30', $config->ot_special_holiday_multiplier);
        $this->assertEquals('2.00', $config->regular_holiday_rate);
        $this->assertEquals('1.30', $config->special_holiday_rate);
        $this->assertEquals('1.10', $config->night_diff_multiplier);
        $this->assertEquals(30, $config->minimum_ot_minutes);
        $this->assertTrue($config->require_ot_approval);
    }

    public function test_config_casts_numeric_fields(): void
    {
        $config = HrPayrollConfig::getForTenant($this->tenant->id);

        // Integer casts
        $this->assertIsInt($config->grace_period_minutes);
        $this->assertIsInt($config->minimum_ot_minutes);

        // Boolean casts
        $this->assertIsBool($config->require_ot_approval);

        // Decimal casts return string representations
        $this->assertIsString($config->ot_regular_multiplier);
        $this->assertIsString($config->regular_holiday_rate);
    }

    public function test_get_for_tenant_creates_only_once(): void
    {
        $config1 = HrPayrollConfig::getForTenant($this->tenant->id);
        $config2 = HrPayrollConfig::getForTenant($this->tenant->id);

        $this->assertEquals($config1->id, $config2->id);
    }

    public function test_config_can_be_updated(): void
    {
        $config = HrPayrollConfig::getForTenant($this->tenant->id);

        $config->update([
            'grace_period_minutes' => 30,
            'ot_regular_multiplier' => 1.50,
        ]);

        $config->refresh();

        $this->assertEquals(30, $config->grace_period_minutes);
        $this->assertEquals('1.50', $config->ot_regular_multiplier);
    }
}
