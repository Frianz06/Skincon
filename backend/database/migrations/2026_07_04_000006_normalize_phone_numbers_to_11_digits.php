<?php

use App\Support\PhoneNumber;
use Illuminate\Database\Migrations\Migration;
use Illuminate\Support\Facades\DB;

/**
 * Existing records stored phones as +639XXXXXXXXX. The platform now uses the
 * canonical 11-digit 09XXXXXXXXX form, so convert what is already stored —
 * otherwise users must manually delete the "+63" before they can save or pay.
 */
return new class extends Migration
{
    public function up(): void
    {
        foreach (['users' => 'phone_number', 'clinics' => 'phone_number'] as $table => $column) {
            if (!\Illuminate\Support\Facades\Schema::hasColumn($table, $column)) {
                continue;
            }

            DB::table($table)
                ->whereNotNull($column)
                ->where($column, '!=', '')
                ->orderBy('id')
                ->chunkById(200, function ($rows) use ($table, $column) {
                    foreach ($rows as $row) {
                        $normalized = PhoneNumber::normalize($row->{$column});
                        if ($normalized && $normalized !== $row->{$column}) {
                            DB::table($table)->where('id', $row->id)->update([$column => $normalized]);
                        }
                    }
                });
        }

        // Patient emergency contacts follow the same format
        if (\Illuminate\Support\Facades\Schema::hasColumn('patients', 'emergency_contact_phone')) {
            DB::table('patients')
                ->whereNotNull('emergency_contact_phone')
                ->where('emergency_contact_phone', '!=', '')
                ->orderBy('id')
                ->chunkById(200, function ($rows) {
                    foreach ($rows as $row) {
                        $normalized = PhoneNumber::normalize($row->emergency_contact_phone);
                        if ($normalized && $normalized !== $row->emergency_contact_phone) {
                            DB::table('patients')->where('id', $row->id)->update(['emergency_contact_phone' => $normalized]);
                        }
                    }
                });
        }
    }

    public function down(): void
    {
        // Normalising is not reversible — the original formatting is not retained.
    }
};
