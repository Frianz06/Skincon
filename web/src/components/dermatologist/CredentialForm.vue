<template>
  <form @submit.prevent="submitCredentials" class="space-y-6">
    <!-- Professional Information -->
    <div class="bg-white border border-gray-200 rounded-xl p-6">
      <h3 class="font-semibold text-gray-900 mb-4">Professional Information</h3>
      
      <div class="space-y-4">
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-1">PRC License Number *</label>
          <input
            v-model="form.prc_license_number"
            type="text"
            required
            placeholder="e.g., 0012345"
            class="w-full px-4 py-2.5 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
          />
        </div>
        
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-1">Medical License Number *</label>
          <input
            v-model="form.medical_license_number"
            type="text"
            required
            placeholder="e.g., ML-0012345"
            class="w-full px-4 py-2.5 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
          />
        </div>

        <div>
          <label class="block text-sm font-medium text-gray-700 mb-1">Government ID Number *</label>
          <input
            v-model="form.government_id_number"
            type="text"
            required
            placeholder="e.g., 1234-5678-9012"
            class="w-full px-4 py-2.5 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
          />
        </div>

        <div>
          <label class="block text-sm font-medium text-gray-700 mb-1">Years of Experience *</label>
          <input
            v-model="form.years_of_experience"
            type="number"
            required
            min="0"
            max="60"
            class="w-full px-4 py-2.5 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
          />
        </div>
        
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-1">Consultation Fee (₱) *</label>
          <input
            v-model="form.consultation_fee"
            type="number"
            required
            min="0"
            step="0.01"
            placeholder="500.00"
            class="w-full px-4 py-2.5 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
          />
        </div>
      </div>
    </div>

    <!-- Specializations -->
    <div class="bg-white border border-gray-200 rounded-xl p-6">
      <h3 class="font-semibold text-gray-900 mb-4">Specializations *</h3>
      <p class="text-sm text-gray-500 mb-3">Select your areas of expertise (at least one)</p>
      
      <div class="flex flex-wrap gap-2">
        <label
          v-for="spec in availableSpecializations"
          :key="spec"
          :class="[
            'px-3 py-2 rounded-lg border cursor-pointer transition-all text-sm',
            form.specializations.includes(spec)
              ? 'bg-blue-100 border-blue-300 text-blue-700'
              : 'bg-gray-50 border-gray-200 text-gray-700 hover:border-gray-300'
          ]"
        >
          <input
            type="checkbox"
            :value="spec"
            v-model="form.specializations"
            class="sr-only"
          />
          {{ spec }}
        </label>
        <!-- Other toggle -->
        <label
          :class="[
            'px-3 py-2 rounded-lg border cursor-pointer transition-all text-sm',
            showOtherInput
              ? 'bg-blue-100 border-blue-300 text-blue-700'
              : 'bg-gray-50 border-gray-200 text-gray-700 hover:border-gray-300'
          ]"
        >
          <input
            type="checkbox"
            v-model="showOtherInput"
            class="sr-only"
            @change="onOtherToggle"
          />
          Other
        </label>
      </div>

      <!-- Custom specialization input -->
      <div v-if="showOtherInput" class="mt-3">
        <div class="flex gap-2">
          <input
            v-model="otherSpecInput"
            type="text"
            placeholder="Type your specialization and press Add"
            class="flex-1 px-4 py-2.5 border border-gray-300 rounded-lg text-sm focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
            @keydown.enter.prevent="addOtherSpecialization"
          />
          <button
            type="button"
            @click="addOtherSpecialization"
            :disabled="!otherSpecInput.trim()"
            class="px-4 py-2.5 bg-blue-600 text-white text-sm font-medium rounded-lg hover:bg-blue-700 disabled:opacity-50 disabled:cursor-not-allowed"
          >
            Add
          </button>
        </div>
        <!-- Custom specializations tags -->
        <div v-if="customSpecializations.length > 0" class="flex flex-wrap gap-2 mt-2">
          <span
            v-for="(spec, index) in customSpecializations"
            :key="'custom-' + index"
            class="inline-flex items-center gap-1 px-3 py-1.5 bg-blue-100 border border-blue-300 text-blue-700 rounded-lg text-sm"
          >
            {{ spec }}
            <button type="button" @click="removeCustomSpecialization(index)" class="text-blue-500 hover:text-blue-800">
              <svg class="h-3.5 w-3.5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12" />
              </svg>
            </button>
          </span>
        </div>
      </div>
    </div>

    <!-- Bio -->
    <div class="bg-white border border-gray-200 rounded-xl p-6">
      <h3 class="font-semibold text-gray-900 mb-4">Professional Bio</h3>
      <textarea
        v-model="form.bio"
        rows="4"
        placeholder="Tell patients about yourself, your experience, and approach to care..."
        class="w-full px-4 py-2.5 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
      ></textarea>
    </div>

    <!-- Education -->
    <div class="bg-white border border-gray-200 rounded-xl p-6">
      <div class="flex items-center justify-between mb-4">
        <h3 class="font-semibold text-gray-900">Education</h3>
        <button
          type="button"
          @click="addEducation"
          class="text-blue-600 hover:text-blue-700 text-sm font-medium"
        >
          + Add Education
        </button>
      </div>
      
      <div v-for="(edu, index) in form.education" :key="index" class="border border-gray-200 rounded-lg p-4 mb-3">
        <div class="flex justify-between items-start mb-3">
          <span class="text-sm font-medium text-gray-700">Education #{{ index + 1 }}</span>
          <button type="button" @click="removeEducation(index)" class="text-red-500 hover:text-red-700 text-sm">Remove</button>
        </div>
        <div class="grid grid-cols-1 sm:grid-cols-2 gap-3">
          <input v-model="edu.degree" placeholder="Degree (e.g., MD)" class="px-3 py-2 border border-gray-300 rounded-lg text-sm" />
          <input v-model="edu.institution" placeholder="Institution" class="px-3 py-2 border border-gray-300 rounded-lg text-sm" />
          <input v-model="edu.year" placeholder="Year" class="px-3 py-2 border border-gray-300 rounded-lg text-sm" />
        </div>
      </div>
      
      <p v-if="form.education.length === 0" class="text-gray-500 text-sm">No education entries yet</p>
    </div>

    <!-- Document Uploads -->
    <div class="bg-white border border-gray-200 rounded-xl p-6">
      <h3 class="font-semibold text-gray-900 mb-4">Required Documents</h3>
      <p v-if="isResubmission" class="text-sm text-amber-600 mb-4">
        Please upload new documents for your resubmission.
      </p>
      
      <div class="space-y-4">
        <!-- Medical License -->
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-2">Medical License (PRC ID) *</label>
          <div
            @click="$refs.medicalLicenseInput.click()"
            :class="[
              'border-2 border-dashed rounded-lg p-4 text-center cursor-pointer transition-colors',
              files.medical_license ? 'border-green-300 bg-green-50' : 'border-gray-300 hover:border-blue-400'
            ]"
          >
            <input ref="medicalLicenseInput" type="file" accept=".pdf,.jpg,.jpeg,.png" @change="e => handleFileUpload(e, 'medical_license')" class="hidden" />
            <div v-if="files.medical_license" class="flex items-center justify-center gap-2 text-green-700">
              <svg class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7" />
              </svg>
              {{ files.medical_license.name }}
            </div>
            <div v-else class="text-gray-500">
              <svg class="h-8 w-8 mx-auto mb-2 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M7 16a4 4 0 01-.88-7.903A5 5 0 1115.9 6L16 6a5 5 0 011 9.9M15 13l-3-3m0 0l-3 3m3-3v12" />
              </svg>
              <p class="text-sm">Click to upload (PDF, JPG, PNG - max 5MB)</p>
            </div>
          </div>
        </div>

        <!-- Government ID -->
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-2">Government ID *</label>
          <div
            @click="$refs.governmentIdInput.click()"
            :class="[
              'border-2 border-dashed rounded-lg p-4 text-center cursor-pointer transition-colors',
              files.government_id ? 'border-green-300 bg-green-50' : 'border-gray-300 hover:border-blue-400'
            ]"
          >
            <input ref="governmentIdInput" type="file" accept=".pdf,.jpg,.jpeg,.png" @change="e => handleFileUpload(e, 'government_id')" class="hidden" />
            <div v-if="files.government_id" class="flex items-center justify-center gap-2 text-green-700">
              <svg class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7" />
              </svg>
              {{ files.government_id.name }}
            </div>
            <div v-else class="text-gray-500">
              <svg class="h-8 w-8 mx-auto mb-2 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M7 16a4 4 0 01-.88-7.903A5 5 0 1115.9 6L16 6a5 5 0 011 9.9M15 13l-3-3m0 0l-3 3m3-3v12" />
              </svg>
              <p class="text-sm">Click to upload (PDF, JPG, PNG - max 5MB)</p>
            </div>
          </div>
        </div>

        <!-- Selfie Photo -->
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-2">Selfie Photo (for verification) *</label>
          <div
            @click="$refs.selfieInput.click()"
            :class="[
              'border-2 border-dashed rounded-lg p-4 text-center cursor-pointer transition-colors',
              files.selfie_photo ? 'border-green-300 bg-green-50' : 'border-gray-300 hover:border-blue-400'
            ]"
          >
            <input ref="selfieInput" type="file" accept=".jpg,.jpeg,.png" @change="e => handleFileUpload(e, 'selfie_photo')" class="hidden" />
            <div v-if="files.selfie_photo" class="flex items-center justify-center gap-2 text-green-700">
              <svg class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7" />
              </svg>
              {{ files.selfie_photo.name }}
            </div>
            <div v-else class="text-gray-500">
              <svg class="h-8 w-8 mx-auto mb-2 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M3 9a2 2 0 012-2h.93a2 2 0 001.664-.89l.812-1.22A2 2 0 0110.07 4h3.86a2 2 0 011.664.89l.812 1.22A2 2 0 0018.07 7H19a2 2 0 012 2v9a2 2 0 01-2 2H5a2 2 0 01-2-2V9z" />
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 13a3 3 0 11-6 0 3 3 0 016 0z" />
              </svg>
              <p class="text-sm">Click to upload a clear selfie</p>
            </div>
          </div>
        </div>

        <!-- Digital Signature -->
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-2">Digital Signature</label>
          <p class="text-xs text-gray-500 mb-2">
            Sign on white paper, photograph or scan it, and upload the image. Once your credentials are
            approved this signature is printed on every prescription you issue. Leave it blank and your
            name is printed in a signature typeface instead.
          </p>
          <div
            @click="$refs.signatureInput.click()"
            :class="[
              'border-2 border-dashed rounded-lg p-4 text-center cursor-pointer transition-colors',
              files.signature ? 'border-green-300 bg-green-50' : 'border-gray-300 hover:border-blue-400'
            ]"
          >
            <input ref="signatureInput" type="file" accept=".jpg,.jpeg,.png,.webp" @change="e => handleSignatureUpload(e)" class="hidden" />
            <div v-if="signaturePreview" class="space-y-2">
              <img :src="signaturePreview" alt="Signature preview" class="mx-auto max-h-24 object-contain" />
              <div class="flex items-center justify-center gap-3 text-sm">
                <span class="text-green-700">{{ files.signature.name }}</span>
                <button type="button" class="text-red-600 hover:underline" @click.stop="removeSignature">Remove</button>
              </div>
            </div>
            <div v-else class="text-gray-500">
              <svg class="h-8 w-8 mx-auto mb-2 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M11 5H6a2 2 0 00-2 2v11a2 2 0 002 2h11a2 2 0 002-2v-5m-1.414-9.414a2 2 0 112.828 2.828L11.828 15H9v-2.828l8.586-8.586z" />
              </svg>
              <p class="text-sm">Click to upload your signature (JPG, PNG, WEBP — max 2MB)</p>
            </div>
          </div>
          <p v-if="signatureError" class="mt-2 text-sm text-red-600">{{ signatureError }}</p>
        </div>
      </div>
    </div>

    <!-- Additional Notes -->
    <div class="bg-white border border-gray-200 rounded-xl p-6">
      <h3 class="font-semibold text-gray-900 mb-4">Additional Notes</h3>
      <textarea
        v-model="form.notes"
        rows="3"
        placeholder="Any additional information you'd like to share with the review team..."
        class="w-full px-4 py-2.5 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
      ></textarea>
    </div>

    <!-- Submit Button -->
    <button
      type="submit"
      :disabled="submitting"
      class="w-full px-6 py-4 bg-blue-600 text-white font-semibold rounded-xl hover:bg-blue-700 disabled:opacity-50"
    >
      {{ submitting ? 'Submitting...' : (isResubmission ? 'Resubmit Credentials' : 'Submit for Verification') }}
    </button>
  </form>
