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
      <h1 class="text-3xl font-bold text-gray-900">Create Service</h1>
      <p class="mt-2 text-sm text-gray-600">Add a new service to your clinic's offerings</p>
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
            <p v-if="!loadingClinics && clinics.length === 0" class="mt-2 text-sm text-amber-700 bg-amber-50 border border-amber-200 rounded-lg px-3 py-2">
              No approved clinic is available yet. Services can only be attached to a clinic that the platform
              administrator has already approved — once your clinic is approved it will appear here.
            </p>
          </div>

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
          <div v-if="serviceImagePreview" class="relative">
            <img :src="serviceImagePreview" alt="Service image preview" class="h-32 w-32 object-cover rounded-lg border-2 border-gray-200" />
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
              <span class="mt-2 block text-xs text-gray-600">Upload</span>
            </div>
            <input @change="handleImageChange" type="file" accept="image/*" class="hidden" />
          </label>
        </div>
      </div>

      <!-- Service Settings -->
      <div class="bg-white border border-gray-200 rounded-xl shadow-sm p-6 mb-6">
        <h2 class="text-lg font-semibold text-gray-900 mb-4">Service Settings</h2>
        <div class="space-y-4">
          <label class="flex items-center">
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
      <div class="flex justify-end gap-4">
        <router-link to="/services" class="px-6 py-2.5 text-gray-700 bg-white border border-gray-300 rounded-lg hover:bg-gray-50 transition-colors">
          Cancel
        </router-link>
        <button type="submit" :disabled="submitting" class="px-6 py-2.5 bg-blue-600 hover:bg-blue-700 text-white font-medium rounded-lg shadow-sm transition-colors disabled:opacity-50 disabled:cursor-not-allowed">
          {{ submitting ? 'Creating...' : 'Create Service' }}
        </button>
      </div>
    </form>
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import { useRouter } from 'vue-router'
import { servicesApi } from '@/services/services'
import clinicsApi from '@/services/clinics'
import { useToast } from '@/composables/useToast'
import { DERMATOLOGY_SPECIALTIES } from '@/constants/specialties'
import { extractErrorMessage } from '@/utils/errors'

const specialtyOptions = DERMATOLOGY_SPECIALTIES

const router = useRouter()
const toast = useToast()
const submitting = ref(false)
const clinics = ref([])
const loadingClinics = ref(true)

const form = ref({
  clinic_id: '', // Will be selected from dropdown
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
const serviceImagePreview = ref(null)

// Fetch active clinics on mount
onMounted(async () => {
  try {
    const response = await clinicsApi.getActiveClinics()
    clinics.value = response.data.data
  } catch (error) {
    console.error('Error fetching clinics:', error)
  } finally {
    loadingClinics.value = false
  }
})

const handleImageChange = (event) => {
  const file = event.target.files[0]
  if (file) {
    serviceImage.value = file
    const reader = new FileReader()
    reader.onload = (e) => {
      serviceImagePreview.value = e.target.result
    }
    reader.readAsDataURL(file)
  }
}

const removeImage = () => {
  serviceImage.value = null
  serviceImagePreview.value = null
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
    
    // Append image
    if (serviceImage.value) {
      formData.append('image', serviceImage.value)
    }
    
    await servicesApi.createService(formData)
    router.push('/services')
  } catch (error) {
    console.error('Failed to create service:', error)
    toast.error(extractErrorMessage(error, 'Failed to create service. Please check your inputs and try again.'))
  } finally {
    submitting.value = false
  }
}
</script>
