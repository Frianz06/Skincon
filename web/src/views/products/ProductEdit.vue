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
      <h1 class="text-3xl font-bold text-gray-900">Edit Product</h1>
      <p class="mt-2 text-sm text-gray-600">Update product information and settings</p>
    </div>

    <div v-if="loading" class="flex justify-center items-center py-12">
      <div class="animate-spin rounded-full h-8 w-8 border-b-2 border-blue-600"></div>
    </div>

    <form v-else @submit.prevent="submitForm" class="max-w-4xl">
      <!-- Basic Information -->
      <div class="bg-white border border-gray-200 rounded-xl shadow-sm p-6 mb-6">
        <h2 class="text-lg font-semibold text-gray-900 mb-4">Basic Information</h2>
        <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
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
            <div v-if="mainImagePreview || product.image" class="relative">
              <img :src="mainImagePreview || getImageUrl(product.image)" alt="Main image preview" class="h-32 w-32 object-cover rounded-lg border-2 border-gray-200" />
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
                <span class="mt-2 block text-xs text-gray-600">{{ mainImagePreview || product.image ? 'Replace' : 'Upload' }}</span>
              </div>
              <input @change="handleMainImageChange" type="file" accept="image/*" class="hidden" />
            </label>
          </div>
        </div>
        
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-2">Additional Images (Max 5)</label>
          <div class="flex flex-wrap gap-4">
            <div v-for="(image, index) in displayAdditionalImages" :key="index" class="relative">
              <img :src="image.preview || getImageUrl(image.url)" alt="Additional image" class="h-24 w-24 object-cover rounded-lg border-2 border-gray-200" />
              <button @click="removeAdditionalImage(index)" type="button" class="absolute -top-2 -right-2 bg-red-500 text-white rounded-full p-1 hover:bg-red-600">
                <svg class="h-4 w-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12" />
                </svg>
              </button>
            </div>
            <label v-if="displayAdditionalImages.length < 5" class="flex items-center justify-center h-24 w-24 border-2 border-dashed border-gray-300 rounded-lg cursor-pointer hover:border-blue-500 transition-colors">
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
      <div class="flex justify-between items-center">
        <button @click="confirmDelete" type="button" class="px-6 py-2.5 bg-red-600 hover:bg-red-700 text-white font-medium rounded-lg shadow-sm transition-colors">
          Delete Product
        </button>
        <div class="flex gap-4">
          <router-link to="/products" class="px-6 py-2.5 text-gray-700 bg-white border border-gray-300 rounded-lg hover:bg-gray-50 transition-colors">
            Cancel
          </router-link>
          <button type="submit" :disabled="submitting" class="px-6 py-2.5 bg-blue-600 hover:bg-blue-700 text-white font-medium rounded-lg shadow-sm transition-colors disabled:opacity-50 disabled:cursor-not-allowed">
            {{ submitting ? 'Saving...' : 'Save Changes' }}
          </button>
        </div>
      </div>
    </form>

    <!-- Delete Confirmation Modal -->
    <div v-if="showDeleteModal" class="fixed inset-0 bg-black/50 backdrop-blur-sm flex items-center justify-center z-50">
      <div class="bg-white rounded-xl shadow-lg max-w-md w-full mx-4">
        <div class="p-6">
          <div class="flex items-center mb-4">
            <div class="flex-shrink-0 w-10 h-10 rounded-full bg-red-100 flex items-center justify-center">
              <svg class="h-6 w-6 text-red-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 9v2m0 4h.01m-6.938 4h13.856c1.54 0 2.502-1.667 1.732-3L13.732 4c-.77-1.333-2.694-1.333-3.464 0L3.34 16c-.77 1.333.192 3 1.732 3z" />
              </svg>
            </div>
            <h3 class="ml-3 text-lg font-semibold text-gray-900">Delete Product</h3>
          </div>
          <p class="text-sm text-gray-600 mb-6">
            Are you sure you want to delete "{{ product.name }}"? This action cannot be undone.
          </p>
          <div class="flex justify-end gap-3">
            <button @click="showDeleteModal = false" class="px-4 py-2 text-gray-700 bg-white border border-gray-300 rounded-lg hover:bg-gray-50 transition-colors">
              Cancel
            </button>
            <button @click="deleteProduct" :disabled="deleting" class="px-4 py-2 bg-red-600 hover:bg-red-700 text-white font-medium rounded-lg transition-colors disabled:opacity-50">
              {{ deleting ? 'Deleting...' : 'Delete' }}
            </button>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, onMounted, computed } from 'vue'
import { useRouter, useRoute } from 'vue-router'
import { productsApi } from '@/services/products'
import { useToast } from '@/composables/useToast'
import { extractErrorMessage } from '@/utils/errors'

const router = useRouter()
const route = useRoute()
const toast = useToast()

const loading = ref(true)
const submitting = ref(false)
const deleting = ref(false)
const showDeleteModal = ref(false)