</template>

<script setup>
import { ref, onMounted, watch } from 'vue'
import api from '@/services/api'
import { useToast } from '@/composables/useToast'

const toast = useToast()

const props = defineProps({
  initialData: {
    type: Object,
    default: null
  },
  isResubmission: {
    type: Boolean,
    default: false
  }
})

const emit = defineEmits(['submitted'])

const submitting = ref(false)

const form = ref({
  prc_license_number: '',
  medical_license_number: '',
  government_id_number: '',
  years_of_experience: '',
  consultation_fee: '',
  specializations: [],
  bio: '',
  education: [],
  notes: ''
})

const files = ref({
  medical_license: null,
  government_id: null,
  selfie_photo: null,
  signature: null
})

const signaturePreview = ref(null)
const signatureError = ref('')

const SIGNATURE_MAX_BYTES = 2 * 1024 * 1024
const SIGNATURE_TYPES = ['image/jpeg', 'image/png', 'image/webp']

function handleSignatureUpload(event) {
  const file = event.target.files[0]
  event.target.value = ''            // allow re-picking the same file after a rejection
  if (!file) return

  signatureError.value = ''
  if (!SIGNATURE_TYPES.includes(file.type)) {
    signatureError.value = 'The signature must be a JPG, PNG or WEBP image.'
    return
  }
  if (file.size > SIGNATURE_MAX_BYTES) {
    signatureError.value = 'The signature image must be 2MB or smaller.'
    return
  }

  files.value.signature = file
  const reader = new FileReader()
  reader.onload = (e) => { signaturePreview.value = e.target.result }
  reader.readAsDataURL(file)
}

