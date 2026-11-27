<?php

namespace App\Http\Requests;

use Illuminate\Foundation\Http\FormRequest;
use Illuminate\Validation\Rules\Password;

class RegisterRequest extends FormRequest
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
    /**
     * Accept +63 / 63 / 9xx formats by normalising before validation, so users
     * never have to manually delete the "+63" prefix.
     */
    protected function prepareForValidation(): void
    {
        if ($this->has('phone_number')) {
            $this->merge([
                'phone_number' => \App\Support\PhoneNumber::normalize($this->input('phone_number')),
            ]);
        }
    }

    public function rules(): array
    {
        return [
            'name' => ['required', 'string', 'max:255'],
            'email' => ['required', 'string', 'email', 'max:255', 'unique:users'],
            'password' => ['required', 'confirmed', Password::min(8)
                ->mixedCase()
                ->numbers()
                ->symbols()],
            'user_type' => ['required', 'in:patient,owner,dermatologist,branch_manager'],
            'phone_number' => ['nullable', 'string', 'regex:/^09\d{9}$/'],
            'date_of_birth' => ['nullable', 'date', 'before:today'],
            'gender' => ['nullable', 'in:male,female,other,prefer_not_to_say'],

            // Clinic owner specific
            'clinic_name' => ['required_if:user_type,branch_manager', 'string', 'max:255'],
            'is_also_dermatologist' => ['nullable', 'boolean'],
        ];
    }

    public function messages(): array
    {
        return [
            'phone_number.regex' => 'Phone number must be exactly 11 digits (09XXXXXXXXX)',
            'clinic_name.required_if' => 'Clinic name is required for branch manager registration',
        ];
    }
}
