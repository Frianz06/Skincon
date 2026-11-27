<?php

namespace App\Http\Requests;

use Illuminate\Foundation\Http\FormRequest;

class StoreConsultationRequest extends FormRequest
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
            'patient_id' => 'nullable|exists:users,id',
            'dermatologist_id' => 'nullable|exists:users,id',
            'scheduled_at' => 'nullable|date|after:today',
            'type' => 'sometimes|in:online_chat,online_video,in_person',
            'priority' => 'sometimes|in:low,normal,high,urgent',
            'chief_complaint' => 'required|string|max:1000',
            'symptoms' => 'nullable|string|max:2000',
            'duration_of_symptoms' => 'nullable|string|max:255',
            'previous_treatments' => 'nullable|string|max:2000',
            'clinic_id' => 'nullable|exists:clinics,id',
            'images' => 'nullable|array|max:5',
            'images.*' => 'image|mimes:jpg,jpeg,png,webp,heic,avif|max:5120',
            'images_metadata' => 'nullable|array',
            'images_metadata.*.body_part' => 'nullable|string|max:100',
            'images_metadata.*.angle' => 'nullable|string|max:100',
            'images_metadata.*.notes' => 'nullable|string|max:500',
        ];
    }

    public function messages(): array
    {
        return [
            'chief_complaint.required' => 'Please describe your main concern or complaint.',
            'images.max' => 'You can upload a maximum of 5 images.',
            'images.*.image' => 'All files must be images.',
            'images.*.mimes' => 'Images must be in JPG, PNG, WebP, HEIC, or AVIF format.',
            'images.*.max' => 'Each image must not exceed 5MB.',
        ];
    }
}
