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

      <!-- Under Review State -->
      <div v-if="isPendingReview" class="bg-white border border-gray-200 rounded-xl overflow-hidden">
        <!-- Header with gradient -->
        <div class="bg-gradient-to-r from-amber-500 to-orange-500 p-6 text-white">
          <div class="flex items-center gap-4">
            <div class="p-3 bg-white/20 rounded-full">
              <svg class="h-8 w-8" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8v4l3 3m6-3a9 9 0 11-18 0 9 9 0 0118 0z" />
              </svg>
            </div>
            <div>
              <h2 class="text-xl font-bold">Credentials Under Review</h2>
              <p class="text-white/90">Submitted {{ formatDate(existingCredential.submitted_at) }}</p>
            </div>
          </div>
        </div>

        <!-- Content -->
        <div class="p-6 space-y-6">
          <!-- Progress Steps -->
          <div class="flex items-center justify-between">
            <div class="flex items-center gap-2">
              <div class="w-8 h-8 bg-green-500 rounded-full flex items-center justify-center text-white">
                <svg class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7" />
                </svg>
              </div>
              <span class="text-sm font-medium text-gray-700">Submitted</span>
            </div>
            <div class="flex-1 h-1 bg-amber-200 mx-4"></div>
            <div class="flex items-center gap-2">
              <div class="w-8 h-8 bg-amber-500 rounded-full flex items-center justify-center text-white animate-pulse">
                <svg class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 12a3 3 0 11-6 0 3 3 0 016 0z" />
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M2.458 12C3.732 7.943 7.523 5 12 5c4.478 0 8.268 2.943 9.542 7-1.274 4.057-5.064 7-9.542 7-4.477 0-8.268-2.943-9.542-7z" />
                </svg>
              </div>
              <span class="text-sm font-medium text-amber-700">In Review</span>
            </div>
            <div class="flex-1 h-1 bg-gray-200 mx-4"></div>
            <div class="flex items-center gap-2">
              <div class="w-8 h-8 bg-gray-200 rounded-full flex items-center justify-center text-gray-400">
                <svg class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4M7.835 4.697a3.42 3.42 0 001.946-.806 3.42 3.42 0 014.438 0 3.42 3.42 0 001.946.806 3.42 3.42 0 013.138 3.138 3.42 3.42 0 00.806 1.946 3.42 3.42 0 010 4.438 3.42 3.42 0 00-.806 1.946 3.42 3.42 0 01-3.138 3.138 3.42 3.42 0 00-1.946.806 3.42 3.42 0 01-4.438 0 3.42 3.42 0 00-1.946-.806 3.42 3.42 0 01-3.138-3.138 3.42 3.42 0 00-.806-1.946 3.42 3.42 0 010-4.438 3.42 3.42 0 00.806-1.946 3.42 3.42 0 013.138-3.138z" />
                </svg>
              </div>
              <span class="text-sm font-medium text-gray-400">Verified</span>
            </div>
          </div>

          <!-- Info Box -->
          <div class="bg-amber-50 border border-amber-200 rounded-lg p-4">
            <div class="flex gap-3">
              <svg class="h-5 w-5 text-amber-600 flex-shrink-0 mt-0.5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M13 16h-1v-4h-1m1-4h.01M21 12a9 9 0 11-18 0 9 9 0 0118 0z" />
              </svg>
              <div>
                <p class="text-amber-800 font-medium">What happens next?</p>
                <p class="text-amber-700 text-sm mt-1">
                  Our team is reviewing your credentials. This typically takes 1-3 business days. 
                  You'll receive an email notification once the review is complete.
                </p>
              </div>
            </div>
          </div>

          <!-- Submitted Details -->
          <div class="border-t pt-6">
            <h3 class="font-semibold text-gray-900 mb-4">Submitted Information</h3>
            <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
              <div class="bg-gray-50 rounded-lg p-4">
                <p class="text-sm text-gray-500">PRC License Number</p>
                <p class="font-medium text-gray-900">{{ existingCredential.prc_license_number }}</p>
              </div>
              <div class="bg-gray-50 rounded-lg p-4">
                <p class="text-sm text-gray-500">Years of Experience</p>
                <p class="font-medium text-gray-900">{{ existingCredential.years_of_experience }} years</p>
              </div>
            </div>
            <div v-if="existingCredential.specializations?.length" class="mt-4">
              <p class="text-sm text-gray-500 mb-2">Specializations</p>
              <div class="flex flex-wrap gap-2">
                <span 
                  v-for="spec in existingCredential.specializations" 
                  :key="spec"
                  class="px-3 py-1 bg-blue-100 text-blue-700 rounded-full text-sm"
                >
                  {{ spec }}
                </span>
              </div>
            </div>
          </div>

          <!-- Contact Support -->
          <div class="border-t pt-6 text-center">
            <p class="text-gray-500 text-sm">
              Have questions? Contact our support team at 
              <a :href="`mailto:${supportEmail}`" class="text-blue-600 hover:underline">{{ supportEmail }}</a>
            </p>
          </div>
        </div>
      </div>

      <!-- Approved State -->
      <div v-else-if="isApproved" class="bg-white border border-gray-200 rounded-xl overflow-hidden">
        <div class="bg-gradient-to-r from-green-500 to-emerald-500 p-6 text-white">
          <div class="flex items-center gap-4">
            <div class="p-3 bg-white/20 rounded-full">
              <svg class="h-8 w-8" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4M7.835 4.697a3.42 3.42 0 001.946-.806 3.42 3.42 0 014.438 0 3.42 3.42 0 001.946.806 3.42 3.42 0 013.138 3.138 3.42 3.42 0 00.806 1.946 3.42 3.42 0 010 4.438 3.42 3.42 0 00-.806 1.946 3.42 3.42 0 01-3.138 3.138 3.42 3.42 0 00-1.946.806 3.42 3.42 0 01-4.438 0 3.42 3.42 0 00-1.946-.806 3.42 3.42 0 01-3.138-3.138 3.42 3.42 0 00-.806-1.946 3.42 3.42 0 010-4.438 3.42 3.42 0 00.806-1.946 3.42 3.42 0 013.138-3.138z" />
              </svg>
            </div>
            <div>
              <h2 class="text-xl font-bold">You're Verified!</h2>
              <p class="text-white/90">Your credentials have been approved</p>
            </div>
          </div>
        </div>

        <div class="p-6">
          <p class="text-gray-600 mb-4">
            Congratulations! You can now start accepting patient consultations.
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
        </div>
      </div>

      <!-- Rejected State - Show Banner + Form -->
      <div v-else-if="isRejected">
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
              <div v-if="existingCredential.rejection_reason" class="mt-3 p-3 bg-red-100 rounded-lg">
                <p class="text-sm font-medium text-red-800">Reason for rejection:</p>
                <p class="text-sm text-red-700 mt-1">{{ existingCredential.rejection_reason }}</p>
              </div>
            </div>
          </div>
        </div>

        <!-- Show Form for Resubmission -->
        <CredentialForm 
          :initial-data="existingCredential"
          :is-resubmission="true"
          @submitted="handleSubmitted"
        />
      </div>

      <!-- New Submission Form -->
      <div v-else>
        <CredentialForm @submitted="handleSubmitted" />
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, computed, onMounted } from 'vue'
import api from '@/services/api'
import CredentialForm from '@/components/dermatologist/CredentialForm.vue'

