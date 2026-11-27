<?php

namespace App\Models;

use App\Traits\Auditable;
use App\Traits\BelongsToTenant;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
use Illuminate\Database\Eloquent\Relations\HasMany;
use Illuminate\Database\Eloquent\SoftDeletes;

class HrDepartment extends Model
{
    use HasFactory, BelongsToTenant, Auditable, SoftDeletes;

    protected $table = 'hr_departments';

    protected $fillable = [
        'tenant_id',
        'clinic_id',
        'name',
        'code',
        'description',
        'head_employee_id',
        'is_active',
    ];

    protected function casts(): array
    {
        return [
            'is_active' => 'boolean',
        ];
    }

    /**
     * Audit events to log.
     */
    protected array $auditEvents = ['created', 'updated', 'deleted'];

    // ─── Relationships ────────────────────────────────────────

    public function tenant(): BelongsTo
    {
        return $this->belongsTo(Tenant::class);
    }

    public function clinic(): BelongsTo
    {
        return $this->belongsTo(Clinic::class);
    }

    public function headEmployee(): BelongsTo
    {
        return $this->belongsTo(HrEmployee::class, 'head_employee_id');
    }

    public function positions(): HasMany
    {
        return $this->hasMany(HrPosition::class, 'department_id');
    }

    public function employees(): HasMany
    {
        return $this->hasMany(HrEmployee::class, 'department_id');
    }

    // ─── Scopes ───────────────────────────────────────────────

    public function scopeActive($query)
    {
        return $query->where('is_active', true);
    }

    public function scopeForClinic($query, int $clinicId)
    {
        return $query->where('clinic_id', $clinicId);
    }

    // ─── Default Seeding ─────────────────────────────────────

    /**
     * Default departments and their positions for a dermatology clinic.
     */
    private static function defaults(): array
    {
        return [
            [
                'name' => 'Clinical Services',
                'code' => 'CLINICAL',
                'description' => 'Dermatology consultations, treatments, and patient care',
                'positions' => [
                    ['title' => 'Dermatologist', 'code' => 'DERM', 'description' => 'Licensed dermatologist providing consultations and treatments'],
                    ['title' => 'Clinic Nurse', 'code' => 'NURSE', 'description' => 'Assists dermatologists and provides patient care'],
                    ['title' => 'Medical Technologist', 'code' => 'MEDTECH', 'description' => 'Performs laboratory and diagnostic procedures'],
                ],
            ],
            [
                'name' => 'Administration',
                'code' => 'ADMIN',
                'description' => 'Clinic management, operations, and administration',
                'positions' => [
                    ['title' => 'Branch Manager', 'code' => 'CMGR', 'description' => 'Oversees day-to-day clinic operations'],
                    ['title' => 'Receptionist', 'code' => 'RECEP', 'description' => 'Front desk, appointment scheduling, and patient intake'],
                    ['title' => 'Administrative Assistant', 'code' => 'ASST', 'description' => 'General administrative and clerical support'],
                ],
            ],
            [
                'name' => 'Finance',
                'code' => 'FIN',
                'description' => 'Billing, payments, and financial operations',
                'positions' => [
                    ['title' => 'Billing Officer', 'code' => 'BILL', 'description' => 'Manages patient billing and insurance claims'],
                    ['title' => 'Cashier', 'code' => 'CASH', 'description' => 'Processes payments and handles cash transactions'],
                ],
            ],
        ];
    }

    /**
     * Create default departments and positions for a tenant.
     *
     * @param  int|null  $tenantId  Tenant ID, or null for internal/platform_admin
     * @return int Number of departments created
     */
    public static function createDefaultsForTenant(?int $tenantId): int
    {
        $created = 0;

        $tenantScope = fn($q) => is_null($tenantId)
            ? $q->whereNull('tenant_id')
            : $q->where('tenant_id', $tenantId);

        foreach (static::defaults() as $deptData) {
            $exists = static::withoutGlobalScopes()
                ->where($tenantScope)
                ->where('code', $deptData['code'])
                ->exists();

            if ($exists) {
                continue;
            }

            $department = static::withoutGlobalScopes()->create([
                'tenant_id' => $tenantId,
                'name' => $deptData['name'],
                'code' => $deptData['code'],
                'description' => $deptData['description'],
                'is_active' => true,
            ]);

            // Create positions for this department
            foreach ($deptData['positions'] as $posData) {
                $posExists = HrPosition::withoutGlobalScopes()
                    ->where($tenantScope)
                    ->where('code', $posData['code'])
                    ->exists();

                if (!$posExists) {
                    HrPosition::withoutGlobalScopes()->create([
                        'tenant_id' => $tenantId,
                        'department_id' => $department->id,
                        'title' => $posData['title'],
                        'code' => $posData['code'],
                        'description' => $posData['description'],
                        'is_active' => true,
                    ]);
                }
            }

            $created++;
        }

        return $created;
    }
}
