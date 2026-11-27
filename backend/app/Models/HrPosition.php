<?php

namespace App\Models;

use App\Traits\Auditable;
use App\Traits\BelongsToTenant;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
use Illuminate\Database\Eloquent\Relations\HasMany;
use Illuminate\Database\Eloquent\SoftDeletes;

class HrPosition extends Model
{
    use HasFactory, BelongsToTenant, Auditable, SoftDeletes;

    protected $table = 'hr_positions';

    protected $fillable = [
        'tenant_id',
        'department_id',
        'title',
        'code',
        'description',
        'salary_grade',
        'is_active',
    ];

    protected function casts(): array
    {
        return [
            'is_active' => 'boolean',
        ];
    }

    protected array $auditEvents = ['created', 'updated', 'deleted'];

    // ─── Relationships ────────────────────────────────────────

    public function tenant(): BelongsTo
    {
        return $this->belongsTo(Tenant::class);
    }

    public function department(): BelongsTo
    {
        return $this->belongsTo(HrDepartment::class, 'department_id');
    }

    public function employees(): HasMany
    {
        return $this->hasMany(HrEmployee::class, 'position_id');
    }

    // ─── Scopes ───────────────────────────────────────────────

    public function scopeActive($query)
    {
        return $query->where('is_active', true);
    }

    public function scopeForDepartment($query, int $departmentId)
    {
        return $query->where('department_id', $departmentId);
    }

    // ─── Defaults ────────────────────────────────────────────

    /**
     * Create default positions for a new tenant (dermatology clinic).
     */
    public static function createDefaultsForTenant(int $tenantId): int
    {
        $defaults = [
            ['title' => 'Dermatologist', 'code' => 'DERM', 'description' => 'Licensed dermatologist providing consultations, diagnoses, and treatments.', 'salary_grade' => 'A'],
            ['title' => 'Branch Manager', 'code' => 'CMGR', 'description' => 'Oversees daily clinic operations, staff scheduling, and administrative tasks.', 'salary_grade' => 'B'],
            ['title' => 'Clinic Nurse', 'code' => 'NURSE', 'description' => 'Assists dermatologists with procedures, patient prep, and clinical support.', 'salary_grade' => 'C'],
            ['title' => 'Receptionist', 'code' => 'RCPT', 'description' => 'Handles patient check-in, appointment scheduling, and front-desk inquiries.', 'salary_grade' => 'D'],
            ['title' => 'Aesthetician', 'code' => 'ESTH', 'description' => 'Performs non-invasive skin treatments such as facials, peels, and laser procedures.', 'salary_grade' => 'C'],
            ['title' => 'Medical Assistant', 'code' => 'MA', 'description' => 'Supports clinical staff with patient intake, vitals, and record-keeping.', 'salary_grade' => 'D'],
            ['title' => 'Pharmacist', 'code' => 'PHRM', 'description' => 'Manages in-clinic dispensary, medication inventory, and patient counseling.', 'salary_grade' => 'B'],
        ];

        $created = 0;
        foreach ($defaults as $pos) {
            $exists = static::withoutGlobalScopes()
                ->where('tenant_id', $tenantId)
                ->where('code', $pos['code'])
                ->exists();

            if (!$exists) {
                static::create(array_merge($pos, [
                    'tenant_id' => $tenantId,
                    'is_active' => true,
                ]));
                $created++;
            }
        }

        return $created;
    }
}
