<template>
  <div class="min-h-screen bg-gray-50 flex items-center justify-center px-4 py-12">
    <div class="max-w-2xl w-full">
      <!-- Header with Logo -->
      <div class="text-center mb-8">
        <div class="mx-auto h-16 w-16 bg-blue-100 rounded-full flex items-center justify-center mb-4">
          <svg class="h-8 w-8 text-blue-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m5.618-4.016A11.955 11.955 0 0112 2.944a11.955 11.955 0 01-8.618 3.04A12.02 12.02 0 003 9c0 5.591 3.824 10.29 9 11.622 5.176-1.332 9-6.03 9-11.622 0-1.042-.133-2.052-.382-3.016z" />
          </svg>
        </div>
        <h1 class="text-3xl font-bold text-gray-900">Application Under Review</h1>
      </div>

      <!-- Main Card -->
      <div class="bg-white rounded-2xl shadow-sm border border-gray-200 p-8 sm:p-12">
        <!-- Status Icon -->
        <div class="mx-auto h-24 w-24 bg-yellow-100 rounded-full flex items-center justify-center mb-6">
          <svg class="h-12 w-12 text-yellow-600 animate-pulse" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8v4l3 3m6-3a9 9 0 11-18 0 9 9 0 0118 0z" />
          </svg>
        </div>

        <!-- Content -->
        <div class="text-center mb-8">
          <h2 class="text-2xl font-bold text-gray-900 mb-3">Thank You for Submitting!</h2>
          <p class="text-gray-600 text-lg leading-relaxed">
            Your clinic application is currently being reviewed by our team. 
            We typically complete reviews within <span class="font-semibold text-gray-900">3-5 business days</span>.
          </p>
        </div>

        <!-- Info Box -->
        <div class="bg-blue-50 border border-blue-200 rounded-xl p-6 mb-8">
          <div class="flex items-start">
            <svg class="h-6 w-6 text-blue-600 mt-0.5 mr-3 flex-shrink-0" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M13 16h-1v-4h-1m1-4h.01M21 12a9 9 0 11-18 0 9 9 0 0118 0z" />
            </svg>
            <div>
              <h3 class="font-semibold text-blue-900 mb-2">What happens next?</h3>
              <ul class="text-sm text-blue-800 space-y-2">
                <li class="flex items-start">
                  <span class="mr-2">•</span>
                  <span>Our verification team will review your clinic information and documents</span>
                </li>
                <li class="flex items-start">
                  <span class="mr-2">•</span>
                  <span>You'll receive an email notification once the review is complete</span>
                </li>
                <li class="flex items-start">
                  <span class="mr-2">•</span>
                  <span>If approved, you'll gain full access to manage your clinic</span>
                </li>
                <li class="flex items-start">
                  <span class="mr-2">•</span>
                  <span>If additional information is needed, we'll contact you directly</span>
                </li>
              </ul>
            </div>
          </div>
        </div>

        <!-- Clinic Info Summary -->
        <div v-if="clinicInfo" class="bg-gray-50 rounded-xl p-6 mb-8">
          <h3 class="font-semibold text-gray-900 mb-4 flex items-center">
            <svg class="h-5 w-5 mr-2 text-gray-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 21V5a2 2 0 00-2-2H7a2 2 0 00-2 2v16m14 0h2m-2 0h-5m-9 0H3m2 0h5M9 7h1m-1 4h1m4-4h1m-1 4h1m-5 10v-5a1 1 0 011-1h2a1 1 0 011 1v5m-4 0h4" />
            </svg>
            Your Submitted Information
          </h3>
          <dl class="grid grid-cols-1 sm:grid-cols-2 gap-4 text-sm">
            <div>
              <dt class="text-gray-500 mb-1">Clinic Name</dt>
              <dd class="text-gray-900 font-medium">{{ clinicInfo.name }}</dd>
            </div>
            <div>
              <dt class="text-gray-500 mb-1">Email</dt>
              <dd class="text-gray-900 font-medium">{{ clinicInfo.email }}</dd>
            </div>
            <div>
              <dt class="text-gray-500 mb-1">Phone</dt>
              <dd class="text-gray-900 font-medium">{{ clinicInfo.phone }}</dd>
            </div>
            <div>
              <dt class="text-gray-500 mb-1">Location</dt>
              <dd class="text-gray-900 font-medium">{{ clinicInfo.city }}, {{ clinicInfo.province }}</dd>
            </div>
            <div class="sm:col-span-2">
              <dt class="text-gray-500 mb-1">Submitted</dt>
              <dd class="text-gray-900 font-medium">{{ formatDate(clinicInfo.submitted_at) }}</dd>
            </div>
          </dl>
        </div>

        <!-- Dermatologist Credentials Status -->
        <div v-if="authStore.user?.is_also_dermatologist" class="rounded-xl p-6 mb-8" :class="dermStatusStyle.bg">
          <h3 class="font-semibold mb-3 flex items-center" :class="dermStatusStyle.title">
            <svg class="h-5 w-5 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m5.618-4.016A11.955 11.955 0 0112 2.944a11.955 11.955 0 01-8.618 3.04A12.02 12.02 0 003 9c0 5.591 3.824 10.29 9 11.622 5.176-1.332 9-6.03 9-11.622 0-1.042-.133-2.052-.382-3.016z" />
            </svg>
            Dermatologist Credentials
            <span class="ml-2 px-2 py-0.5 text-xs font-medium rounded-full" :class="dermStatusStyle.badge">
              {{ dermStatusLabel }}
            </span>
          </h3>
          <p class="text-sm" :class="dermStatusStyle.text">{{ dermStatusMessage }}</p>

          <!-- Show submitted details if available -->
          <div v-if="dermCredential" class="mt-4 space-y-2 text-sm" :class="dermStatusStyle.text">
            <div v-if="dermCredential.prc_license_number" class="flex justify-between">
              <span class="opacity-70">PRC License #</span>
              <span class="font-medium">{{ dermCredential.prc_license_number }}</span>
            </div>
            <div v-if="dermCredential.specializations?.length" class="flex justify-between">
              <span class="opacity-70">Specializations</span>
              <span class="font-medium text-right">{{ dermCredential.specializations.join(', ') }}</span>
            </div>
            <div v-if="dermCredential.years_of_experience" class="flex justify-between">
              <span class="opacity-70">Experience</span>
              <span class="font-medium">{{ dermCredential.years_of_experience }} years</span>
            </div>
            <div v-if="dermCredential.consultation_fee" class="flex justify-between">
              <span class="opacity-70">Consultation Fee</span>
              <span class="font-medium">PHP {{ Number(dermCredential.consultation_fee).toLocaleString() }}</span>
            </div>
          </div>
        </div>

        <!-- Contact Support -->
        <div class="border-t border-gray-200 pt-6">
          <p class="text-center text-sm text-gray-600 mb-4">
            Have questions or need to update your application?
          </p>
          <div class="flex flex-col sm:flex-row gap-3 justify-center">
            <a 
              :href="`mailto:${supportEmail}`"
              class="inline-flex items-center justify-center px-6 py-3 border border-gray-300 text-sm font-semibold rounded-lg text-gray-700 bg-white hover:bg-gray-50 transition"
            >
              <svg class="h-5 w-5 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M3 8l7.89 5.26a2 2 0 002.22 0L21 8M5 19h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v10a2 2 0 002 2z" />
              </svg>
              Contact Support
            </a>
            <button
              @click="handleLogout"
              class="inline-flex items-center justify-center px-6 py-3 border border-gray-300 text-sm font-semibold rounded-lg text-gray-700 bg-white hover:bg-gray-50 transition"
            >
              <svg class="h-5 w-5 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17 16l4-4m0 0l-4-4m4 4H7m6 4v1a3 3 0 01-3 3H6a3 3 0 01-3-3V7a3 3 0 013-3h4a3 3 0 013 3v1" />
              </svg>
              Logout
            </button>
          </div>
        </div>
      </div>

      <!-- Footer Note -->
      <p class="text-center text-sm text-gray-500 mt-8">
        This page will automatically update once your application is reviewed.
      </p>
    </div>
  </div>