const supportEmail = import.meta.env.VITE_SUPPORT_EMAIL || 'support@dermaapp.com'
const loading = ref(true)
const existingCredential = ref(null)

// Computed states
const isPendingReview = computed(() => {
  return existingCredential.value?.status === 'pending' || 
         existingCredential.value?.status === 'under_review'
})

const isApproved = computed(() => {
  return existingCredential.value?.status === 'approved'
})

const isRejected = computed(() => {
  return existingCredential.value?.status === 'rejected'
})

const pageTitle = computed(() => {
  if (isPendingReview.value) return 'Verification Status'
  if (isApproved.value) return 'Verification Complete'
  if (isRejected.value) return 'Resubmit Credentials'
  return 'Submit Credentials'
})

const pageSubtitle = computed(() => {
  if (isPendingReview.value) return 'Your application is being reviewed by our team'
  if (isApproved.value) return 'You are now a verified dermatologist'
  if (isRejected.value) return 'Please address the issues and resubmit your credentials'
  return 'Complete your verification to start accepting patients'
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

async function loadExistingCredential() {
  try {
    loading.value = true
    const response = await api.get('/credentials/status')
    if (response.data.success && response.data.data) {
      existingCredential.value = response.data.data
    }
  } catch (err) {
    // No existing credential - that's fine
    console.log('No existing credential found')
  } finally {
    loading.value = false
  }
}

function handleSubmitted() {
  // Reload to show the pending state
  loadExistingCredential()
}

onMounted(() => {
  loadExistingCredential()
})
</script>
