<?php

namespace App\Http\Requests;

use Illuminate\Foundation\Http\FormRequest;

class SubmitCredentialsRequest extends FormRequest
{
    /**
     * Determine if the user is authorized to make this request.
     */
    public function authorize(): bool
    {
        // Only dermatologists and branch managers can submit credentials
        return in_array($this->user()->user_type, ['dermatologist', 'branch_manager', 'clinic_manager', 'clinic_admin']);
    }

    /**
     * Get the validation rules that apply to the request.
     *
     * @return array<string, \Illuminate\Contracts\Validation\ValidationRule|array<mixed>|string>
     */
    public function rules(): array
    {
        return [
            'medical_license' => 'required|file|mimes:pdf,jpg,jpeg,png|max:5120', // 5MB
            'government_id' => 'required|file|mimes:pdf,jpg,jpeg,png|max:5120',
            'selfie_photo' => 'required|file|mimes:jpg,jpeg,png|max:5120',
            'clinic_documents' => 'nullable|file|mimes:pdf,jpg,jpeg,png|max:5120',
            'prc_license_number' => 'required|string|max:100',
            'medical_license_number' => 'required|string|max:100',
            'government_id_number' => 'required|string|max:100',
            'specialization' => 'required|string|max:255',
            'years_of_experience' => 'required|integer|min:0|max:50',
            'additional_notes' => 'nullable|string|max:1000',
        ];
    }

    /**
     * Get custom error messages for validation rules.
     */
    public function messages(): array
    {
        return [
            'medical_license.required' => 'Medical license document is required.',
            'medical_license.mimes' => 'Medical license must be a PDF or image file (JPG, PNG).',
            'medical_license.max' => 'Medical license file size must not exceed 5MB.',
            'government_id.required' => 'Government-issued ID is required.',
            'government_id.mimes' => 'Government ID must be a PDF or image file (JPG, PNG).',
            'selfie_photo.required' => 'Selfie photo is required for identity verification.',
            'selfie_photo.mimes' => 'Selfie photo must be an image file (JPG, PNG).',
            'selfie_photo.max' => 'Selfie photo file size must not exceed 5MB.',
            'prc_license_number.required' => 'PRC license number is required.',
            'specialization.required' => 'Specialization is required.',
            'years_of_experience.required' => 'Years of experience is required.',
            'years_of_experience.integer' => 'Years of experience must be a number.',
            'years_of_experience.min' => 'Years of experience must be at least 0.',
            'years_of_experience.max' => 'Years of experience cannot exceed 50.',
        ];
    }
}
