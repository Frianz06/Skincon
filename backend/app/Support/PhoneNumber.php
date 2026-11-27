<?php

namespace App\Support;

class PhoneNumber
{
    /**
     * Normalise any Philippine mobile number to the canonical 11-digit form: 09XXXXXXXXX.
     *
     * Accepts what people actually type or paste:
     *   +63 917 123 4567 / 0063 917..., 63917..., 9171234567, 09171234567
     * so nobody has to manually delete the "+63" before they can save or pay.
     */
    public static function normalize(?string $phone): ?string
    {
        if ($phone === null || trim($phone) === '') {
            return null;
        }

        $digits = preg_replace('/\D/', '', $phone);

        if ($digits === '') {
            return null;
        }

        // 0063917xxxxxxx -> 63917xxxxxxx
        if (str_starts_with($digits, '0063')) {
            $digits = substr($digits, 2);
        }

        // 63917xxxxxxx -> 0917xxxxxxx
        if (str_starts_with($digits, '63') && strlen($digits) === 12) {
            $digits = '0' . substr($digits, 2);
        }

        // 917xxxxxxx -> 0917xxxxxxx
        if (strlen($digits) === 10 && str_starts_with($digits, '9')) {
            $digits = '0' . $digits;
        }

        return $digits;
    }

    /**
     * Is this a valid 11-digit PH mobile number?
     * Used for personal contact numbers, where the panel requires 11 digits only.
     */
    public static function isValid(?string $phone): bool
    {
        return (bool) preg_match('/^09\d{9}$/', (string) self::normalize($phone));
    }

    /**
     * Landline numbers are optional and kept in their own field, so a clinic can
     * publish both a mobile and a landline. Area code + subscriber number,
     * e.g. Cavite (046) 419-1234 -> 0464191234.
     */
    public const LANDLINE_REGEX = '/^0\d{9,10}$/';

    /**
     * Strip formatting people naturally type: "(046) 419-1234" -> "0464191234".
     */
    public static function normalizeLandline(?string $phone): ?string
    {
        if ($phone === null || trim($phone) === '') {
            return null;
        }

        $digits = preg_replace('/\D/', '', $phone);

        return $digits === '' ? null : $digits;
    }

    public static function isValidLandline(?string $phone): bool
    {
        return (bool) preg_match(self::LANDLINE_REGEX, (string) self::normalizeLandline($phone));
    }
}
