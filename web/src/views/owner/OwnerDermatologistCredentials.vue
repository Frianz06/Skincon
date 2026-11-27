<template>
  <div class="pb-20 lg:pb-0 max-w-3xl mx-auto">
    <!-- Loading State -->
    <div v-if="loading" class="flex justify-center py-12">
      <div class="animate-spin h-8 w-8 border-4 border-blue-500 rounded-full border-t-transparent"></div>
    </div>

    <!-- Content -->
    <div v-else>
      <!-- Page Header -->
      <div class="mb-6">
        <h1 class="text-2xl font-bold text-gray-900">
          {{ pageTitle }}
        </h1>
        <p class="text-gray-500">{{ pageSubtitle }}</p>
      </div>

      <!-- State 1: First-time submission (none) -->
      <div v-if="status === 'none'">
        <CredentialForm @submitted="handleSubmitted" />
      </div>

      <!-- State 2: Pending / Under Review -->
      <div v-else-if="status === 'pending' || status === 'under_review'" class="bg-white border border-gray-200 rounded-xl overflow-hidden">
        <!-- Header with gradient -->
        <div class="bg-gradient-to-r from-blue-500 to-blue-600 p-6 text-white">
          <div class="flex items-center gap-4">
            <div class="p-3 bg-white/20 rounded-full">
              <svg class="h-8 w-8" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8v4l3 3m6-3a9 9 0 11-18 0 9 9 0 0118 0z" />
              </svg>
            </div>
            <div>
              <h2 class="text-xl font-bold">Credentials Under Review</h2>
              <p class="text-white/90">Submitted {{ formatDate(credential?.submitted_at) }}</p>
            </div>
          </div>
        </div>

        <!-- Content -->
        <div class="p-6 space-y-6">
          <!-- Info Box -->
          <div class="bg-blue-50 border border-blue-200 rounded-lg p-4">
            <div class="flex gap-3">
              <svg class="h-5 w-5 text-blue-600 flex-shrink-0 mt-0.5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M13 16h-1v-4h-1m1-4h.01M21 12a9 9 0 11-18 0 9 9 0 0118 0z" />
              </svg>
              <div>
                <p class="text-blue-800 font-medium">Under Review</p>
                <p class="text-blue-700 text-sm mt-1">
                  Your dermatologist credentials are currently being reviewed. You'll be notified once the review is complete.
                </p>
              </div>
            </div>
          </div>

          <!-- Submitted Details (read-only) -->
          <div v-if="credential" class="border-t pt-6">
            <h3 class="font-semibold text-gray-900 mb-4">Submitted Information</h3>
            <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
              <div class="bg-gray-50 rounded-lg p-4">
                <p class="text-sm text-gray-500">PRC License Number</p>
                <p class="font-medium text-gray-900">{{ credential.prc_license_number }}</p>
              </div>
              <div class="bg-gray-50 rounded-lg p-4">
                <p class="text-sm text-gray-500">Years of Experience</p>
                <p class="font-medium text-gray-900">{{ credential.years_of_experience }} years</p>
              </div>
              <div v-if="credential.medical_license_number" class="bg-gray-50 rounded-lg p-4">
                <p class="text-sm text-gray-500">Medical License Number</p>
                <p class="font-medium text-gray-900">{{ credential.medical_license_number }}</p>
              </div>
              <div v-if="credential.consultation_fee" class="bg-gray-50 rounded-lg p-4">
                <p class="text-sm text-gray-500">Consultation Fee</p>
                <p class="font-medium text-gray-900">{{ credential.consultation_fee }}</p>
              </div>
            </div>
            <div v-if="credential.specializations?.length" class="mt-4">
              <p class="text-sm text-gray-500 mb-2">Specializations</p>
              <div class="flex flex-wrap gap-2">
                <span
                  v-for="spec in credential.specializations"
                  :key="spec"
                  class="px-3 py-1 bg-blue-100 text-blue-700 rounded-full text-sm"
                >
                  {{ spec }}
                </span>
              </div>
            </div>
          </div>
        </div>
      </div>

      <!-- State 3: Approved / Verified -->
      <div v-else-if="status === 'approved'" class="bg-white border border-gray-200 rounded-xl overflow-hidden">
        <div class="bg-gradient-to-r from-green-500 to-emerald-500 p-6 text-white">
          <div class="flex items-center gap-4">
            <div class="p-3 bg-white/20 rounded-full">
              <svg class="h-8 w-8" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4M7.835 4.697a3.42 3.42 0 001.946-.806 3.42 3.42 0 014.438 0 3.42 3.42 0 001.946.806 3.42 3.42 0 013.138 3.138 3.42 3.42 0 00.806 1.946 3.42 3.42 0 010 4.438 3.42 3.42 0 00-.806 1.946 3.42 3.42 0 01-3.138 3.138 3.42 3.42 0 00-1.946.806 3.42 3.42 0 01-4.438 0 3.42 3.42 0 00-1.946-.806 3.42 3.42 0 01-3.138-3.138 3.42 3.42 0 00-.806-1.946 3.42 3.42 0 010-4.438 3.42 3.42 0 00.806-1.946 3.42 3.42 0 013.138-3.138z" />
              </svg>
            </div>
            <div>
              <h2 class="text-xl font-bold">You're Verified!</h2>
              <p class="text-white/90">Your dermatologist credentials have been approved</p>
            </div>
          </div>
        </div>

        <div class="p-6 space-y-6">
          <p class="text-gray-600">
            Congratulations! You can now accept patient consultations as a dermatologist through your clinic.
          </p>

          <router-link
            to="/consultations"
            class="inline-flex items-center gap-2 px-4 py-2 bg-green-600 text-white rounded-lg hover:bg-green-700 transition-colors"
          >
            <span>Go to Consultations</span>
            <svg class="h-4 w-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5l7 7-7 7" />
            </svg>
          </router-link>

          <!-- Credential Details (read-only) -->
          <div v-if="credential" class="border-t pt-6">
            <h3 class="font-semibold text-gray-900 mb-4">Credential Details</h3>
            <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
              <div class="bg-gray-50 rounded-lg p-4">
                <p class="text-sm text-gray-500">PRC License Number</p>
                <p class="font-medium text-gray-900">{{ credential.prc_license_number }}</p>
              </div>
              <div class="bg-gray-50 rounded-lg p-4">
                <p class="text-sm text-gray-500">Years of Experience</p>
                <p class="font-medium text-gray-900">{{ credential.years_of_experience }} years</p>
              </div>
              <div v-if="credential.medical_license_number" class="bg-gray-50 rounded-lg p-4">
                <p class="text-sm text-gray-500">Medical License Number</p>
                <p class="font-medium text-gray-900">{{ credential.medical_license_number }}</p>
              </div>
              <div v-if="credential.consultation_fee" class="bg-gray-50 rounded-lg p-4">
                <p class="text-sm text-gray-500">Consultation Fee</p>
                <p class="font-medium text-gray-900">{{ credential.consultation_fee }}</p>
              </div>
            </div>
            <div v-if="credential.specializations?.length" class="mt-4">
              <p class="text-sm text-gray-500 mb-2">Specializations</p>
              <div class="flex flex-wrap gap-2">
                <span
                  v-for="spec in credential.specializations"
                  :key="spec"
                  class="px-3 py-1 bg-green-100 text-green-700 rounded-full text-sm"
                >
                  {{ spec }}
                </span>
              </div>
            </div>
          </div>
        </div>
      </div>

      <!-- State 4: Rejected - show banner + resubmission form -->
      <div v-else-if="status === 'rejected'">
        <!-- Rejection Banner -->
        <div class="bg-red-50 border border-red-200 rounded-xl p-6 mb-6">
          <div class="flex items-start gap-4">
            <div class="p-3 bg-red-100 rounded-full flex-shrink-0">
              <svg class="h-6 w-6 text-red-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 9v2m0 4h.01m-6.938 4h13.856c1.54 0 2.502-1.667 1.732-3L13.732 4c-.77-1.333-2.694-1.333-3.464 0L3.34 16c-.77 1.333.192 3 1.732 3z" />
              </svg>
            </div>
            <div class="flex-1">
              <h3 class="font-semibold text-red-800">Credentials Rejected</h3>
              <p class="text-red-700 text-sm mt-1">
                Unfortunately, your previous submission was not approved. Please review the feedback below and submit updated credentials.
              </p>
              <div v-if="credential?.rejection_reason" class="mt-3 p-3 bg-red-100 rounded-lg">
                <p class="text-sm font-medium text-red-800">Reason for rejection:</p>
                <p class="text-sm text-red-700 mt-1">{{ credential.rejection_reason }}</p>
              </div>
            </div>
          </div>
        </div>

        <!-- Resubmission Form -->
        <CredentialForm
          :initial-data="credential"
          :is-resubmission="true"
          @submitted="handleResubmitted"
        />
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, computed, onMounted } from 'vue'
import { useRouter } from 'vue-router'
import api from '@/services/api'
import { useAuthStore } from '@/stores/auth'
import CredentialForm from '@/components/dermatologist/CredentialForm.vue'