</template>

<script setup>
import { ref, computed, onMounted, onUnmounted } from 'vue'
import { useRouter } from 'vue-router'
import { useAuthStore } from '@/stores/auth'
import api from '@/services/api'

const supportEmail = import.meta.env.VITE_SUPPORT_EMAIL || 'support@dermaapp.com'

const router = useRouter()
const authStore = useAuthStore()

const clinicInfo = ref(null)
const dermCredential = ref(null)

const dermStatus = computed(() => authStore.user?.dermatologist_status || 'none')

const dermStatusLabel = computed(() => {
  const map = { pending: 'Pending', under_review: 'Under Review', approved: 'Approved', rejected: 'Rejected', none: 'Not Submitted' }
  return map[dermStatus.value] || 'Pending'
})

const dermStatusMessage = computed(() => {
  const map = {
    pending: 'Your dermatologist credentials are being reviewed alongside your clinic application.',
    under_review: 'Your dermatologist credentials are being reviewed alongside your clinic application.',
    approved: 'Your dermatologist credentials have been verified. You can conduct consultations once your clinic is approved.',
    rejected: 'Your dermatologist credentials were not approved. You can resubmit after your clinic is set up.',
    none: 'Your dermatologist credentials have not been submitted yet.'
  }
  return map[dermStatus.value] || ''
})

