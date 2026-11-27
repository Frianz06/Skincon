<?php

namespace App\Http\Requests;

use Illuminate\Foundation\Http\FormRequest;

class StoreServiceRequest extends FormRequest
{
    /**
     * Determine if the user is authorized to make this request.
     */
    public function authorize(): bool
    {
        // Authorization temporarily disabled for development
        // TODO: Re-enable before production - Only clinic admins should create services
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
            'clinic_id' => ['required', 'exists:clinics,id'],
            'name' => ['required', 'string', 'max:255'],
            'slug' => ['nullable', 'string', 'max:255', 'unique:services,slug'],
            'description' => ['nullable', 'string'],
            'category' => ['nullable', 'string', 'max:100'],
            'specialty' => ['nullable', 'string', \Illuminate\Validation\Rule::in(\App\Support\DermatologySpecialties::all())],
            'price' => ['required', 'numeric', 'min:0', 'max:999999.99'],
            'discounted_price' => ['nullable', 'numeric', 'min:0', 'max:999999.99', 'lt:price'],
            'duration_minutes' => ['required', 'integer', 'min:15', 'max:1440'], // 15 min to 24 hours
            'preparation_instructions' => ['nullable', 'string'],
            'aftercare_instructions' => ['nullable', 'string'],
            'contraindications' => ['nullable', 'string'],
            'is_active' => ['nullable', 'boolean'],
            'is_featured' => ['nullable', 'boolean'],
            'requires_consultation' => ['nullable', 'boolean'],
            'max_daily_slots' => ['nullable', 'integer', 'min:1', 'max:100'],
            'image' => ['nullable', 'file', 'mimes:jpg,jpeg,png,heic,webp,avif', 'max:5120'], // 5MB
            'sort_order' => ['nullable', 'integer', 'min:0'],
        ];
    }

    /**
     * Get custom messages for validator errors.
     */
    public function messages(): array
    {
        return [
            'clinic_id.required' => 'Clinic selection is required',
            'clinic_id.exists' => 'Selected clinic does not exist',
            'name.required' => 'Service name is required',
            'price.required' => 'Service price is required',
            'price.min' => 'Price cannot be negative',
            'discounted_price.lt' => 'Discounted price must be less than regular price',
            'duration_minutes.required' => 'Service duration is required',
            'duration_minutes.min' => 'Service duration must be at least 15 minutes',
            'duration_minutes.max' => 'Service duration cannot exceed 24 hours',
            'max_daily_slots.min' => 'At least 1 daily slot is required',
            'image.max' => 'Image size cannot exceed 5MB',
        ];
    }

    /**
     * Configure the validator instance.
     */
    public function withValidator($validator)
    {
        $validator->after(function ($validator) {
            // Enforce featured item limit based on subscription plan
            if ($this->is_featured) {
                $clinic = \App\Models\Clinic::find($this->clinic_id);
                $tenant = $clinic?->tenant;
                if ($tenant && !$tenant->canFeatureMore('service')) {
                    $limit = $tenant->getFeaturedLimit();
                    $validator->errors()->add(
                        'is_featured',
                        $limit === 0
                            ? 'Featured services require a Premium or Enterprise subscription.'
                            : "You have reached the featured service limit ({$limit}) for your subscription plan."
                    );
                }
            }
        });
    }
}
