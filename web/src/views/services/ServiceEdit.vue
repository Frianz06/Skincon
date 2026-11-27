<template>
  <div>
    <div class="mb-8">
      <div class="flex items-center gap-4 mb-4">
        <router-link to="/services" class="inline-flex items-center text-gray-600 hover:text-gray-900">
          <svg class="h-5 w-5 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 19l-7-7 7-7" />
          </svg>
          Back to Services
        </router-link>
      </div>
      <h1 class="text-3xl font-bold text-gray-900">Edit Service</h1>
      <p class="mt-2 text-sm text-gray-600">Update service information and settings</p>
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
            <label for="name" class="block text-sm font-medium text-gray-700 mb-2">Service Name *</label>
            <input v-model="form.name" type="text" id="name" required class="block w-full px-4 py-2.5 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent" placeholder="e.g., Acne Treatment Consultation" />
          </div>
          
          <div>
            <label for="category" class="block text-sm font-medium text-gray-700 mb-2">Category *</label>
            <input v-model="form.category" type="text" id="category" required list="category-suggestions" class="block w-full px-4 py-2.5 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent" placeholder="e.g., Consultation" />
            <datalist id="category-suggestions">
              <option value="Consultation" />
              <option value="Treatment" />
              <option value="Procedure" />
              <option value="Therapy" />
              <option value="Diagnostic" />
            </datalist>
          </div>

          <div>
            <label for="specialty" class="block text-sm font-medium text-gray-700 mb-2">Specialty</label>
            <select v-model="form.specialty" id="specialty" class="block w-full px-4 py-2.5 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent">
              <option value="">Select specialty...</option>
              <option v-for="spec in specialtyOptions" :key="spec" :value="spec">{{ spec }}</option>
            </select>
          </div>

          <div>
            <label for="duration_minutes" class="block text-sm font-medium text-gray-700 mb-2">Duration (minutes) *</label>
            <input v-model.number="form.duration_minutes" type="number" id="duration_minutes" required class="block w-full px-4 py-2.5 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent" placeholder="30" />
          </div>
          
          <div class="md:col-span-2">
            <label for="description" class="block text-sm font-medium text-gray-700 mb-2">Description *</label>
            <textarea v-model="form.description" id="description" rows="4" required class="block w-full px-4 py-2.5 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent" placeholder="Brief description of the service..."></textarea>
          </div>
        </div>
      </div>

      <!-- Pricing & Scheduling -->
      <div class="bg-white border border-gray-200 rounded-xl shadow-sm p-6 mb-6">
        <h2 class="text-lg font-semibold text-gray-900 mb-4">Pricing & Scheduling</h2>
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
            <label for="max_daily_slots" class="block text-sm font-medium text-gray-700 mb-2">Max Daily Slots *</label>
            <input v-model.number="form.max_daily_slots" type="number" id="max_daily_slots" required class="block w-full px-4 py-2.5 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent" placeholder="10" />
            <p class="mt-1 text-xs text-gray-500">Maximum appointments per day</p>
          </div>
        </div>
      </div>

      <!-- Service Instructions -->
      <div class="bg-white border border-gray-200 rounded-xl shadow-sm p-6 mb-6">
        <h2 class="text-lg font-semibold text-gray-900 mb-4">Service Instructions</h2>
        <div class="space-y-6">
          <div>
            <label for="preparation_instructions" class="block text-sm font-medium text-gray-700 mb-2">Preparation Instructions</label>
            <textarea v-model="form.preparation_instructions" id="preparation_instructions" rows="3" class="block w-full px-4 py-2.5 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent" placeholder="What patients should do before the service..."></textarea>
          </div>
          
          <div>
            <label for="aftercare_instructions" class="block text-sm font-medium text-gray-700 mb-2">Aftercare Instructions</label>
            <textarea v-model="form.aftercare_instructions" id="aftercare_instructions" rows="3" class="block w-full px-4 py-2.5 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent" placeholder="Post-service care instructions..."></textarea>
          </div>
          
          <div>
            <label for="contraindications" class="block text-sm font-medium text-gray-700 mb-2">Contraindications</label>
            <textarea v-model="form.contraindications" id="contraindications" rows="3" class="block w-full px-4 py-2.5 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent" placeholder="When this service should not be performed..."></textarea>
          </div>
        </div>
      </div>

      <!-- Service Image -->
      <div class="bg-white border border-gray-200 rounded-xl shadow-sm p-6 mb-6">
        <h2 class="text-lg font-semibold text-gray-900 mb-4">Service Image</h2>
        <div class="flex items-center gap-4">
          <div v-if="imagePreview || service.image_path" class="relative">
            <img :src="imagePreview || getImageUrl(service.image_path)" alt="Service image preview" class="h-32 w-32 object-cover rounded-lg border-2 border-gray-200" />
            <button @click="removeImage" type="button" class="absolute -top-2 -right-2 bg-red-500 text-white rounded-full p-1 hover:bg-red-600">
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
              <span class="mt-2 block text-xs text-gray-600">{{ imagePreview || service.image_path ? 'Replace' : 'Upload' }}</span>
            </div>
            <input @change="handleImageChange" type="file" accept="image/*" class="hidden" />
          </label>
        </div>
      </div>

      <!-- Service Settings -->
      <div class="bg-white border border-gray-200 rounded-xl shadow-sm p-6 mb-6">
        <h2 class="text-lg font-semibold text-gray-900 mb-4">Service Settings</h2>
        <div class="space-y-4">
          <label v-if="false" class="flex items-center">
            <input v-model="form.requires_consultation" type="checkbox" class="w-4 h-4 text-blue-600 border-gray-300 rounded focus:ring-blue-500" />
            <span class="ml-3 text-sm text-gray-700">Requires Prior Consultation</span>
          </label>
          
          <label class="flex items-center">
            <input v-model="form.is_featured" type="checkbox" class="w-4 h-4 text-blue-600 border-gray-300 rounded focus:ring-blue-500" />
            <span class="ml-3 text-sm text-gray-700">Featured Service</span>
          </label>
          
          <label class="flex items-center">
            <input v-model="form.is_active" type="checkbox" class="w-4 h-4 text-blue-600 border-gray-300 rounded focus:ring-blue-500" />
            <span class="ml-3 text-sm text-gray-700">Active (available for booking)</span>
          </label>
        </div>
      </div>

      <!-- Form Actions -->
      <div class="flex justify-between items-center">
        <button @click="confirmDelete" type="button" class="px-6 py-2.5 bg-red-600 hover:bg-red-700 text-white font-medium rounded-lg shadow-sm transition-colors">
          Delete Service
        </button>
        <div class="flex gap-4">
          <router-link to="/services" class="px-6 py-2.5 text-gray-700 bg-white border border-gray-300 rounded-lg hover:bg-gray-50 transition-colors">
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
            <h3 class="ml-3 text-lg font-semibold text-gray-900">Delete Service</h3>
          </div>
          <p class="text-sm text-gray-600 mb-6">
            Are you sure you want to delete "{{ service.name }}"? This action cannot be undone.
          </p>
          <div class="flex justify-end gap-3">
            <button @click="showDeleteModal = false" class="px-4 py-2 text-gray-700 bg-white border border-gray-300 rounded-lg hover:bg-gray-50 transition-colors">
              Cancel
            </button>
            <button @click="deleteService" :disabled="deleting" class="px-4 py-2 bg-red-600 hover:bg-red-700 text-white font-medium rounded-lg transition-colors disabled:opacity-50">
              {{ deleting ? 'Deleting...' : 'Delete' }}
            </button>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import { useRouter, useRoute } from 'vue-router'