function removeSignature() {
  files.value.signature = null
  signaturePreview.value = null
  signatureError.value = ''
}

const availableSpecializations = [
  'General Dermatology',
  'Clinical Dermatology',
  'Cosmetic Dermatology',
  'Dermatopathology',
  'Pediatric Dermatology',
  'Dermatologic Surgery',
  'Surgical Dermatology',
  'Immunodermatology',
  'Acne Treatment',
  'Skin Cancer',
  'Hair Disorders',
  'Nail Disorders',
  'Psoriasis',
  'Eczema',
  'Laser Treatment',
  'Anti-aging',
  'Pigmentation Disorders'
]

const showOtherInput = ref(false)
const otherSpecInput = ref('')
const customSpecializations = ref([])

function onOtherToggle() {
  if (!showOtherInput.value) {
    // Remove all custom specializations from form when toggling off
    customSpecializations.value.forEach(spec => {
      const idx = form.value.specializations.indexOf(spec)
      if (idx > -1) form.value.specializations.splice(idx, 1)
    })
    customSpecializations.value = []
    otherSpecInput.value = ''
  }
}

function addOtherSpecialization() {
  const value = otherSpecInput.value.trim()
  if (!value) return
  if (form.value.specializations.includes(value)) {
    otherSpecInput.value = ''
    return
  }
  customSpecializations.value.push(value)
  form.value.specializations.push(value)
  otherSpecInput.value = ''
}

