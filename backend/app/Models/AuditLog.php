<?php

namespace App\Models;

use App\Traits\BelongsToTenant;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
use Illuminate\Database\Eloquent\Relations\MorphTo;

class AuditLog extends Model
{
    use BelongsToTenant;

    protected $fillable = [
        'tenant_id',
        'user_id',
        'user_name',
        'user_email',
        'action',
        'action_category',
        'auditable_type',
        'auditable_id',
        'auditable_name',
        'old_values',
        'new_values',
        'description',
        'ip_address',
        'user_agent',
        'method',
        'url',
        'metadata',
    ];

    protected $casts = [
        'old_values' => 'array',
        'new_values' => 'array',
        'metadata' => 'array',
        'created_at' => 'datetime',
        'updated_at' => 'datetime',
    ];

    /**
     * Action categories for filtering
     */
    const CATEGORY_AUTH = 'auth';
    const CATEGORY_RBAC = 'rbac';
    const CATEGORY_CREDENTIAL = 'credential';
    const CATEGORY_CONSULTATION = 'consultation';
    const CATEGORY_ORDER = 'order';
    const CATEGORY_PRODUCT = 'product';
    const CATEGORY_SERVICE = 'service';
    const CATEGORY_APPOINTMENT = 'appointment';
    const CATEGORY_USER = 'user';
    const CATEGORY_TENANT = 'tenant';
    const CATEGORY_CLINIC = 'clinic';
    const CATEGORY_HR_EMPLOYEE = 'hr_employee';
    const CATEGORY_HR_ATTENDANCE = 'hr_attendance';
    const CATEGORY_HR_LEAVE = 'hr_leave';
    const CATEGORY_HR_PAYROLL = 'hr_payroll';
    const CATEGORY_HR_PAYSLIP = 'hr_payslip';
    const CATEGORY_SYSTEM = 'system';

    /**
     * Common actions
     */
    const ACTION_CREATED = 'created';
    const ACTION_UPDATED = 'updated';
    const ACTION_DELETED = 'deleted';
    const ACTION_LOGIN = 'login';
    const ACTION_LOGOUT = 'logout';
    const ACTION_LOGIN_FAILED = 'login_failed';
    const ACTION_APPROVED = 'approved';
    const ACTION_REJECTED = 'rejected';
    const ACTION_ASSIGNED = 'assigned';
    const ACTION_UNASSIGNED = 'unassigned';
    const ACTION_VIEWED = 'viewed';
    const ACTION_EXPORTED = 'exported';

    /**
     * Get the user who performed the action.
     */
    public function user(): BelongsTo
    {
        return $this->belongsTo(User::class);
    }

    /**
     * Get the tenant.
     */
    public function tenant(): BelongsTo
    {
        return $this->belongsTo(Tenant::class);
    }

    /**
     * Get the auditable model.
     */
    public function auditable(): MorphTo
    {
        return $this->morphTo();
    }

    /**
     * Scope by action category.
     */
    public function scopeCategory($query, string $category)
    {
        return $query->where('action_category', $category);
    }

    /**
     * Scope by action.
     */
    public function scopeAction($query, string $action)
    {
        return $query->where('action', $action);
    }

    /**
     * Scope by user.
     */
    public function scopeByUser($query, int $userId)
    {
        return $query->where('user_id', $userId);
    }

    /**
     * Scope by date range.
     */
    public function scopeDateRange($query, $startDate, $endDate = null)
    {
        $query->where('created_at', '>=', $startDate);
        
        if ($endDate) {
            $query->where('created_at', '<=', $endDate);
        }
        
        return $query;
    }

    /**
     * Scope by entity type.
     */
    public function scopeForEntity($query, string $type, ?int $id = null)
    {
        $query->where('auditable_type', $type);
        
        if ($id) {
            $query->where('auditable_id', $id);
        }
        
        return $query;
    }

    /**
     * Get formatted action for display.
     */
    public function getFormattedActionAttribute(): string
    {
        return ucfirst(str_replace('_', ' ', $this->action));
    }

    /**
     * Get formatted category for display.
     */
    public function getFormattedCategoryAttribute(): string
    {
        return ucfirst(str_replace('_', ' ', $this->action_category));
    }

    /**
     * Get summary description.
     */
    public function getSummaryAttribute(): string
    {
        if ($this->description) {
            return $this->description;
        }

        $userName = $this->user_name ?? 'System';
        $action = $this->formatted_action;
        $entity = $this->auditable_name ?? class_basename($this->auditable_type ?? 'Unknown');

        return "{$userName} {$action} {$entity}";
    }
}
