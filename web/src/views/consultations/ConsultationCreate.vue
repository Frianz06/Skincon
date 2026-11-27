<template>
  <div>
    <!-- Back Button -->
    <button @click="$router.back()" class="inline-flex items-center text-sm font-medium text-gray-500 hover:text-gray-700 mb-6 transition-colors">
      <svg class="mr-2 h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 19l-7-7 7-7" />
      </svg>
      Back to Consultations
    </button>

    <!-- Header -->
    <div class="mb-8">
      <h1 class="text-2xl font-bold text-gray-900">New Consultation</h1>
      <p class="mt-2 text-sm text-gray-600">Manual consultation entry for walk-ins and phone bookings</p>
    </div>

    <!-- Info Banner -->
    <div class="mb-6 bg-blue-50 border border-blue-200 rounded-lg p-4 flex items-start">
      <svg class="w-5 h-5 text-blue-600 mr-3 flex-shrink-0 mt-0.5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M13 16h-1v-4h-1m1-4h.01M21 12a9 9 0 11-18 0 9 9 0 0118 0z" />
      </svg>
      <div>
        <p class="text-sm text-blue-800 font-medium">Admin Manual Entry</p>
        <p class="text-sm text-blue-700 mt-1">This form is for clinic staff to manually record consultations (walk-ins, phone bookings, or in-person visits). Patients should use the mobile app for self-service consultations.</p>
      </div>
    </div>

    <!-- Form -->
    <form @submit.prevent="handleSubmit" class="space-y-6">
      <!-- Patient Selection Card -->
      <div class="bg-white border border-gray-200 rounded-xl shadow-sm p-8">
        <h2 class="text-lg font-semibold text-gray-900 mb-1">Patient</h2>
        <p class="text-sm text-gray-500 mb-4">Search for an existing patient or leave empty for walk-in.</p>

        <div class="relative">
          <label class="block text-sm font-medium text-gray-700 mb-2">Search Patient</label>
          <div class="relative">
            <input
              v-model="patientSearch"
              type="text"
              class="w-full px-4 py-2.5 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent"
              placeholder="Search by name, email, or phone..."
              @input="searchPatients"
              @focus="showPatientDropdown = true"
            />
            <svg v-if="searchingPatients" class="absolute right-3 top-3 w-5 h-5 text-gray-400 animate-spin" fill="none" viewBox="0 0 24 24">
              <circle class="opacity-25" cx="12" cy="12" r="10" stroke="currentColor" stroke-width="4" />
              <path class="opacity-75" fill="currentColor" d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4zm2 5.291A7.962 7.962 0 014 12H0c0 3.042 1.135 5.824 3 7.938l3-2.647z" />
            </svg>
          </div>

          <!-- Patient dropdown -->
          <div v-if="showPatientDropdown && patientResults.length > 0" class="absolute z-10 mt-1 w-full bg-white border border-gray-200 rounded-lg shadow-lg max-h-60 overflow-y-auto">
            <div
              v-for="patient in patientResults"
              :key="patient.id"
              @click="selectPatient(patient)"
              class="px-4 py-3 hover:bg-blue-50 cursor-pointer border-b border-gray-100 last:border-b-0"
            >
              <p class="text-sm font-medium text-gray-900">{{ patient.name }}</p>
              <p class="text-xs text-gray-500">{{ patient.email }} {{ patient.phone_number ? `· ${patient.phone_number}` : '' }}</p>
            </div>
          </div>
          <div v-if="showPatientDropdown && patientSearch.length >= 2 && !searchingPatients && patientResults.length === 0" class="absolute z-10 mt-1 w-full bg-white border border-gray-200 rounded-lg shadow-lg p-4">
            <p class="text-sm text-gray-500 text-center">No patients found</p>
          </div>
        </div>

        <!-- Selected patient display -->
        <div v-if="selectedPatient" class="mt-3 flex items-center justify-between bg-blue-50 border border-blue-200 rounded-lg px-4 py-3">
          <div>
            <p class="text-sm font-medium text-blue-900">{{ selectedPatient.name }}</p>
            <p class="text-xs text-blue-700">{{ selectedPatient.email }} {{ selectedPatient.phone_number ? `· ${selectedPatient.phone_number}` : '' }}</p>
          </div>
          <button type="button" @click="clearPatient" class="text-blue-400 hover:text-red-500 transition-colors">
            <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12" />
            </svg>
          </button>
        </div>

        <div v-if="!selectedPatient" class="mt-3 bg-amber-50 border border-amber-200 rounded-lg px-4 py-3">
          <p class="text-xs text-amber-700">No patient selected. The consultation will be created as a walk-in record under your account.</p>
        </div>
      </div>

      <!-- Main Form Card -->
      <div class="bg-white border border-gray-200 rounded-xl shadow-sm p-8">
        <!-- Type Selection -->
        <div class="mb-6">
          <label class="block text-sm font-medium text-gray-700 mb-3">Consultation Type</label>
          <div class="grid grid-cols-1 md:grid-cols-3 gap-4">
            <label :class="['relative flex items-center p-4 border-2 rounded-lg cursor-pointer transition-all', formData.type === 'online_chat' ? 'border-blue-600 bg-blue-50' : 'border-gray-200 hover:border-blue-300']">
              <input type="radio" v-model="formData.type" value="online_chat" class="sr-only" />
              <div class="flex-1">
                <div class="flex items-center">
                  <svg class="w-5 h-5 text-blue-600 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M8 12h.01M12 12h.01M16 12h.01M21 12c0 4.418-4.03 8-9 8a9.863 9.863 0 01-4.255-.949L3 20l1.395-3.72C3.512 15.042 3 13.574 3 12c0-4.418 4.03-8 9-8s9 3.582 9 8z" />
                  </svg>
                  <span class="font-medium text-gray-900">Online Chat</span>
                </div>
                <p class="text-xs text-gray-600 mt-1 ml-7">Text-based consultation</p>
              </div>
              <div v-if="formData.type === 'online_chat'" class="ml-2">
                <svg class="w-5 h-5 text-blue-600" fill="currentColor" viewBox="0 0 20 20">
                  <path fill-rule="evenodd" d="M10 18a8 8 0 100-16 8 8 0 000 16zm3.707-9.293a1 1 0 00-1.414-1.414L9 10.586 7.707 9.293a1 1 0 00-1.414 1.414l2 2a1 1 0 001.414 0l4-4z" clip-rule="evenodd" />
                </svg>
              </div>
            </label>

            <label :class="['relative flex items-center p-4 border-2 rounded-lg cursor-pointer transition-all', formData.type === 'online_video' ? 'border-blue-600 bg-blue-50' : 'border-gray-200 hover:border-blue-300']">
              <input type="radio" v-model="formData.type" value="online_video" class="sr-only" />
              <div class="flex-1">
                <div class="flex items-center">
                  <svg class="w-5 h-5 text-blue-600 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 10l4.553-2.276A1 1 0 0121 8.618v6.764a1 1 0 01-1.447.894L15 14M5 18h8a2 2 0 002-2V8a2 2 0 00-2-2H5a2 2 0 00-2 2v8a2 2 0 002 2z" />
                  </svg>
                  <span class="font-medium text-gray-900">Online Video</span>
                </div>
                <p class="text-xs text-gray-600 mt-1 ml-7">Video call consultation</p>
              </div>
              <div v-if="formData.type === 'online_video'" class="ml-2">
                <svg class="w-5 h-5 text-blue-600" fill="currentColor" viewBox="0 0 20 20">
                  <path fill-rule="evenodd" d="M10 18a8 8 0 100-16 8 8 0 000 16zm3.707-9.293a1 1 0 00-1.414-1.414L9 10.586 7.707 9.293a1 1 0 00-1.414 1.414l2 2a1 1 0 001.414 0l4-4z" clip-rule="evenodd" />
                </svg>
              </div>
            </label>

            <label :class="['relative flex items-center p-4 border-2 rounded-lg cursor-pointer transition-all', formData.type === 'in_person' ? 'border-blue-600 bg-blue-50' : 'border-gray-200 hover:border-blue-300']">
              <input type="radio" v-model="formData.type" value="in_person" class="sr-only" />
              <div class="flex-1">
                <div class="flex items-center">
                  <svg class="w-5 h-5 text-blue-600 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 21V5a2 2 0 00-2-2H7a2 2 0 00-2 2v16m14 0h2m-2 0h-5m-9 0H3m2 0h5M9 7h1m-1 4h1m4-4h1m-1 4h1m-5 10v-5a1 1 0 011-1h2a1 1 0 011 1v5m-4 0h4" />
                  </svg>
                  <span class="font-medium text-gray-900">In-Person</span>
                </div>
                <p class="text-xs text-gray-600 mt-1 ml-7">Clinic visit</p>
              </div>
              <div v-if="formData.type === 'in_person'" class="ml-2">
                <svg class="w-5 h-5 text-blue-600" fill="currentColor" viewBox="0 0 20 20">
                  <path fill-rule="evenodd" d="M10 18a8 8 0 100-16 8 8 0 000 16zm3.707-9.293a1 1 0 00-1.414-1.414L9 10.586 7.707 9.293a1 1 0 00-1.414 1.414l2 2a1 1 0 001.414 0l4-4z" clip-rule="evenodd" />
                </svg>
              </div>
            </label>
          </div>
        </div>

        <!-- Priority -->
        <div class="mb-6">
          <label class="block text-sm font-medium text-gray-700 mb-3">Priority Level</label>
          <select v-model="formData.priority" class="w-full px-4 py-2.5 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent">
            <option value="low">Low - Routine inquiry</option>
            <option value="normal">Normal - Standard consultation</option>
            <option value="high">High - Persistent symptoms</option>
            <option value="urgent">Urgent - Severe or worsening condition</option>
          </select>
        </div>

        <!-- Chief Complaint -->
        <div class="mb-6">
          <label class="block text-sm font-medium text-gray-700 mb-2">
            Chief Complaint <span class="text-red-500">*</span>
          </label>
          <textarea v-model="formData.chief_complaint" rows="4" required maxlength="1000" class="w-full px-4 py-3 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent resize-none" placeholder="Describe your main skin concern (e.g., persistent rash, acne breakout, unusual mole)"></textarea>
          <p class="mt-1 text-xs text-gray-500">{{ formData.chief_complaint.length }}/1000 characters</p>
          <p v-if="errors.chief_complaint" class="mt-1 text-xs text-red-600">{{ errors.chief_complaint }}</p>
        </div>

        <!-- Symptoms -->
        <div class="mb-6">
          <label class="block text-sm font-medium text-gray-700 mb-2">Symptoms (Optional)</label>
          <textarea v-model="formData.symptoms" rows="4" maxlength="2000" class="w-full px-4 py-3 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent resize-none" placeholder="Describe any additional symptoms (e.g., itching, pain, burning sensation)"></textarea>
          <p class="mt-1 text-xs text-gray-500">{{ formData.symptoms.length }}/2000 characters</p>
        </div>

        <!-- Duration -->
        <div class="mb-6">
          <label class="block text-sm font-medium text-gray-700 mb-2">Duration of Symptoms (Optional)</label>
          <input v-model="formData.duration_of_symptoms" type="text" class="w-full px-4 py-2.5 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent" placeholder="e.g., 2 weeks, 3 months, since childhood" />
        </div>

        <!-- Previous Treatments -->
        <div class="mb-6">
          <label class="block text-sm font-medium text-gray-700 mb-2">Previous Treatments (Optional)</label>
          <textarea v-model="formData.previous_treatments" rows="3" maxlength="2000" class="w-full px-4 py-3 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent resize-none" placeholder="List any treatments you've tried and their effectiveness"></textarea>
          <p class="mt-1 text-xs text-gray-500">{{ formData.previous_treatments.length }}/2000 characters</p>
        </div>
      </div>

      <!-- Images Upload Card -->
      <div class="bg-white border border-gray-200 rounded-xl shadow-sm p-8">
        <h2 class="text-lg font-semibold text-gray-900 mb-4">Upload Images</h2>
        <p class="text-sm text-gray-600 mb-6">Upload clear photos of the affected area. Maximum 5 images, 5MB each. Accepted formats: JPG, PNG, WEBP, HEIC, AVIF</p>

        <!-- File Input -->
        <div class="mb-6">
          <label class="flex flex-col items-center justify-center w-full h-40 border-2 border-gray-300 border-dashed rounded-lg cursor-pointer hover:border-blue-500 hover:bg-blue-50 transition-colors">
            <div class="flex flex-col items-center justify-center pt-5 pb-6">
              <svg class="w-10 h-10 mb-3 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M7 16a4 4 0 01-.88-7.903A5 5 0 1115.9 6L16 6a5 5 0 011 9.9M15 13l-3-3m0 0l-3 3m3-3v12" />
              </svg>
              <p class="mb-2 text-sm text-gray-500"><span class="font-semibold">Click to upload</span> or drag and drop</p>
              <p class="text-xs text-gray-500">JPG, PNG, WEBP, HEIC, AVIF (MAX. 5MB each)</p>
            </div>
            <input type="file" multiple accept="image/jpeg,image/jpg,image/png,image/webp,image/heic,image/avif" @change="handleFileChange" class="hidden" :disabled="formData.images.length >= 5" />
          </label>
          <p v-if="errors.images" class="mt-2 text-xs text-red-600">{{ errors.images }}</p>
        </div>

        <!-- Image Previews -->
        <div v-if="formData.images.length > 0" class="space-y-4">
          <div v-for="(image, index) in formData.images" :key="index" class="border border-gray-200 rounded-lg p-4">
            <div class="flex items-start gap-4">
              <img :src="image.preview" alt="Preview" class="w-24 h-24 object-cover rounded-lg flex-shrink-0" />
              <div class="flex-1 space-y-3">
                <div>
                  <label class="block text-xs font-medium text-gray-700 mb-1">Body Part</label>
                  <input v-model="image.metadata.body_part" type="text" class="w-full px-3 py-1.5 text-sm border border-gray-300 rounded focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent" placeholder="e.g., Face, Left arm, Back" />
                </div>
                <div>
                  <label class="block text-xs font-medium text-gray-700 mb-1">Angle/View</label>
                  <input v-model="image.metadata.angle" type="text" class="w-full px-3 py-1.5 text-sm border border-gray-300 rounded focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent" placeholder="e.g., Close-up, Side view" />
                </div>
                <div>
                  <label class="block text-xs font-medium text-gray-700 mb-1">Notes</label>
                  <input v-model="image.metadata.notes" type="text" class="w-full px-3 py-1.5 text-sm border border-gray-300 rounded focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent" placeholder="Additional notes about this image" />
                </div>
              </div>
              <button type="button" @click="removeImage(index)" class="text-gray-400 hover:text-red-600 transition-colors">
                <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 7l-.867 12.142A2 2 0 0116.138 21H7.862a2 2 0 01-1.995-1.858L5 7m5 4v6m4-6v6m1-10V4a1 1 0 00-1-1h-4a1 1 0 00-1 1v3M4 7h16" />
                </svg>
              </button>
            </div>
          </div>
          <p class="text-xs text-gray-500">{{ formData.images.length }}/5 images uploaded</p>
        </div>
      </div>

      <!-- Action Buttons -->
      <div class="flex justify-end gap-3">
        <button type="button" @click="$router.back()" class="px-6 py-2.5 border border-gray-300 text-gray-700 font-medium rounded-lg hover:bg-gray-50 transition-colors">
          Cancel
        </button>
        <button type="submit" :disabled="submitting || !formData.chief_complaint" class="px-6 py-2.5 bg-blue-600 hover:bg-blue-700 text-white font-medium rounded-lg disabled:opacity-50 disabled:cursor-not-allowed transition-colors">
          {{ submitting ? 'Submitting...' : 'Submit Consultation' }}
        </button>
      </div>
    </form>
  </div>
