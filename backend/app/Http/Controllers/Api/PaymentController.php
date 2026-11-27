<?php

namespace App\Http\Controllers\Api;

use App\Events\PaymentCompleted;
use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use Illuminate\Http\JsonResponse;
use Illuminate\Support\Facades\Log;
use Illuminate\Support\Str;
use App\Models\Appointment;

class PaymentController extends Controller
{
    /**
     * Create a payment intent for an appointment or other payable
     */
    public function createIntent(Request $request): JsonResponse
    {
        $request->validate([
            'payable_type' => 'required|string|in:appointment,consultation',
            'payable_id' => 'required|integer',
            'payment_method' => 'required|string|in:card,gcash,cash',
        ]);

        $payableType = $request->payable_type;
        $payableId = $request->payable_id;
        $paymentMethod = $request->payment_method;

        // Get the payable model
        if ($payableType === 'appointment') {
            $payable = Appointment::find($payableId);

            if (!$payable) {
                return response()->json([
                    'success' => false,
                    'message' => 'Appointment not found',
                ], 404);
            }

            // Verify ownership
            if ($payable->patient_id !== auth()->id()) {
                return response()->json([
                    'success' => false,
                    'message' => 'Unauthorized',
                ], 403);
            }

            // Check if already paid
            if ($payable->payment_status === 'paid') {
                return response()->json([
                    'success' => false,
                    'message' => 'This appointment has already been paid',
                ], 400);
            }

            $amount = $payable->total_amount;
            $description = "Payment for appointment #{$payable->appointment_number}";
        } else {
            // Handle consultation payments if needed
            return response()->json([
                'success' => false,
                'message' => 'Consultation payments not yet implemented',
            ], 400);
        }

        // Generate a mock payment intent (in production, integrate with Stripe/PayMongo)
        $paymentIntent = [
            'id' => 'pi_' . Str::random(24),
            'client_secret' => 'pi_' . Str::random(24) . '_secret_' . Str::random(24),
            'amount' => $amount,
            'currency' => 'PHP',
            'status' => 'requires_payment_method',
            'payment_method' => $paymentMethod,
            'payable_type' => $payableType,
            'payable_id' => $payableId,
            'description' => $description,
        ];

        // For cash payments, we don't need a payment intent - just mark as pending payment at clinic
        if ($paymentMethod === 'cash') {
            $payable->payment_method = 'cash';
            $payable->payment_status = 'pending'; // Will be marked paid when patient pays at clinic
            $payable->save();

            return response()->json([
                'success' => true,
                'message' => 'Cash payment selected. Please pay at the clinic counter.',
                'data' => [
                    'payment_method' => 'cash',
                    'amount' => $amount,
                    'status' => 'pending_at_clinic',
                    'payable_type' => $payableType,
                    'payable_id' => $payableId,
                ],
            ]);
        }

        // For GCash, generate QR code or redirect URL (mock for now)
        if ($paymentMethod === 'gcash') {
            $payable->payment_method = 'gcash';
            $payable->payment_status = 'pending';
            $payable->save();

            return response()->json([
                'success' => true,
                'message' => 'GCash payment initiated',
                'data' => [
                    'payment_intent_id' => $paymentIntent['id'],
                    'payment_method' => 'gcash',
                    'amount' => $amount,
                    'status' => 'pending',
                    'checkout_url' => 'https://gcash.com/checkout/' . $paymentIntent['id'], // Mock URL
                    'qr_code' => null, // Would contain QR code data in production
                    'payable_type' => $payableType,
                    'payable_id' => $payableId,
                ],
            ]);
        }

        // For card payments
        if ($paymentMethod === 'card') {
            $payable->payment_method = 'card';
            $payable->payment_status = 'pending';
            $payable->save();

            return response()->json([
                'success' => true,
                'message' => 'Card payment intent created',
                'data' => [
                    'payment_intent_id' => $paymentIntent['id'],
                    'client_secret' => $paymentIntent['client_secret'],
                    'payment_method' => 'card',
                    'amount' => $amount,
                    'status' => 'requires_payment_method',
                    'payable_type' => $payableType,
                    'payable_id' => $payableId,
                ],
            ], 201);
        }

        return response()->json([
            'success' => false,
            'message' => 'Invalid payment method',
        ], 400);
    }

    /**
     * Confirm a payment (webhook or manual confirmation)
     */
    public function confirm(Request $request): JsonResponse
    {
        $request->validate([
            'payment_intent_id' => 'required|string',
            'payable_type' => 'required|string|in:appointment,consultation',
            'payable_id' => 'required|integer',
        ]);

        $payableType = $request->payable_type;
        $payableId = $request->payable_id;

        if ($payableType === 'appointment') {
            $payable = Appointment::find($payableId);

            if (!$payable) {
                return response()->json([
                    'success' => false,
                    'message' => 'Appointment not found',
                ], 404);
            }

            // Mark as paid
            $payable->payment_status = 'paid';
            $payable->paid_at = now();
            $payable->save();

            // Fire commission event
            if ($payable->clinic_id) {
                $tenant = $payable->clinic?->tenant;
                if ($tenant) {
                    PaymentCompleted::dispatch(
                        $tenant->id,
                        'appointment',
                        $payable->id,
                        (float) $payable->total_amount
                    );
                }
            }

            return response()->json([
                'success' => true,
                'message' => 'Payment confirmed successfully',
                'data' => [
                    'payable_type' => $payableType,
                    'payable_id' => $payableId,
                    'payment_status' => 'paid',
                    'paid_at' => $payable->paid_at,
                ],
            ]);
        }

        return response()->json([
            'success' => false,
            'message' => 'Invalid payable type',
        ], 400);
    }

    /**
     * Get payment status
     */
    public function status(Request $request, string $paymentIntentId): JsonResponse
    {
        // In production, this would check with payment provider
        // For now, return mock status
        return response()->json([
            'success' => true,
            'data' => [
                'payment_intent_id' => $paymentIntentId,
                'status' => 'pending', // or 'succeeded', 'failed'
            ],
        ]);
    }

    /**
     * Simulate payment success (for development/testing)
     */
    public function simulateSuccess(Request $request): JsonResponse
    {
        $request->validate([
            'payable_type' => 'required|string|in:appointment,consultation',
            'payable_id' => 'required|integer',
        ]);

        $payableType = $request->payable_type;
        $payableId = $request->payable_id;

        if ($payableType === 'appointment') {
            $payable = Appointment::find($payableId);

            if (!$payable) {
                return response()->json([
                    'success' => false,
                    'message' => 'Appointment not found',
                ], 404);
            }

            // Verify ownership
            if ($payable->patient_id !== auth()->id()) {
                return response()->json([
                    'success' => false,
                    'message' => 'Unauthorized',
                ], 403);
            }

            // Mark as paid
            $payable->payment_status = 'paid';
            $payable->paid_at = now();
            $payable->save();

            // Fire commission event
            if ($payable->clinic_id) {
                $tenant = $payable->clinic?->tenant;
                if ($tenant) {
                    PaymentCompleted::dispatch(
                        $tenant->id,
                        'appointment',
                        $payable->id,
                        (float) $payable->total_amount
                    );
                }
            }

            return response()->json([
                'success' => true,
                'message' => 'Payment simulated successfully',
                'data' => $payable->load(['service', 'clinic', 'patient']),
            ]);
        }

        return response()->json([
            'success' => false,
            'message' => 'Invalid payable type',
        ], 400);
    }
}
