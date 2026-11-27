<?php

namespace App\Support;

class CaviteCities
{
    public const PROVINCE = 'Cavite';

    public const POSTAL_CODES = [
        'Alfonso' => '4123',
        'Amadeo' => '4119',
        'Bacoor' => '4102',
        'Carmona' => '4116',
        'Cavite City' => '4100',
        'Dasmariñas' => '4114',
        'General Emilio Aguinaldo' => '4124',
        'General Mariano Alvarez' => '4117',
        'General Trias' => '4107',
        'Imus' => '4103',
        'Indang' => '4122',
        'Kawit' => '4104',
        'Magallanes' => '4113',
        'Maragondon' => '4112',
        'Mendez' => '4121',
        'Naic' => '4110',
        'Noveleta' => '4105',
        'Rosario' => '4106',
        'Silang' => '4118',
        'Tagaytay' => '4120',
        'Tanza' => '4108',
        'Ternate' => '4111',
        'Trece Martires' => '4109',
    ];

    public static function cities(): array
    {
        return array_keys(self::POSTAL_CODES);
    }

    public static function isValidCity(?string $city): bool
    {
        return $city !== null && array_key_exists($city, self::POSTAL_CODES);
    }

    public static function postalCodeFor(?string $city): ?string
    {
        return $city !== null ? (self::POSTAL_CODES[$city] ?? null) : null;
    }
}