const product = ref({})
const form = ref({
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
const newAdditionalImages = ref([])
const newAdditionalImagePreviews = ref([])
const existingAdditionalImages = ref([])
const removedImageIds = ref([])

const displayAdditionalImages = computed(() => {
  const existing = existingAdditionalImages.value.map(img => ({ url: img, preview: null }))
  const newImages = newAdditionalImagePreviews.value.map(preview => ({ url: null, preview }))
  return [...existing, ...newImages]
})

const getImageUrl = (path) => {
  if (!path) return null
  if (path.startsWith('http')) return path
  return `http://127.0.0.1:8000/storage/${path}`
}

const fetchProduct = async () => {
  loading.value = true
  try {
    const response = await productsApi.getProduct(route.params.id)
    product.value = response.data.data
    
    // Populate form
    form.value = {
      clinic_id: product.value.clinic_id || 1, // Preserve existing clinic_id
      name: product.value.name || '',
      sku: product.value.sku || '',
      brand: product.value.brand || '',
      category: product.value.category || '',
      description: product.value.description || '',
      ingredients: product.value.ingredients || '',
      price: product.value.price || 0,
      discounted_price: product.value.discounted_price || null,
      stock_quantity: product.value.stock_quantity || 0,
      low_stock_threshold: product.value.low_stock_threshold || 10,
      size_volume: product.value.size_volume || '',
      unit_of_measure: product.value.unit_of_measure || '',
      usage_instructions: product.value.usage_instructions || '',
      warnings: product.value.warnings || '',
      side_effects: product.value.side_effects || '',
      prescription_required: Boolean(product.value.prescription_required),
      is_featured: Boolean(product.value.is_featured),
      is_active: Boolean(product.value.is_active)
    }

    benefitsText.value = (product.value.benefits || []).join('\n')
    drawbacksText.value = (product.value.drawbacks || []).join('\n')
    
    // Set existing images
    if (product.value.additional_images && Array.isArray(product.value.additional_images)) {
      existingAdditionalImages.value = product.value.additional_images
    }
  } catch (error) {
    console.error('Failed to fetch product:', error)
    toast.error('Failed to load product details.')
    router.push('/products')
  } finally {
    loading.value = false
  }
}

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
  const remaining = 5 - displayAdditionalImages.value.length
  const filesToAdd = files.slice(0, remaining)
  
  filesToAdd.forEach(file => {
    newAdditionalImages.value.push(file)
    const reader = new FileReader()
    reader.onload = (e) => {
      newAdditionalImagePreviews.value.push(e.target.result)
    }
    reader.readAsDataURL(file)
  })
}

const removeAdditionalImage = (index) => {
  const existingCount = existingAdditionalImages.value.length
  if (index < existingCount) {
    // Removing existing image
    const removed = existingAdditionalImages.value.splice(index, 1)
    removedImageIds.value.push(removed[0])
  } else {
    // Removing new image
    const newIndex = index - existingCount
    newAdditionalImages.value.splice(newIndex, 1)
    newAdditionalImagePreviews.value.splice(newIndex, 1)
  }
}

const submitForm = async () => {
  submitting.value = true
  try {
    const formData = new FormData()
    
    // Laravel requires _method field for PUT with multipart/form-data
    formData.append('_method', 'PUT')
    
    // Explicitly handle discounted_price (must be sent even when empty/zero to clear it)
    const discountedPrice = form.value.discounted_price
    if (discountedPrice === '' || discountedPrice === 0 || discountedPrice === '0' || discountedPrice === '0.00' || discountedPrice === null) {
      formData.append('discounted_price', '')
    } else if (discountedPrice !== undefined) {
      formData.append('discounted_price', discountedPrice)
    }

    // Append form fields with proper type conversion
    Object.keys(form.value).forEach(key => {
      // Skip discounted_price as it's handled above
      if (key === 'discounted_price') return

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
    
    // Append benefits/drawbacks as arrays (one entry per line); send empty sentinel so clearing works
    const benefitItems = benefitsText.value.split('\n').map(l => l.trim()).filter(Boolean)
    if (benefitItems.length) {
      benefitItems.forEach(item => formData.append('benefits[]', item))
    } else {
      formData.append('benefits', '')
    }
    const drawbackItems = drawbacksText.value.split('\n').map(l => l.trim()).filter(Boolean)
    if (drawbackItems.length) {
      drawbackItems.forEach(item => formData.append('drawbacks[]', item))
    } else {
      formData.append('drawbacks', '')
    }

    // Append main image if changed
    if (mainImage.value) {
      formData.append('image', mainImage.value)
    }
    
    // Append new additional images
    newAdditionalImages.value.forEach((image, index) => {
      formData.append(`additional_images[${index}]`, image)
    })
    
    // Append removed image IDs
    removedImageIds.value.forEach((id, index) => {
      formData.append(`removed_images[${index}]`, id)
    })
    
    await productsApi.updateProduct(route.params.id, formData)
    router.push('/products')
  } catch (error) {
    console.error('Failed to update product:', error)
    toast.error(extractErrorMessage(error, 'Failed to update product. Please check your inputs and try again.'))
  } finally {
    submitting.value = false
  }
}

const confirmDelete = () => {
  showDeleteModal.value = true
}

const deleteProduct = async () => {
  deleting.value = true
  try {
    await productsApi.deleteProduct(route.params.id)
    router.push('/products')
  } catch (error) {
    console.error('Failed to delete product:', error)
    toast.error('Failed to delete product. Please try again.')
  } finally {
    deleting.value = false
    showDeleteModal.value = false
  }
}

onMounted(() => {
  fetchProduct()
})
</script>
