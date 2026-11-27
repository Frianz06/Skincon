<?php

namespace App\Models;

use App\Traits\BelongsToTenant;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
use Illuminate\Database\Eloquent\Relations\HasMany;
use Illuminate\Database\Eloquent\SoftDeletes;

class HrWorkSchedule extends Model
{
    use BelongsToTenant, SoftDeletes;

    protected $table = 'hr_work_schedules';

    protected $fillable = [
        'tenant_id',
        'name',
        'code',
        'description',
        'is_default',
        'is_active',
    ];

    protected function casts(): array
    {
        return [
            'is_default' => 'boolean',
            'is_active' => 'boolean',
        ];
    }

    // ─── Relationships ────────────────────────────────────────

    public function tenant(): BelongsTo
    {
        return $this->belongsTo(Tenant::class);
    }

    public function days(): HasMany
    {
        return $this->hasMany(HrWorkScheduleDay::class, 'work_schedule_id')->orderBy('day_of_week');
    }

    public function employees(): HasMany
    {
        return $this->hasMany(HrEmployee::class, 'work_schedule_id');
    }

    // ─── Scopes ───────────────────────────────────────────────

    public function scopeActive($query)
    {
        return $query->where('is_active', true);
    }

    // ─── Helpers ──────────────────────────────────────────────

    public function getDayConfig(int $dayOfWeek): ?HrWorkScheduleDay
    {
        return $this->days->firstWhere('day_of_week', $dayOfWeek);
    }

    public function getWeeklyHours(): float
    {
        return $this->days->where('is_rest_day', false)->sum('total_hours') ?? 0;
    }

    public function getWorkingDaysPerWeek(): int
    {
        return $this->days->where('is_rest_day', false)->count();
    }

    /**
     * Create default schedules for a new tenant.
     */
    public static function createDefaultsForTenant(int $tenantId): void
    {
        $schedules = [
            [
                'name' => 'Full Day',
                'code' => 'FULL_DAY',
                'description' => 'Standard Mon-Fri 8AM-5PM schedule',
                'is_default' => true,
                'days' => [
                    ['day' => 0, 'rest' => true],
                    ['day' => 1, 'start' => '08:00', 'end' => '17:00', 'break_start' => '12:00', 'break_end' => '13:00', 'hours' => 8],
                    ['day' => 2, 'start' => '08:00', 'end' => '17:00', 'break_start' => '12:00', 'break_end' => '13:00', 'hours' => 8],
                    ['day' => 3, 'start' => '08:00', 'end' => '17:00', 'break_start' => '12:00', 'break_end' => '13:00', 'hours' => 8],
                    ['day' => 4, 'start' => '08:00', 'end' => '17:00', 'break_start' => '12:00', 'break_end' => '13:00', 'hours' => 8],
                    ['day' => 5, 'start' => '08:00', 'end' => '17:00', 'break_start' => '12:00', 'break_end' => '13:00', 'hours' => 8],
                    ['day' => 6, 'rest' => true],
                ],
            ],
            [
                'name' => 'Morning Shift',
                'code' => 'MORNING',
                'description' => 'Mon-Sat 6AM-2PM shift',
                'is_default' => false,
                'days' => [
                    ['day' => 0, 'rest' => true],
                    ['day' => 1, 'start' => '06:00', 'end' => '14:00', 'break_start' => '10:00', 'break_end' => '10:30', 'hours' => 7.5],
                    ['day' => 2, 'start' => '06:00', 'end' => '14:00', 'break_start' => '10:00', 'break_end' => '10:30', 'hours' => 7.5],
                    ['day' => 3, 'start' => '06:00', 'end' => '14:00', 'break_start' => '10:00', 'break_end' => '10:30', 'hours' => 7.5],
                    ['day' => 4, 'start' => '06:00', 'end' => '14:00', 'break_start' => '10:00', 'break_end' => '10:30', 'hours' => 7.5],
                    ['day' => 5, 'start' => '06:00', 'end' => '14:00', 'break_start' => '10:00', 'break_end' => '10:30', 'hours' => 7.5],
                    ['day' => 6, 'start' => '06:00', 'end' => '14:00', 'break_start' => '10:00', 'break_end' => '10:30', 'hours' => 7.5],
                ],
            ],
            [
                'name' => 'Afternoon Shift',
                'code' => 'AFTERNOON',
                'description' => 'Mon-Sat 2PM-10PM shift',
                'is_default' => false,
                'days' => [
                    ['day' => 0, 'rest' => true],
                    ['day' => 1, 'start' => '14:00', 'end' => '22:00', 'break_start' => '18:00', 'break_end' => '18:30', 'hours' => 7.5],
                    ['day' => 2, 'start' => '14:00', 'end' => '22:00', 'break_start' => '18:00', 'break_end' => '18:30', 'hours' => 7.5],
                    ['day' => 3, 'start' => '14:00', 'end' => '22:00', 'break_start' => '18:00', 'break_end' => '18:30', 'hours' => 7.5],
                    ['day' => 4, 'start' => '14:00', 'end' => '22:00', 'break_start' => '18:00', 'break_end' => '18:30', 'hours' => 7.5],
                    ['day' => 5, 'start' => '14:00', 'end' => '22:00', 'break_start' => '18:00', 'break_end' => '18:30', 'hours' => 7.5],
                    ['day' => 6, 'start' => '14:00', 'end' => '22:00', 'break_start' => '18:00', 'break_end' => '18:30', 'hours' => 7.5],
                ],
            ],
        ];

        foreach ($schedules as $scheduleData) {
            $days = $scheduleData['days'];
            unset($scheduleData['days']);

            $schedule = static::create(array_merge($scheduleData, ['tenant_id' => $tenantId]));

            foreach ($days as $day) {
                HrWorkScheduleDay::create([
                    'work_schedule_id' => $schedule->id,
                    'day_of_week' => $day['day'],
                    'is_rest_day' => $day['rest'] ?? false,
                    'start_time' => $day['start'] ?? null,
                    'end_time' => $day['end'] ?? null,
                    'break_start' => $day['break_start'] ?? null,
                    'break_end' => $day['break_end'] ?? null,
                    'total_hours' => $day['hours'] ?? null,
                ]);
            }
        }
    }
}