</template>

<script setup>
import { ref, reactive, onMounted, onUnmounted } from 'vue'
import { useRouter } from 'vue-router'
import { consultationService } from '@/services'
import { useToast } from '@/composables/useToast'
import apiClient from '@/services/api'

const router = useRouter()
const { success: showSuccess, error: showError } = useToast()

const formData = reactive({
  type: 'online_chat',
  priority: 'normal',
  chief_complaint: '',
  symptoms: '',
  duration_of_symptoms: '',
  previous_treatments: '',
  images: []
})

const errors = ref({})
const submitting = ref(false)

// Patient search
const patientSearch = ref('')
const patientResults = ref([])
const selectedPatient = ref(null)
const showPatientDropdown = ref(false)
const searchingPatients = ref(false)
let searchTimeout = null

const searchPatients = () => {
  clearTimeout(searchTimeout)
  if (patientSearch.value.length < 2) {
    patientResults.value = []
    return
  }
  searchTimeout = setTimeout(async () => {
    searchingPatients.value = true
    try {
      const response = await apiClient.get('/consultations/search-patients', {
        params: { search: patientSearch.value }
      })
      patientResults.value = response.data.data || []
    } catch {
      patientResults.value = []
    } finally {
      searchingPatients.value = false
    }
  }, 300)
}