import { servicesApi } from '@/services/services'
import { useToast } from '@/composables/useToast'
import { DERMATOLOGY_SPECIALTIES } from '@/constants/specialties'
import { extractErrorMessage } from '@/utils/errors'

const specialtyOptions = DERMATOLOGY_SPECIALTIES

const router = useRouter()
const route = useRoute()
const toast = useToast()

const loading = ref(true)
const submitting = ref(false)
const deleting = ref(false)
const showDeleteModal = ref(false)

const service = ref({})
const form = ref({
  name: '',
  category: '',
  specialty: '',
  description: '',
  price: 0,
  discounted_price: null,
  duration_minutes: 30,
  max_daily_slots: 10,
  preparation_instructions: '',
  aftercare_instructions: '',
  contraindications: '',
  requires_consultation: false,
  is_featured: false,
  is_active: true
})

const serviceImage = ref(null)
const imagePreview = ref(null)

const getImageUrl = (path) => {
  if (!path) return null
  if (path.startsWith('http')) return path
  return `http://127.0.0.1:8000/storage/${path}`
}

const fetchService = async () => {
  loading.value = true
  try {
    const response = await servicesApi.getService(route.params.id)
    service.value = response.data.data
    
    // Populate form
    form.value = {
      clinic_id: service.value.clinic_id || 1, // Preserve existing clinic_id
      name: service.value.name || '',
      category: service.value.category || '',
      specialty: service.value.specialty || '',
      description: service.value.description || '',
      price: service.value.price || 0,
      discounted_price: service.value.discounted_price || null,
      duration_minutes: service.value.duration_minutes || 30,
      max_daily_slots: service.value.max_daily_slots || 10,
      preparation_instructions: service.value.preparation_instructions || '',
      aftercare_instructions: service.value.aftercare_instructions || '',
      contraindications: service.value.contraindications || '',
      requires_consultation: Boolean(service.value.requires_consultation),
      is_featured: Boolean(service.value.is_featured),
      is_active: Boolean(service.value.is_active)
    }
  } catch (error) {
    console.error('Failed to fetch service:', error)
    toast.error('Failed to load service details.')
    router.push('/services')
  } finally {
    loading.value = false
  }
}

const handleImageChange = (event) => {
  const file = event.target.files[0]
  if (file) {
    serviceImage.value = file
    const reader = new FileReader()
    reader.onload = (e) => {
      imagePreview.value = e.target.result
    }
    reader.readAsDataURL(file)
  }
}

const removeImage = () => {
  serviceImage.value = null
  imagePreview.value = null
}

const submitForm = async () => {
  submitting.value = true
  try {
    const formData = new FormData()
    
    // Laravel requires _method field for PUT with multipart/form-data
    formData.append('_method', 'PUT')
    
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
    
    // Append image if changed
    if (serviceImage.value) {
      formData.append('image', serviceImage.value)
    }
    
    await servicesApi.updateService(route.params.id, formData)
    router.push('/services')
  } catch (error) {
    console.error('Failed to update service:', error)
    toast.error(extractErrorMessage(error, 'Failed to update service. Please check your inputs and try again.'))
  } finally {
    submitting.value = false
  }
}

const confirmDelete = () => {
  showDeleteModal.value = true
}

const deleteService = async () => {
  deleting.value = true
  try {
    await servicesApi.deleteService(route.params.id)
    router.push('/services')
  } catch (error) {
    console.error('Failed to delete service:', error)
    toast.error('Failed to delete service. Please try again.')
  } finally {
    deleting.value = false
    showDeleteModal.value = false
  }
}

onMounted(() => {
  fetchService()
})
</script>
