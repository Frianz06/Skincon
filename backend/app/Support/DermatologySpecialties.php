<?php

namespace App\Support;

class DermatologySpecialties
{
    /**
     * Shared specialty taxonomy for services and dermatologist profiles.
     */
    public static function all(): array
    {
        return [
            'General Dermatology',
            'Cosmetic Dermatology',
            'Acne Treatment',
            'Anti-Aging',
            'Laser & Light Therapy',
            'Facial Treatments',
            'Hair & Scalp',
            'Nail Care',
            'Skin Surgery',
            'Pediatric Dermatology',
        ];
    }
}
