<?php

namespace App\Traits;

use App\Models\Tenant;
use Illuminate\Database\Eloquent\Builder;
use Illuminate\Database\Eloquent\Model;

/**
 * Trait BelongsToTenant
 *
 * Provides automatic tenant scoping for models.
 * When applied to a model, queries will automatically be filtered by the current tenant,
 * and new records will automatically have the tenant_id set.
 *
 * Usage:
 *   class Product extends Model
 *   {
 *       use BelongsToTenant;
 *   }
 *
 * The model must have a `tenant_id` column in its database table.
 */
trait BelongsToTenant
{
    /**
     * Boot the trait.
     */
    protected static function bootBelongsToTenant(): void
    {
        // Add global scope to automatically filter by tenant
        static::addGlobalScope('tenant', function (Builder $builder) {
            // Check if current_tenant is bound in the container
            if (!app()->bound('current_tenant')) {
                return;
            }

            $tenant = app('current_tenant');

            // Only apply scope if we have a tenant context
            // Super admins won't have tenant context set, so they see all data
            if ($tenant instanceof Tenant) {
                $builder->where($builder->getModel()->getTable() . '.tenant_id', $tenant->id);
            }
        });

        // Automatically set tenant_id when creating new records
        static::creating(function (Model $model) {
            // Don't override if tenant_id is already set
            if (!empty($model->tenant_id)) {
                return;
            }

            // Check if current_tenant is bound in the container
            if (!app()->bound('current_tenant')) {
                return;
            }

            $tenant = app('current_tenant');

            if ($tenant instanceof Tenant) {
                $model->tenant_id = $tenant->id;
            }
        });
    }

    /**
     * Get the tenant that owns this model.
     */
    public function tenant()
    {
        return $this->belongsTo(Tenant::class);
    }

    /**
     * Scope query to a specific tenant.
     *
     * @param Builder $query
     * @param int|Tenant $tenant
     * @return Builder
     */
    public function scopeForTenant(Builder $query, int|Tenant $tenant): Builder
    {
        $tenantId = $tenant instanceof Tenant ? $tenant->id : $tenant;

        return $query->withoutGlobalScope('tenant')->where('tenant_id', $tenantId);
    }

    /**
     * Get the model without tenant scoping (for super admin use).
     * This is useful when you need to query across all tenants.
     *
     * @param Builder $query
     * @return Builder
     */
    public function scopeWithoutTenantScope(Builder $query): Builder
    {
        return $query->withoutGlobalScope('tenant');
    }

    /**
     * Check if the model belongs to the given tenant.
     *
     * @param int|Tenant $tenant
     * @return bool
     */
    public function belongsToTenant(int|Tenant $tenant): bool
    {
        $tenantId = $tenant instanceof Tenant ? $tenant->id : $tenant;

        return $this->tenant_id === $tenantId;
    }

    /**
     * Check if the model belongs to the current tenant.
     *
     * @return bool
     */
    public function belongsToCurrentTenant(): bool
    {
        $tenant = app('current_tenant');

        if (!$tenant instanceof Tenant) {
            return false;
        }

        return $this->tenant_id === $tenant->id;
    }
}
