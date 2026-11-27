<?php

namespace App\Http\Requests;

use Illuminate\Foundation\Http\FormRequest;

class UpdateProductRequest extends FormRequest
{
    /**
     * Determine if the user is authorized to make this request.
     */
    public function authorize(): bool
    {
        // Authorization temporarily disabled for development
        // TODO: Re-enable before production - Only clinic admins should update products
        return true;
    }

    /**
     * Get the validation rules that apply to the request.
     *
     * @return array<string, \Illuminate\Contracts\Validation\ValidationRule|array<mixed>|string>
     */
    public function rules(): array
    {
        $product = $this->route('product');
        $productId = $product instanceof \App\Models\Product ? $product->id : $product;

        return [
            'clinic_id' => ['sometimes', 'exists:clinics,id'],
            'name' => ['sometimes', 'string', 'max:255'],
            'sku' => ['sometimes', 'string', 'max:100', 'unique:products,sku,' . $productId],
            'slug' => ['sometimes', 'string', 'max:255', 'unique:products,slug,' . $productId],
            'description' => ['nullable', 'string'],
            'ingredients' => ['nullable', 'string'],
            'category' => ['nullable', 'string', 'max:100'],
            'brand' => ['nullable', 'string', 'max:255'],
            'price' => ['sometimes', 'numeric', 'min:0', 'max:999999.99'],
            'discounted_price' => ['nullable', 'numeric', 'min:0', 'max:999999.99', 'lt:price'],
            'stock_quantity' => ['nullable', 'integer', 'min:0'],
            'low_stock_threshold' => ['nullable', 'integer', 'min:0'],
            'prescription_required' => ['nullable', 'boolean'],
            'is_active' => ['nullable', 'boolean'],
            'is_featured' => ['nullable', 'boolean'],
            'image' => ['nullable', 'file', 'mimes:jpg,jpeg,png,heic,webp,avif', 'max:5120'], // 5MB
            'additional_images' => ['nullable', 'array', 'max:5'],
            'additional_images.*' => ['file', 'mimes:jpg,jpeg,png,heic,webp,avif', 'max:5120'],
            'usage_instructions' => ['nullable', 'string'],
            'warnings' => ['nullable', 'string'],
            'side_effects' => ['nullable', 'string'],
            'benefits' => ['nullable', 'array'],
            'benefits.*' => ['string', 'max:255'],
            'drawbacks' => ['nullable', 'array'],
            'drawbacks.*' => ['string', 'max:255'],
            'size_volume' => ['nullable', 'string', 'max:100'],
            'unit_of_measure' => ['nullable', 'string', 'in:piece,bottle,tube,box,sachet,jar,pack,set,ml,g'],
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
            'image.max' => 'Image size cannot exceed 5MB',
            'additional_images.max' => 'Maximum 5 additional images allowed',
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
                $product = $this->route('product');
                // Only check if changing from non-featured to featured
                if ($product && !$product->is_featured) {
                    $tenant = $product->tenant;
                    if ($tenant && !$tenant->canFeatureMore('product')) {
                        $limit = $tenant->getFeaturedLimit();
                        $validator->errors()->add(
                            'is_featured',
                            $limit === 0
                                ? 'Featured products require a Premium or Enterprise subscription.'
                                : "You have reached the featured product limit ({$limit}) for your subscription plan."
                        );
                    }
                }
            }
        });
    }
}
