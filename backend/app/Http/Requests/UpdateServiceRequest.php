<?php

namespace App\Http\Requests;

use Illuminate\Foundation\Http\FormRequest;

class UpdateServiceRequest extends FormRequest
{
    /**
     * Determine if the user is authorized to make this request.
     */
    public function authorize(): bool
    {
        // Authorization temporarily disabled for development
        // TODO: Re-enable before production - Only clinic admins should update services
        return true;
    }

    /**
     * Get the validation rules that apply to the request.
     *
     * @return array<string, \Illuminate\Contracts\Validation\ValidationRule|array<mixed>|string>
     */
    public function rules(): array
    {
        $service = $this->route('service');
        $serviceId = $service instanceof \App\Models\Service ? $service->id : $service;

        return [
            'clinic_id' => ['sometimes', 'exists:clinics,id'],
            'name' => ['sometimes', 'string', 'max:255'],
            'slug' => ['sometimes', 'string', 'max:255', 'unique:services,slug,' . $serviceId],
            'description' => ['nullable', 'string'],
            'category' => ['nullable', 'string', 'max:100'],
            'specialty' => ['nullable', 'string', \Illuminate\Validation\Rule::in(\App\Support\DermatologySpecialties::all())],
            'price' => ['sometimes', 'numeric', 'min:0', 'max:999999.99'],
            'discounted_price' => ['nullable', 'numeric', 'min:0', 'max:999999.99', 'lt:price'],
            'duration_minutes' => ['sometimes', 'integer', 'min:15', 'max:1440'], // 15 min to 24 hours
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
            'clinic_id.exists' => 'Selected clinic does not exist',
            'price.min' => 'Price cannot be negative',
            'discounted_price.lt' => 'Discounted price must be less than regular price',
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
            // Enforce featured item limit when enabling featured
            if ($this->is_featured) {
                $service = $this->route('service');
                if ($service && !$service->is_featured) {
                    $tenant = $service->tenant;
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
            }
        });
    }
}
