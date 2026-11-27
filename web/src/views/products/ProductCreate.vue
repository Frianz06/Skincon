<template>
  <div>
    <div class="mb-8">
      <div class="flex items-center gap-4 mb-4">
        <router-link to="/products" class="inline-flex items-center text-gray-600 hover:text-gray-900">
          <svg class="h-5 w-5 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 19l-7-7 7-7" />
          </svg>
          Back to Products
        </router-link>
      </div>
      <h1 class="text-3xl font-bold text-gray-900">Create Product</h1>
      <p class="mt-2 text-sm text-gray-600">Add a new product to your clinic's inventory</p>
    </div>

    <form @submit.prevent="submitForm" class="max-w-4xl">
      <!-- Basic Information -->
      <div class="bg-white border border-gray-200 rounded-xl shadow-sm p-6 mb-6">
        <h2 class="text-lg font-semibold text-gray-900 mb-4">Basic Information</h2>
        <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
          <div class="md:col-span-2">
            <label for="clinic_id" class="block text-sm font-medium text-gray-700 mb-2">Clinic *</label>
            <select v-model="form.clinic_id" id="clinic_id" required class="block w-full px-4 py-2.5 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent">
              <option value="">Select a clinic</option>
              <option v-for="clinic in clinics" :key="clinic.id" :value="clinic.id">
                {{ clinic.name }} - {{ clinic.city }}, {{ clinic.province }}
              </option>
            </select>
          </div>

          <div class="md:col-span-2">
            <label for="name" class="block text-sm font-medium text-gray-700 mb-2">Product Name *</label>
            <input v-model="form.name" type="text" id="name" required class="block w-full px-4 py-2.5 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent" placeholder="e.g., Tretinoin Cream 0.05%" />
          </div>
          
          <div>
            <label for="sku" class="block text-sm font-medium text-gray-700 mb-2">SKU *</label>
            <input v-model="form.sku" type="text" id="sku" required class="block w-full px-4 py-2.5 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent" placeholder="e.g., TRT-005-20G" />
          </div>
          
          <div>
            <label for="brand" class="block text-sm font-medium text-gray-700 mb-2">Brand</label>
            <input v-model="form.brand" type="text" id="brand" class="block w-full px-4 py-2.5 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent" placeholder="e.g., Retin-A" />
          </div>
          
          <div>
            <label for="category" class="block text-sm font-medium text-gray-700 mb-2">Category *</label>
            <input v-model="form.category" type="text" id="category" required list="category-suggestions" class="block w-full px-4 py-2.5 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent" placeholder="e.g., Topical Medications" />
            <datalist id="category-suggestions">
              <option value="Topical Medications" />
              <option value="Cleansers" />
              <option value="Moisturizers" />
              <option value="Sunscreen" />
              <option value="Supplements" />
            </datalist>
          </div>
          
          <div>
            <label for="size_volume" class="block text-sm font-medium text-gray-700 mb-2">Size/Volume</label>
            <input v-model="form.size_volume" type="text" id="size_volume" class="block w-full px-4 py-2.5 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent" placeholder="e.g., 20g, 50ml" />
          </div>

          <div>
            <label for="unit_of_measure" class="block text-sm font-medium text-gray-700 mb-2">Unit of Measure</label>
            <select v-model="form.unit_of_measure" id="unit_of_measure" class="block w-full px-4 py-2.5 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent">
              <option value="">Select unit...</option>
              <option value="piece">Piece</option>
              <option value="bottle">Bottle</option>
              <option value="tube">Tube</option>
              <option value="box">Box</option>
              <option value="sachet">Sachet</option>
              <option value="jar">Jar</option>
              <option value="pack">Pack</option>
              <option value="set">Set</option>
              <option value="ml">Milliliter (ml)</option>
              <option value="g">Gram (g)</option>
            </select>
          </div>
          
          <div class="md:col-span-2">
            <label for="description" class="block text-sm font-medium text-gray-700 mb-2">Description</label>
            <textarea v-model="form.description" id="description" rows="4" class="block w-full px-4 py-2.5 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent" placeholder="Brief description of the product..."></textarea>
          </div>
        </div>
      </div>

      <!-- Pricing & Inventory -->
      <div class="bg-white border border-gray-200 rounded-xl shadow-sm p-6 mb-6">
        <h2 class="text-lg font-semibold text-gray-900 mb-4">Pricing & Inventory</h2>
        <div class="grid grid-cols-1 md:grid-cols-3 gap-6">
          <div>
            <label for="price" class="block text-sm font-medium text-gray-700 mb-2">Price (₱) *</label>
            <input v-model.number="form.price" type="number" step="0.01" id="price" required class="block w-full px-4 py-2.5 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent" placeholder="0.00" />
          </div>
          
          <div>
            <label for="discounted_price" class="block text-sm font-medium text-gray-700 mb-2">Discounted Price (₱)</label>
            <input v-model.number="form.discounted_price" type="number" step="0.01" id="discounted_price" class="block w-full px-4 py-2.5 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent" placeholder="0.00" />
          </div>
          
          <div>
            <label for="stock_quantity" class="block text-sm font-medium text-gray-700 mb-2">Stock Quantity *</label>
            <input v-model.number="form.stock_quantity" type="number" id="stock_quantity" required class="block w-full px-4 py-2.5 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent" placeholder="0" />
          </div>
          
          <div>
            <label for="low_stock_threshold" class="block text-sm font-medium text-gray-700 mb-2">Low Stock Threshold *</label>
            <input v-model.number="form.low_stock_threshold" type="number" id="low_stock_threshold" required class="block w-full px-4 py-2.5 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent" placeholder="10" />
          </div>
        </div>
      </div>

      <!-- Detailed Information -->
      <div class="bg-white border border-gray-200 rounded-xl shadow-sm p-6 mb-6">
        <h2 class="text-lg font-semibold text-gray-900 mb-4">Detailed Information</h2>
        <div class="space-y-6">
          <div>
            <label for="ingredients" class="block text-sm font-medium text-gray-700 mb-2">Ingredients</label>
            <textarea v-model="form.ingredients" id="ingredients" rows="3" class="block w-full px-4 py-2.5 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent" placeholder="List active and inactive ingredients..."></textarea>
          </div>
          
          <div>
            <label for="usage_instructions" class="block text-sm font-medium text-gray-700 mb-2">Usage Instructions</label>
            <textarea v-model="form.usage_instructions" id="usage_instructions" rows="3" class="block w-full px-4 py-2.5 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent" placeholder="How to use this product..."></textarea>
          </div>
          
          <div>
            <label for="warnings" class="block text-sm font-medium text-gray-700 mb-2">Warnings & Precautions</label>
            <textarea v-model="form.warnings" id="warnings" rows="3" class="block w-full px-4 py-2.5 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent" placeholder="Safety warnings and precautions..."></textarea>
          </div>

          <div>
            <label for="side_effects" class="block text-sm font-medium text-gray-700 mb-2">Possible Side Effects</label>
            <textarea v-model="form.side_effects" id="side_effects" rows="3" class="block w-full px-4 py-2.5 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent" placeholder="e.g., Mild redness, dryness, or peeling during the first weeks of use..."></textarea>
          </div>

          <div>
            <label for="benefits" class="block text-sm font-medium text-gray-700 mb-2">Benefits / Pros <span class="text-gray-400 font-normal">(one per line)</span></label>
            <textarea v-model="benefitsText" id="benefits" rows="3" class="block w-full px-4 py-2.5 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent" placeholder="Reduces acne breakouts&#10;Evens out skin tone"></textarea>
          </div>

          <div>
            <label for="drawbacks" class="block text-sm font-medium text-gray-700 mb-2">Drawbacks / Cons <span class="text-gray-400 font-normal">(one per line)</span></label>
            <textarea v-model="drawbacksText" id="drawbacks" rows="3" class="block w-full px-4 py-2.5 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent" placeholder="Not suitable for very sensitive skin&#10;Requires consistent daily use"></textarea>
          </div>
        </div>
      </div>

      <!-- Product Images -->
      <div class="bg-white border border-gray-200 rounded-xl shadow-sm p-6 mb-6">
        <h2 class="text-lg font-semibold text-gray-900 mb-4">Product Images</h2>
        
        <div class="mb-6">
          <label class="block text-sm font-medium text-gray-700 mb-2">Main Image</label>
          <div class="flex items-center gap-4">
            <div v-if="mainImagePreview" class="relative">
              <img :src="mainImagePreview" alt="Main image preview" class="h-32 w-32 object-cover rounded-lg border-2 border-gray-200" />
              <button @click="removeMainImage" type="button" class="absolute -top-2 -right-2 bg-red-500 text-white rounded-full p-1 hover:bg-red-600">
                <svg class="h-4 w-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12" />
                </svg>
              </button>
            </div>
            <label class="flex items-center justify-center h-32 w-32 border-2 border-dashed border-gray-300 rounded-lg cursor-pointer hover:border-blue-500 transition-colors">
              <div class="text-center">
                <svg class="mx-auto h-8 w-8 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 4v16m8-8H4" />
                </svg>
                <span class="mt-2 block text-xs text-gray-600">Upload</span>
              </div>
              <input @change="handleMainImageChange" type="file" accept="image/*" class="hidden" />
            </label>
          </div>
        </div>
        
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-2">Additional Images (Max 5)</label>
          <div class="flex flex-wrap gap-4">
            <div v-for="(preview, index) in additionalImagePreviews" :key="index" class="relative">
              <img :src="preview" alt="Additional image preview" class="h-24 w-24 object-cover rounded-lg border-2 border-gray-200" />
              <button @click="removeAdditionalImage(index)" type="button" class="absolute -top-2 -right-2 bg-red-500 text-white rounded-full p-1 hover:bg-red-600">
                <svg class="h-4 w-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12" />
                </svg>
              </button>
            </div>
            <label v-if="additionalImagePreviews.length < 5" class="flex items-center justify-center h-24 w-24 border-2 border-dashed border-gray-300 rounded-lg cursor-pointer hover:border-blue-500 transition-colors">
              <svg class="h-8 w-8 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 4v16m8-8H4" />
              </svg>
              <input @change="handleAdditionalImagesChange" type="file" accept="image/*" multiple class="hidden" />
            </label>
          </div>
        </div>
      </div>

      <!-- Product Flags -->
      <div class="bg-white border border-gray-200 rounded-xl shadow-sm p-6 mb-6">
        <h2 class="text-lg font-semibold text-gray-900 mb-4">Product Settings</h2>
        <div class="space-y-4">
          <label v-if="false" class="flex items-center">
            <input v-model="form.prescription_required" type="checkbox" class="w-4 h-4 text-blue-600 border-gray-300 rounded focus:ring-blue-500" />
            <span class="ml-3 text-sm text-gray-700">Prescription Required</span>
          </label>
          
          <label class="flex items-center">
            <input v-model="form.is_featured" type="checkbox" class="w-4 h-4 text-blue-600 border-gray-300 rounded focus:ring-blue-500" />
            <span class="ml-3 text-sm text-gray-700">Featured Product</span>
          </label>
          
          <label class="flex items-center">
            <input v-model="form.is_active" type="checkbox" class="w-4 h-4 text-blue-600 border-gray-300 rounded focus:ring-blue-500" />
            <span class="ml-3 text-sm text-gray-700">Active (visible to customers)</span>
          </label>
        </div>
      </div>

      <!-- Form Actions -->
      <div class="flex justify-end gap-4">
        <router-link to="/products" class="px-6 py-2.5 text-gray-700 bg-white border border-gray-300 rounded-lg hover:bg-gray-50 transition-colors">
          Cancel
        </router-link>
        <button type="submit" :disabled="submitting" class="px-6 py-2.5 bg-blue-600 hover:bg-blue-700 text-white font-medium rounded-lg shadow-sm transition-colors disabled:opacity-50 disabled:cursor-not-allowed">
          {{ submitting ? 'Creating...' : 'Create Product' }}
        </button>
      </div>
    </form>
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import { useRouter } from 'vue-router'
import { productsApi } from '@/services/products'
import clinicsApi from '@/services/clinics'
import { useToast } from '@/composables/useToast'
import { extractErrorMessage } from '@/utils/errors'