const selectPatient = (patient) => {
  selectedPatient.value = patient
  patientSearch.value = ''
  patientResults.value = []
  showPatientDropdown.value = false
}

const clearPatient = () => {
  selectedPatient.value = null
  patientSearch.value = ''
}

const handleClickOutside = (e) => {
  if (!e.target.closest('.relative')) {
    showPatientDropdown.value = false
  }
}
onMounted(() => document.addEventListener('click', handleClickOutside))
onUnmounted(() => document.removeEventListener('click', handleClickOutside))

const handleFileChange = (event) => {
  const files = Array.from(event.target.files)
  
  if (formData.images.length + files.length > 5) {
    showError('Maximum 5 images allowed', { title: 'Upload Limit' })
    return
  }

  files.forEach(file => {
    // Validate file size
    if (file.size > 5 * 1024 * 1024) {
      showError(`${file.name} is too large. Maximum size is 5MB`, { title: 'File Too Large' })
      return
    }

    // Validate file type
    const validTypes = ['image/jpeg', 'image/jpg', 'image/png', 'image/webp', 'image/heic', 'image/avif']
    if (!validTypes.includes(file.type)) {
      showError(`${file.name} is not a valid image format`, { title: 'Invalid File Type' })
      return
    }

    // Create preview
    const reader = new FileReader()
    reader.onload = (e) => {
      formData.images.push({
        file: file,
        preview: e.target.result,
        metadata: {
          body_part: '',
          angle: '',
          notes: ''
        }
      })
    }
    reader.readAsDataURL(file)
  })

  // Reset input
  event.target.value = ''
}

