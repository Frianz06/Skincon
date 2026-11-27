<?php

namespace App\Http\Requests;

use Illuminate\Foundation\Http\FormRequest;

class UpdateConsultationRequest extends FormRequest
{
    /**
     * Determine if the user is authorized to make this request.
     */
    public function authorize(): bool
    {
        return true;
    }

    /**
     * Get the validation rules that apply to the request.
     *
     * @return array<string, \Illuminate\Contracts\Validation\ValidationRule|array<mixed>|string>
     */
    public function rules(): array
    {
        return [
            'status' => 'sometimes|in:pending,assigned,in_progress,completed,cancelled',
            'priority' => 'sometimes|in:low,normal,high,urgent',
            'dermatologist_id' => 'nullable|exists:users,id',
            'cancellation_reason' => 'required_if:status,cancelled|string|max:500',
            'rating' => 'nullable|integer|min:1|max:5',
            'review' => 'nullable|string|max:1000',
        ];
    }

    public function messages(): array
    {
        return [
            'cancellation_reason.required_if' => 'Please provide a reason for cancellation.',
            'rating.between' => 'Rating must be between 1 and 5.',
        ];
    }
}
