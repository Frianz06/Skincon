<?php

namespace App\Services;

use Illuminate\Support\Facades\Http;
use Illuminate\Support\Facades\Log;

class PayMongoService
{
    private string $secretKey;
    private string $baseUrl = 'https://api.paymongo.com/v1';

    public function __construct()
    {
        $this->secretKey = config('services.paymongo.secret_key', '');
    }

    /**
     * Create a PayMongo Checkout Session.
     *
     * Supports: gcash, maya, card, grab_pay
     */
    public function createCheckoutSession(array $params): ?array
    {
        $amount = (int) round($params['amount'] * 100); // PayMongo uses centavos
        $description = $params['description'] ?? 'Consultation Payment';
        $paymentMethods = $params['payment_methods'] ?? ['gcash'];
        $successUrl = $params['success_url'];
        $cancelUrl = $params['cancel_url'];
        $metadata = $params['metadata'] ?? [];

        try {
            $attributes = [
                'line_items' => [
                    [
                        'name' => $description,
                        'quantity' => 1,
                        'amount' => $amount,
                        'currency' => 'PHP',
                    ],
                ],
                'payment_method_types' => $paymentMethods,
                'success_url' => $successUrl,
                'cancel_url' => $cancelUrl,
                'description' => $description,
                'metadata' => $metadata,
            ];

            // Pre-fill customer billing info so they don't have to type it
            if (!empty($params['billing'])) {
                $attributes['billing'] = $params['billing'];
            }

            $response = Http::withBasicAuth($this->secretKey, '')
                ->post("{$this->baseUrl}/checkout_sessions", [
                    'data' => [
                        'attributes' => $attributes,
                    ],
                ]);

            if ($response->successful()) {
                $data = $response->json('data');
                return [
                    'checkout_session_id' => $data['id'],
                    'checkout_url' => $data['attributes']['checkout_url'],
                    'status' => $data['attributes']['status'],
                ];
            }

            Log::error('PayMongo checkout session failed', [
                'status' => $response->status(),
                'body' => $response->json(),
            ]);

            return null;
        } catch (\Exception $e) {
            Log::error('PayMongo error: ' . $e->getMessage());
            return null;
        }
    }

    /**
     * Retrieve a checkout session to verify payment status.
     */
    public function getCheckoutSession(string $sessionId): ?array
    {
        try {
            $response = Http::withBasicAuth($this->secretKey, '')
                ->get("{$this->baseUrl}/checkout_sessions/{$sessionId}");

            if ($response->successful()) {
                $data = $response->json('data');
                return [
                    'id' => $data['id'],
                    'status' => $data['attributes']['status'],
                    'payment_intent' => $data['attributes']['payment_intent'] ?? null,
                    'payments' => $data['attributes']['payments'] ?? [],
                    'metadata' => $data['attributes']['metadata'] ?? [],
                ];
            }

            return null;
        } catch (\Exception $e) {
            Log::error('PayMongo getCheckoutSession error: ' . $e->getMessage());
            return null;
        }
    }

    /**
     * Map our payment method names to PayMongo payment method types.
     */
    public static function mapPaymentMethods(string $method): array
    {
        return match ($method) {
            'gcash' => ['gcash'],
            'maya' => ['paymaya'],
            'card' => ['card'],
            'grab_pay' => ['grab_pay'],
            default => ['gcash', 'paymaya', 'card'],
        };
    }
}