const router = useRouter()
const toast = useToast()
const submitting = ref(false)
const clinics = ref([])

const form = ref({
  clinic_id: '', // Will be selected from dropdown
  name: '',
  sku: '',
  brand: '',
  category: '',
  description: '',
  ingredients: '',
  price: 0,
  discounted_price: null,
  stock_quantity: 0,
  low_stock_threshold: 10,
  size_volume: '',
  unit_of_measure: '',
  usage_instructions: '',
  warnings: '',
  side_effects: '',
  prescription_required: false,
  is_featured: false,
  is_active: true
})

const benefitsText = ref('')
const drawbacksText = ref('')

const mainImage = ref(null)
const mainImagePreview = ref(null)
const additionalImages = ref([])
const additionalImagePreviews = ref([])

// Fetch active clinics on mount
onMounted(async () => {
  try {
    const response = await clinicsApi.getActiveClinics()
    clinics.value = response.data.data
  } catch (error) {
    console.error('Error fetching clinics:', error)
  }
})

const handleMainImageChange = (event) => {
  const file = event.target.files[0]
  if (file) {
    mainImage.value = file
    const reader = new FileReader()
    reader.onload = (e) => {
      mainImagePreview.value = e.target.result
    }
    reader.readAsDataURL(file)
  }
}