const dermStatusStyle = computed(() => {
  const styles = {
    pending: { bg: 'bg-amber-50 border border-amber-200', title: 'text-amber-900', text: 'text-amber-800', badge: 'bg-amber-200 text-amber-900' },
    under_review: { bg: 'bg-amber-50 border border-amber-200', title: 'text-amber-900', text: 'text-amber-800', badge: 'bg-amber-200 text-amber-900' },
    approved: { bg: 'bg-green-50 border border-green-200', title: 'text-green-900', text: 'text-green-800', badge: 'bg-green-200 text-green-900' },
    rejected: { bg: 'bg-red-50 border border-red-200', title: 'text-red-900', text: 'text-red-800', badge: 'bg-red-200 text-red-900' },
  }
  return styles[dermStatus.value] || styles.pending
})

const formatDate = (dateString) => {
  if (!dateString) return 'Recently'
  return new Date(dateString).toLocaleDateString('en-US', {
    year: 'numeric',
    month: 'long',
    day: 'numeric',
    hour: '2-digit',
    minute: '2-digit'
  })
}

const fetchClinicInfo = async () => {
  try {
    const response = await api.get('/clinic-setup/status')
    if (response.data.success && response.data.data.clinic) {
      clinicInfo.value = {
        name: response.data.data.clinic.name,
        email: response.data.data.clinic.email,
        phone: response.data.data.clinic.phone_number || response.data.data.clinic.phone,
        city: response.data.data.clinic.city,
        province: response.data.data.clinic.province,
        submitted_at: response.data.data.submitted_at
      }
      // Load dermatologist credential info if available
      if (response.data.data.dermatologist_credential) {
        const dc = response.data.data.dermatologist_credential
        dermCredential.value = dc.submission_data || dc
      }
    }
  } catch (error) {
    console.error('Failed to fetch clinic info:', error)
  }
}

const handleLogout = async () => {
  await authStore.logout()
  router.push('/login')
}

let statusInterval = null

onMounted(() => {
  fetchClinicInfo()

  // Poll for status updates every 30 seconds
  statusInterval = setInterval(async () => {
    try {
      const response = await api.get('/clinic-setup/status')
      const status = response.data.data.status

      // If status changed to approved, refresh page to trigger redirect
      if (status === 'approved') {
        window.location.reload()
      }
    } catch (error) {
      console.error('Status check failed:', error)
    }
  }, 30000)
})

onUnmounted(() => {
  if (statusInterval) clearInterval(statusInterval)
})
</script>