const router = useRouter()
const authStore = useAuthStore()

const loading = ref(true)
const credential = ref(null)
const successMessage = ref('')

// Determine status from authStore getter or fetched credential
const status = computed(() => {
  if (credential.value) {
    return credential.value.status
  }
  return authStore.ownerDermatologistStatus
})

const pageTitle = computed(() => {
  switch (status.value) {
    case 'pending':
    case 'under_review':
      return 'Dermatologist Credentials Under Review'
    case 'approved':
      return 'Dermatologist Credentials Verified'
    case 'rejected':
      return 'Dermatologist Credentials Rejected'
    default:
      return 'Submit Dermatologist Credentials'
  }
})

const pageSubtitle = computed(() => {
  switch (status.value) {
    case 'pending':
    case 'under_review':
      return 'Your application is being reviewed by our team'
    case 'approved':
      return 'You are a verified dermatologist'
    case 'rejected':
      return 'Please address the issues and resubmit your credentials'
    default:
      return 'Complete your dermatologist verification to start accepting patients'
  }
})

function formatDate(dateString) {
  if (!dateString) return ''
  const date = new Date(dateString)
  return date.toLocaleDateString('en-US', {
    year: 'numeric',
    month: 'long',
    day: 'numeric',
    hour: '2-digit',
    minute: '2-digit'
  })
}

async function loadCredentialStatus() {
  try {
    loading.value = true
    const response = await api.get('/credentials/status')
    if (response.data.success && response.data.data) {
      credential.value = response.data.data
    }
  } catch (err) {
    // No existing credential - that's fine, status stays as 'none'
    console.log('No existing credential found')
  } finally {
    loading.value = false
  }
}

async function handleSubmitted() {
  // Refresh user data to update authStore getters
  await authStore.fetchUser()
  successMessage.value = 'Credentials submitted successfully!'
  // Reload to show the pending state
  await loadCredentialStatus()
}

async function handleResubmitted() {
  // Refresh user data to update authStore getters
  await authStore.fetchUser()
  successMessage.value = 'Credentials resubmitted successfully!'
  router.push('/')
}

onMounted(() => {
  loadCredentialStatus()
})
</script>