const removeMainImage = () => {
  mainImage.value = null
  mainImagePreview.value = null
}

const handleAdditionalImagesChange = (event) => {
  const files = Array.from(event.target.files)
  const remaining = 5 - additionalImages.value.length
  const filesToAdd = files.slice(0, remaining)
  
  filesToAdd.forEach(file => {
    additionalImages.value.push(file)
    const reader = new FileReader()
    reader.onload = (e) => {
      additionalImagePreviews.value.push(e.target.result)
    }
    reader.readAsDataURL(file)
  })
}

const removeAdditionalImage = (index) => {
  additionalImages.value.splice(index, 1)
  additionalImagePreviews.value.splice(index, 1)
}

const submitForm = async () => {
  submitting.value = true
  try {
    const formData = new FormData()
    
    // Append form fields with proper type conversion
    Object.keys(form.value).forEach(key => {
      const value = form.value[key]
      
      // Skip null or undefined values
      if (value === null || value === undefined) {
        return
      }
      
      // Convert booleans to 0/1 for Laravel
      if (typeof value === 'boolean') {
        formData.append(key, value ? '1' : '0')
      }
      // Skip empty strings for optional fields
      else if (value !== '') {
        formData.append(key, value)
      }
    })
    
    // Append benefits/drawbacks as arrays (one entry per line)
    benefitsText.value.split('\n').map(l => l.trim()).filter(Boolean).forEach(item => {
      formData.append('benefits[]', item)
    })
    drawbacksText.value.split('\n').map(l => l.trim()).filter(Boolean).forEach(item => {
      formData.append('drawbacks[]', item)
    })

    // Append main image
    if (mainImage.value) {
      formData.append('image', mainImage.value)
    }
    
    // Append additional images
    additionalImages.value.forEach((image, index) => {
      formData.append(`additional_images[${index}]`, image)
    })
    
    await productsApi.createProduct(formData)
    router.push('/products')
  } catch (error) {
    console.error('Failed to create product:', error.response?.data || error)
    toast.error(extractErrorMessage(error, 'Failed to create product. Please check your inputs and try again.'))
  } finally {
    submitting.value = false
  }
}
</script>