const removeImage = (index) => {
  formData.images.splice(index, 1)
}

const handleSubmit = async () => {
  errors.value = {}

  if (!formData.chief_complaint) {
    errors.value.chief_complaint = 'Chief complaint is required'
    return
  }

  submitting.value = true

  try {
    // Create FormData
    const data = new FormData()
    if (selectedPatient.value) {
      data.append('patient_id', selectedPatient.value.id)
    }
    data.append('type', formData.type)
    data.append('priority', formData.priority)
    data.append('chief_complaint', formData.chief_complaint)
    if (formData.symptoms) data.append('symptoms', formData.symptoms)
    if (formData.duration_of_symptoms) data.append('duration_of_symptoms', formData.duration_of_symptoms)
    if (formData.previous_treatments) data.append('previous_treatments', formData.previous_treatments)

    // Add images and metadata
    formData.images.forEach((image, index) => {
      data.append(`images[${index}]`, image.file)
      if (image.metadata.body_part) {
        data.append(`images_metadata[${index}][body_part]`, image.metadata.body_part)
      }
      if (image.metadata.angle) {
        data.append(`images_metadata[${index}][angle]`, image.metadata.angle)
      }
      if (image.metadata.notes) {
        data.append(`images_metadata[${index}][notes]`, image.metadata.notes)
      }
    })

    const response = await consultationService.createConsultation(data)
    
    if (response.success) {
      showSuccess('Consultation submitted successfully! You will be assigned to a dermatologist shortly.')
      router.push(`/consultations/${response.data.id}`)
    }
  } catch (error) {
    console.error('Error creating consultation:', error)
    
    if (error.response?.data?.errors) {
      errors.value = error.response.data.errors
      showError('Please check the form for errors', { title: 'Validation Error' })
    } else if (error.friendlyMessage) {
      showError(error.friendlyMessage, { title: error.friendlyTitle })
    }
  } finally {
    submitting.value = false
  }
}
</script>
