<?php

namespace App\Services;

use App\Models\AuditLog;
use App\Models\User;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;

class AuditService
{
    /**
     * Log an audit event.
     */
    public static function log(
        string $action,
        string $category,
        ?Model $model = null,
        ?array $oldValues = null,
        ?array $newValues = null,
        ?string $description = null,
        ?array $metadata = null
    ): AuditLog {
        $user = Auth::user();
        $request = request();

        return AuditLog::create([
            'tenant_id' => $user?->tenant_id,
            'user_id' => $user?->id,
            'user_name' => $user?->name,
            'user_email' => $user?->email,
            'action' => $action,
            'action_category' => $category,
            'auditable_type' => $model ? get_class($model) : null,
            'auditable_id' => $model?->id,
            'auditable_name' => self::getModelName($model),
            'old_values' => $oldValues,
            'new_values' => $newValues,
            'description' => $description,
            'ip_address' => $request?->ip(),
            'user_agent' => $request?->userAgent(),
            'method' => $request?->method(),
            'url' => $request?->fullUrl(),
            'metadata' => $metadata,
        ]);
    }

    /**
     * Log a model creation.
     */
    public static function logCreated(Model $model, ?string $category = null, ?string $description = null): AuditLog
    {
        $category = $category ?? self::getCategoryFromModel($model);
        $description = $description ?? self::getModelName($model) . ' was created';

        return self::log(
            AuditLog::ACTION_CREATED,
            $category,
            $model,
            null,
            $model->toArray(),
            $description
        );
    }

    /**
     * Log a model update.
     */
    public static function logUpdated(Model $model, array $oldValues, ?string $category = null, ?string $description = null): AuditLog
    {
        $category = $category ?? self::getCategoryFromModel($model);
        $description = $description ?? self::getModelName($model) . ' was updated';

        // Only include changed fields
        $changedFields = array_keys($model->getChanges());
        $oldFiltered = array_intersect_key($oldValues, array_flip($changedFields));
        $newFiltered = array_intersect_key($model->toArray(), array_flip($changedFields));

        return self::log(
            AuditLog::ACTION_UPDATED,
            $category,
            $model,
            $oldFiltered,
            $newFiltered,
            $description
        );
    }

    /**
     * Log a model deletion.
     */
    public static function logDeleted(Model $model, ?string $category = null, ?string $description = null): AuditLog
    {
        $category = $category ?? self::getCategoryFromModel($model);
        $description = $description ?? self::getModelName($model) . ' was deleted';

        return self::log(
            AuditLog::ACTION_DELETED,
            $category,
            $model,
            $model->toArray(),
            null,
            $description
        );
    }

    /**
     * Log authentication events.
     */
    public static function logAuth(string $action, ?User $user = null, ?string $description = null, ?array $metadata = null): AuditLog
    {
        $currentUser = $user ?? Auth::user();
        $request = request();

        return AuditLog::create([
            'tenant_id' => $currentUser?->tenant_id,
            'user_id' => $currentUser?->id,
            'user_name' => $currentUser?->name ?? $metadata['email'] ?? null,
            'user_email' => $currentUser?->email ?? $metadata['email'] ?? null,
            'action' => $action,
            'action_category' => AuditLog::CATEGORY_AUTH,
            'auditable_type' => User::class,
            'auditable_id' => $currentUser?->id,
            'auditable_name' => $currentUser?->name,
            'description' => $description,
            'ip_address' => $request?->ip(),
            'user_agent' => $request?->userAgent(),
            'method' => $request?->method(),
            'url' => $request?->fullUrl(),
            'metadata' => $metadata,
        ]);
    }

    /**
     * Log role/permission changes.
     */
    public static function logRbac(string $action, ?Model $model = null, ?array $oldValues = null, ?array $newValues = null, ?string $description = null): AuditLog
    {
        return self::log(
            $action,
            AuditLog::CATEGORY_RBAC,
            $model,
            $oldValues,
            $newValues,
            $description
        );
    }

    /**
     * Log credential verification events.
     */
    public static function logCredential(string $action, ?Model $credential = null, ?string $description = null, ?array $metadata = null): AuditLog
    {
        return self::log(
            $action,
            AuditLog::CATEGORY_CREDENTIAL,
            $credential,
            null,
            null,
            $description,
            $metadata
        );
    }

    /**
     * Get human-readable model name.
     */
    protected static function getModelName(?Model $model): ?string
    {
        if (!$model) {
            return null;
        }

        // Try common name attributes
        if (isset($model->name)) {
            return $model->name;
        }
        if (isset($model->title)) {
            return $model->title;
        }
        if (isset($model->email)) {
            return $model->email;
        }

        // Fallback to class name with ID
        return class_basename($model) . ' #' . $model->id;
    }

    /**
     * Determine category from model class.
     */
    protected static function getCategoryFromModel(Model $model): string
    {
        $className = class_basename($model);

        return match ($className) {
            'User' => AuditLog::CATEGORY_USER,
            'Role' => AuditLog::CATEGORY_RBAC,
            'Tenant' => AuditLog::CATEGORY_TENANT,
            'Clinic' => AuditLog::CATEGORY_CLINIC,
            'Consultation' => AuditLog::CATEGORY_CONSULTATION,
            'Order' => AuditLog::CATEGORY_ORDER,
            'Product' => AuditLog::CATEGORY_PRODUCT,
            'Service' => AuditLog::CATEGORY_SERVICE,
            'Appointment' => AuditLog::CATEGORY_APPOINTMENT,
            'CredentialSubmission' => AuditLog::CATEGORY_CREDENTIAL,
            'HrEmployee', 'HrDepartment', 'HrPosition' => AuditLog::CATEGORY_HR_EMPLOYEE,
            'HrTimeEntry' => AuditLog::CATEGORY_HR_ATTENDANCE,
            'HrLeaveRequest', 'HrLeaveBalance', 'HrLeaveType' => AuditLog::CATEGORY_HR_LEAVE,
            'HrPayrollRun', 'HrPayrollItem', 'HrSalaryComponent', 'HrPayrollApproval' => AuditLog::CATEGORY_HR_PAYROLL,
            'HrPayslip' => AuditLog::CATEGORY_HR_PAYSLIP,
            default => AuditLog::CATEGORY_SYSTEM,
        };
    }

    /**
     * Get audit logs for a specific model.
     */
    public static function getLogsFor(Model $model, int $limit = 50)
    {
        return AuditLog::where('auditable_type', get_class($model))
            ->where('auditable_id', $model->id)
            ->orderBy('created_at', 'desc')
            ->limit($limit)
            ->get();
    }
}
