<?php

namespace App\Traits;

use App\Services\AuditService;

/**
 * Trait Auditable
 * 
 * Apply this trait to models that should automatically log audit events
 * for create, update, and delete operations.
 */
trait Auditable
{
    /**
     * Store original values outside the model to avoid Eloquent persisting them.
     */
    protected static array $auditOriginalCache = [];

    /**
     * Boot the Auditable trait.
     */
    protected static function bootAuditable(): void
    {
        // Log model creation
        static::created(function ($model) {
            if ($model->shouldAudit('created')) {
                AuditService::logCreated($model);
            }
        });

        // Log model updates
        static::updating(function ($model) {
            // Store original values in a static cache keyed by model class+id
            $key = get_class($model) . ':' . $model->getKey();
            static::$auditOriginalCache[$key] = $model->getOriginal();
        });

        static::updated(function ($model) {
            if ($model->shouldAudit('updated') && !empty($model->getChanges())) {
                $key = get_class($model) . ':' . $model->getKey();
                $originalValues = static::$auditOriginalCache[$key] ?? [];
                unset(static::$auditOriginalCache[$key]);
                AuditService::logUpdated($model, $originalValues);
            }
        });

        // Log model deletion
        static::deleted(function ($model) {
            if ($model->shouldAudit('deleted')) {
                AuditService::logDeleted($model);
            }
        });
    }

    /**
     * Determine if the given event should be audited.
     * Override in model to customize.
     */
    public function shouldAudit(string $event): bool
    {
        // Check if model has auditEvents property
        if (property_exists($this, 'auditEvents')) {
            return in_array($event, $this->auditEvents);
        }

        // Default: audit all events
        return true;
    }

    /**
     * Get the fields that should be hidden from audit logs.
     * Override in model to customize.
     */
    public function getAuditExclude(): array
    {
        if (property_exists($this, 'auditExclude')) {
            return $this->auditExclude;
        }

        // Default sensitive fields to exclude
        return [
            'password',
            'remember_token',
            'two_factor_secret',
            'two_factor_recovery_codes',
        ];
    }

    /**
     * Prepare model data for audit, excluding sensitive fields.
     */
    public function toAuditArray(): array
    {
        $data = $this->toArray();
        $exclude = $this->getAuditExclude();

        return array_diff_key($data, array_flip($exclude));
    }
}
