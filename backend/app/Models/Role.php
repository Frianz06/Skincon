<?php

namespace App\Models;

use Spatie\Permission\Models\Role as SpatieRole;
use Illuminate\Database\Eloquent\Builder;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

class Role extends SpatieRole
{
    protected $fillable = ['name', 'guard_name', 'tenant_id', 'is_system_role', 'description'];

    protected $casts = [
        'is_system_role' => 'boolean',
    ];

    /**
     * Roles are tenant-scoped, but Spatie's uniqueness check only looks at
     * name + guard. That makes a tenant's "Owner" role collide with the global
     * system "owner" role (MySQL collation is case-insensitive), so tenants
     * silently never received their auto-generated role.
     *
     * Scope the duplicate check to the tenant instead: the same role name may
     * exist once per tenant, and once globally as a system role.
     */
    public static function create(array $attributes = [])
    {
        $attributes['guard_name'] ??= config('auth.defaults.guard');
        $tenantId = $attributes['tenant_id'] ?? null;

        $duplicate = static::withoutGlobalScopes()
            ->where('name', $attributes['name'])
            ->where('guard_name', $attributes['guard_name'])
            ->when(
                $tenantId === null,
                fn ($q) => $q->whereNull('tenant_id'),
                fn ($q) => $q->where('tenant_id', $tenantId)
            )
            ->first();

        if ($duplicate) {
            throw \Spatie\Permission\Exceptions\RoleAlreadyExists::create(
                $attributes['name'],
                $attributes['guard_name']
            );
        }

        return static::query()->create($attributes);
    }

    /**
     * Tenant relationship
     */
    public function tenant(): BelongsTo
    {
        return $this->belongsTo(Tenant::class);
    }

    /**
     * Scope: System roles (global roles)
     */
    public function scopeSystemRoles(Builder $query): Builder
    {
        return $query->where('is_system_role', true)->whereNull('tenant_id');
    }

    /**
     * Scope: Custom roles for a specific tenant
     */
    public function scopeForTenant(Builder $query, int $tenantId): Builder
    {
        return $query->where('is_system_role', false)->where('tenant_id', $tenantId);
    }

    /**
     * Scope: All roles accessible by a tenant (clinic-relevant system + custom)
     * Excludes platform-only roles like platform_admin, owner, and patient
     */
    public function scopeAccessibleByTenant(Builder $query, int $tenantId): Builder
    {
        // Clinic-relevant system roles that tenant users should see
        $clinicSystemRoles = ['branch_manager', 'dermatologist', 'staff'];

        return $query->where(function ($q) use ($tenantId, $clinicSystemRoles) {
            $q->where(function ($qq) use ($clinicSystemRoles) {
                    $qq->where('is_system_role', true)
                       ->whereIn('name', $clinicSystemRoles);
                })
              ->orWhere(function ($qq) use ($tenantId) {
                  $qq->where('is_system_role', false)->where('tenant_id', $tenantId);
              });
        });
    }

    /**
     * Check if role is deletable
     */
    public function isDeletable(): bool
    {
        // System roles cannot be deleted, custom roles can always be deleted
        return !$this->is_system_role;
    }

    /**
     * Check if role is editable
     */
    public function isEditable(): bool
    {
        return !$this->is_system_role;
    }
}
