<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

class ConsultationImage extends Model
{
    use HasFactory;

    protected $fillable = [
        'consultation_id',
        'image_path',
        'image_metadata',
        'image_type',
        'body_part',
        'angle',
        'notes',
        'order',
    ];

    protected $casts = [
        'image_metadata' => 'array',
        'order' => 'integer',
    ];

    /**
     * Relationships
     */
    public function consultation(): BelongsTo
    {
        return $this->belongsTo(Consultation::class);
    }
}