function removeCustomSpecialization(index) {
  const spec = customSpecializations.value[index]
  customSpecializations.value.splice(index, 1)
  const formIdx = form.value.specializations.indexOf(spec)
  if (formIdx > -1) form.value.specializations.splice(formIdx, 1)
}

function addEducation() {
  form.value.education.push({
    degree: '',
    institution: '',
    year: ''
  })
}

function removeEducation(index) {
  form.value.education.splice(index, 1)
}

function handleFileUpload(event, field) {
  const file = event.target.files?.[0]
  if (!file) return
  
  // Check file size (5MB limit)
  if (file.size > 5 * 1024 * 1024) {
    toast.warning('File size must be less than 5MB')
    return
  }
  
  files.value[field] = file
}

function prefillForm() {
  if (props.initialData) {
    form.value.prc_license_number = props.initialData.prc_license_number || ''
    form.value.medical_license_number = props.initialData.medical_license_number || ''
    form.value.government_id_number = props.initialData.government_id_number || ''
    form.value.years_of_experience = props.initialData.years_of_experience || ''
    form.value.consultation_fee = props.initialData.consultation_fee || ''
    form.value.specializations = props.initialData.specializations || []
    form.value.bio = props.initialData.bio || ''
    form.value.education = props.initialData.education || []

    // Detect custom specializations not in the predefined list
    const custom = form.value.specializations.filter(s => !availableSpecializations.includes(s))
    if (custom.length > 0) {
      customSpecializations.value = custom
      showOtherInput.value = true
    }
  }
}

async function submitCredentials() {
  if (form.value.specializations.length === 0) {
    toast.warning('Please select at least one specialization')
    return
  }
  
  if (!files.value.medical_license || !files.value.government_id || !files.value.selfie_photo) {
    toast.warning('Please upload all required documents')
    return
  }
  
  try {
    submitting.value = true
    
    const formData = new FormData()
    formData.append('prc_license_number', form.value.prc_license_number)
    formData.append('medical_license_number', form.value.medical_license_number)
    formData.append('government_id_number', form.value.government_id_number)
    formData.append('years_of_experience', form.value.years_of_experience)
    formData.append('consultation_fee', form.value.consultation_fee)
    formData.append('bio', form.value.bio)
    formData.append('additional_notes', form.value.notes)
    
    // Send as JSON strings as the backend expects
    formData.append('specializations', JSON.stringify(form.value.specializations))
    formData.append('education', JSON.stringify(form.value.education))
    
    formData.append('medical_license', files.value.medical_license)
    formData.append('government_id', files.value.government_id)
    formData.append('selfie_photo', files.value.selfie_photo)
    if (files.value.signature) {
      formData.append('signature', files.value.signature)
    }

    const response = await api.post('/credentials/submit', formData, {
      headers: { 'Content-Type': 'multipart/form-data' }
    })
    
    if (response.data.success) {
      toast.success('Credentials submitted successfully! We will review them shortly.')
      emit('submitted')
    }
  } catch (err) {
    toast.error(err.response?.data?.message || 'Failed to submit credentials')
  } finally {
    submitting.value = false
  }
}

watch(() => props.initialData, prefillForm, { immediate: true })

onMounted(() => {
  prefillForm()
})
</script>
