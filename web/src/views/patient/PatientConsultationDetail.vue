<template>
  <div class="pb-20 lg:pb-0">
    <!-- Loading State -->
    <div v-if="loading" class="flex items-center justify-center py-16">
      <div class="animate-spin rounded-full h-10 w-10 border-b-2 border-blue-600"></div>
    </div>

    <!-- Error State -->
    <div v-else-if="error" class="bg-red-50 border border-red-200 rounded-xl p-6 text-center">
      <p class="text-red-600">{{ error }}</p>
      <button @click="loadConsultation" class="mt-4 text-blue-600 hover:underline">Try again</button>
    </div>

    <!-- Content -->
    <div v-else-if="consultation" class="max-w-3xl mx-auto">
      <!-- Back Button -->
      <button @click="$router.back()" class="flex items-center text-gray-600 hover:text-gray-900 mb-6">
        <svg class="h-5 w-5 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 19l-7-7 7-7" />
        </svg>
        Back
      </button>

      <!-- Status Banner -->
      <div
        :class="[
          'rounded-xl p-4 mb-6 flex items-center gap-3',
          getStatusBannerStyles(consultation.status)
        ]"
      >
        <component :is="getStatusIcon(consultation.status)" class="h-6 w-6" />
        <div>
          <p class="font-semibold">{{ getStatusTitle(consultation.status) }}</p>
          <p class="text-sm opacity-80">{{ getStatusDescription(consultation.status) }}</p>
        </div>
      </div>

      <!-- Dermatologist Info -->
      <div class="bg-white border border-gray-200 rounded-xl p-6 mb-6">
        <h2 class="text-lg font-semibold text-gray-900 mb-4">Dermatologist</h2>
        
        <div v-if="consultation.dermatologist" class="flex items-center gap-4">
          <div class="h-14 w-14 rounded-full bg-gradient-to-br from-blue-500 to-blue-600 flex items-center justify-center flex-shrink-0">
            <span class="text-white font-bold text-lg">{{ getInitials(consultation.dermatologist.name) }}</span>
          </div>
          <div class="flex-1">
            <h3 class="font-semibold text-gray-900">{{ consultation.dermatologist.name.startsWith('Dr.') ? consultation.dermatologist.name : 'Dr. ' + consultation.dermatologist.name }}</h3>
            <p class="text-sm text-gray-500">{{ consultation.dermatologist.specializations?.join(', ') || 'Dermatologist' }}</p>
            <div class="flex items-center mt-1">
              <svg class="h-4 w-4 text-yellow-400 fill-current" viewBox="0 0 20 20">
                <path d="M10 15l-5.878 3.09 1.123-6.545L.489 6.91l6.572-.955L10 0l2.939 5.955 6.572.955-4.756 4.635 1.123 6.545z"/>
              </svg>
              <span class="ml-1 text-sm text-gray-600">{{ consultation.dermatologist.rating?.toFixed(1) || '5.0' }}</span>
            </div>
          </div>
          <router-link
            v-if="consultation.status === 'in_progress'"
            :to="`/my-consultations/${consultation.id}/chat`"
            class="px-4 py-2 bg-blue-600 text-white font-medium rounded-xl hover:bg-blue-700"
          >
            Open Chat
          </router-link>
          <router-link
            v-else-if="consultation.status === 'assigned' && !consultation.is_paid"
            :to="`/my-consultations/${consultation.id}/payment`"
            class="px-4 py-2 bg-amber-500 text-white font-medium rounded-xl hover:bg-amber-600"
          >
            Pay Now
          </router-link>
        </div>

        <div v-else class="text-center py-4">
          <svg class="h-12 w-12 mx-auto text-gray-300 mb-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M16 7a4 4 0 11-8 0 4 4 0 018 0zM12 14a7 7 0 00-7 7h14a7 7 0 00-7-7z" />
          </svg>
          <p class="text-gray-500">A dermatologist will be assigned to you soon</p>
        </div>
      </div>

      <!-- Consultation Details -->
      <div class="bg-white border border-gray-200 rounded-xl p-6 mb-6">
        <h2 class="text-lg font-semibold text-gray-900 mb-4">Consultation Details</h2>
        
        <div class="space-y-4">
          <div>
            <p class="text-sm text-gray-500 mb-1">Chief Complaint</p>
            <p class="text-gray-900">{{ consultation.chief_complaint }}</p>
          </div>

          <div v-if="consultation.duration">
            <p class="text-sm text-gray-500 mb-1">Duration of Condition</p>
            <p class="text-gray-900">{{ formatDuration(consultation.duration) }}</p>
          </div>

          <div class="flex gap-8">
            <div>
              <p class="text-sm text-gray-500 mb-1">Created</p>
              <p class="text-gray-900">{{ formatDate(consultation.created_at) }}</p>
            </div>
            <div v-if="consultation.completed_at">
              <p class="text-sm text-gray-500 mb-1">Completed</p>
              <p class="text-gray-900">{{ formatDate(consultation.completed_at) }}</p>
            </div>
          </div>

          <div v-if="consultation.fee">
            <p class="text-sm text-gray-500 mb-1">Consultation Fee</p>
            <div class="flex items-center gap-3">
              <p class="text-gray-900 font-semibold">₱{{ formatPrice(consultation.fee) }}</p>
              <span
                v-if="consultation.is_paid"
                class="px-2 py-0.5 text-xs font-medium bg-green-100 text-green-700 rounded-full"
              >
                Paid
              </span>
              <span
                v-else-if="consultation.status === 'assigned'"
                class="px-2 py-0.5 text-xs font-medium bg-orange-100 text-orange-700 rounded-full"
              >
                Unpaid
              </span>
            </div>
          </div>
        </div>
      </div>

      <!-- Attached Photos -->
      <div v-if="consultation.photos?.length" class="bg-white border border-gray-200 rounded-xl p-6 mb-6">
        <h2 class="text-lg font-semibold text-gray-900 mb-4">Attached Photos</h2>
        <div class="grid grid-cols-3 gap-4">
          <div
            v-for="(photo, index) in consultation.photos"
            :key="index"
            class="aspect-square rounded-xl overflow-hidden cursor-pointer hover:opacity-80 transition-opacity"
            @click="openImage(photo)"
          >
            <img :src="photo" alt="Consultation photo" class="w-full h-full object-cover" />
          </div>
        </div>
      </div>

      <!-- Medical History -->
      <div v-if="consultation.allergies || consultation.medications || consultation.previous_treatments" class="bg-white border border-gray-200 rounded-xl p-6 mb-6">
        <h2 class="text-lg font-semibold text-gray-900 mb-4">Medical History</h2>
        
        <div class="space-y-4">
          <div v-if="consultation.allergies">
            <p class="text-sm text-gray-500 mb-1">Allergies</p>
            <p class="text-gray-900">{{ consultation.allergies }}</p>
          </div>
          <div v-if="consultation.medications">
            <p class="text-sm text-gray-500 mb-1">Current Medications</p>
            <p class="text-gray-900">{{ consultation.medications }}</p>
          </div>
          <div v-if="consultation.previous_treatments">
            <p class="text-sm text-gray-500 mb-1">Previous Treatments</p>
            <p class="text-gray-900">{{ consultation.previous_treatments }}</p>
          </div>
        </div>
      </div>

      <!-- Diagnosis Link -->
      <div v-if="consultation.has_diagnosis" class="bg-green-50 border border-green-200 rounded-xl p-6 mb-6">
        <div class="flex items-center justify-between">
          <div class="flex items-center gap-3">
            <svg class="h-8 w-8 text-green-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z" />
            </svg>
            <div>
              <p class="font-semibold text-green-800">Diagnosis Available</p>
              <p class="text-sm text-green-600">Your dermatologist has provided a diagnosis</p>
            </div>
          </div>
          <router-link
            :to="`/my-consultations/${consultation.id}/diagnosis`"
            class="px-4 py-2 bg-green-600 text-white font-medium rounded-xl hover:bg-green-700"
          >
            View Diagnosis
          </router-link>
        </div>
      </div>

      <!-- Review Section (completed, not yet reviewed) -->
      <div v-if="consultation.status === 'completed' && !consultation.rating" class="bg-white border border-gray-200 rounded-xl p-6 mb-6">
        <h2 class="text-lg font-semibold text-gray-900 mb-2">Rate Your Consultation</h2>
        <p class="text-sm text-gray-500 mb-4">How was your experience with {{ consultation.dermatologist?.name ? (consultation.dermatologist.name.startsWith('Dr.') ? consultation.dermatologist.name : 'Dr. ' + consultation.dermatologist.name) : 'your dermatologist' }}?</p>

        <div class="flex gap-1 mb-4">
          <button v-for="star in 5" :key="star" type="button" @click="reviewRating = star" class="p-1 transition-transform hover:scale-110">
            <svg class="h-8 w-8" :class="star <= reviewRating ? 'text-yellow-400' : 'text-gray-300'" fill="currentColor" viewBox="0 0 20 20">
              <path d="M10 15l-5.878 3.09 1.123-6.545L.489 6.91l6.572-.955L10 0l2.939 5.955 6.572.955-4.756 4.635 1.123 6.545z"/>
            </svg>
          </button>
        </div>

        <textarea v-model="reviewText" rows="3" class="w-full px-4 py-3 border border-gray-300 rounded-xl focus:ring-2 focus:ring-blue-500 focus:border-blue-500 resize-none mb-4" placeholder="Write a review (optional)..." maxlength="1000"></textarea>

        <button @click="submitReview" :disabled="!reviewRating || submittingReview" class="px-6 py-2.5 bg-blue-600 text-white font-medium rounded-xl hover:bg-blue-700 disabled:opacity-50 disabled:cursor-not-allowed">
          {{ submittingReview ? 'Submitting...' : 'Submit Review' }}
        </button>
      </div>

      <!-- Review Already Submitted -->
      <div v-else-if="consultation.status === 'completed' && consultation.rating" class="bg-white border border-gray-200 rounded-xl p-6 mb-6">
        <h2 class="text-lg font-semibold text-gray-900 mb-2">Your Review</h2>
        <div class="flex gap-0.5 mb-2">
          <svg v-for="star in 5" :key="star" class="h-5 w-5" :class="star <= consultation.rating ? 'text-yellow-400' : 'text-gray-300'" fill="currentColor" viewBox="0 0 20 20">
            <path d="M10 15l-5.878 3.09 1.123-6.545L.489 6.91l6.572-.955L10 0l2.939 5.955 6.572.955-4.756 4.635 1.123 6.545z"/>
          </svg>
        </div>
        <p v-if="consultation.review" class="text-gray-700 text-sm">{{ consultation.review }}</p>
        <p class="text-xs text-gray-400 mt-2">Submitted {{ formatDate(consultation.reviewed_at) }}</p>
      </div>

      <!-- Action Buttons -->
      <div class="flex flex-col sm:flex-row gap-3">
        <!-- Pay Now (assigned, not paid) -->
        <router-link
          v-if="consultation.status === 'assigned' && !consultation.is_paid"
          :to="`/my-consultations/${consultation.id}/payment`"
          class="flex-1 flex items-center justify-center px-6 py-3 bg-amber-500 text-white font-semibold rounded-xl hover:bg-amber-600"
        >
          <svg class="h-5 w-5 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8c-1.657 0-3 .895-3 2s1.343 2 3 2 3 .895 3 2-1.343 2-3 2m0-8c1.11 0 2.08.402 2.599 1M12 8V7m0 1v8m0 0v1m0-1c-1.11 0-2.08-.402-2.599-1M21 12a9 9 0 11-18 0 9 9 0 0118 0z" />
          </svg>
          Pay Now to Start Chat
        </router-link>

        <!-- Scheduled Waiting (in_progress but chat not yet open) -->
        <div
          v-if="consultation.status === 'in_progress' && consultation.is_scheduled_waiting"
          class="flex-1 flex items-center justify-center px-6 py-3 bg-blue-100 text-blue-700 font-semibold rounded-xl cursor-default"
        >
          <svg class="h-5 w-5 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8v4l3 3m6-3a9 9 0 11-18 0 9 9 0 0118 0z" />
          </svg>
          Chat Opens {{ formatScheduledTime(consultation.scheduled_at) }}
        </div>

        <!-- Continue Chat (in_progress and chat is open) -->
        <router-link
          v-else-if="consultation.status === 'in_progress'"
          :to="`/my-consultations/${consultation.id}/chat`"
          class="flex-1 flex items-center justify-center px-6 py-3 bg-blue-600 text-white font-semibold rounded-xl hover:bg-blue-700"
        >
          <svg class="h-5 w-5 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M8 10h.01M12 10h.01M16 10h.01M9 16H5a2 2 0 01-2-2V6a2 2 0 012-2h14a2 2 0 012 2v8a2 2 0 01-2 2h-5l-5 5v-5z" />
          </svg>
          Continue Chat
        </router-link>

        <button
          v-if="consultation.status === 'pending' || (consultation.status === 'assigned' && !consultation.is_paid)"
          @click="showCancelModal = true"
          :disabled="cancelling"
          class="flex-1 flex items-center justify-center px-6 py-3 bg-red-100 text-red-700 font-semibold rounded-xl hover:bg-red-200"
        >
          {{ cancelling ? 'Cancelling...' : 'Cancel Consultation' }}
        </button>
      </div>
    </div>

    <!-- Cancel Reason Modal -->
    <div
      v-if="showCancelModal"
      class="fixed inset-0 bg-black/50 z-50 flex items-center justify-center p-4"
      @click.self="showCancelModal = false"
    >
      <div class="bg-white rounded-xl shadow-xl w-full max-w-md p-6">
        <h3 class="text-lg font-semibold text-gray-900 mb-2">Cancel Consultation</h3>
        <p class="text-sm text-gray-500 mb-2">Please let us know why you're cancelling this consultation.</p>
        <div v-if="consultation.is_paid" class="bg-amber-50 border border-amber-200 rounded-lg p-3 mb-4">
          <p class="text-sm text-amber-800 font-medium">Please note: Your payment is non-refundable.</p>
        </div>
        <p v-else class="text-sm text-gray-500 mb-4">If you have already paid, please note that your payment is non-refundable.</p>
        
        <textarea
          v-model="cancelReason"
          rows="3"
          placeholder="Enter your reason for cancellation..."
          class="w-full border border-gray-300 rounded-lg px-4 py-3 text-gray-900 placeholder-gray-400 focus:ring-2 focus:ring-red-500 focus:border-transparent resize-none"
        ></textarea>
        <p v-if="cancelError" class="text-sm text-red-600 mt-1">{{ cancelError }}</p>
        
        <div class="flex gap-3 mt-4">
          <button
            @click="showCancelModal = false; cancelReason = ''; cancelError = ''"
            class="flex-1 px-4 py-2.5 border border-gray-300 text-gray-700 font-medium rounded-lg hover:bg-gray-50"
          >
            Keep Consultation
          </button>
          <button
            @click="cancelConsultation"
            :disabled="cancelling"
            class="flex-1 px-4 py-2.5 bg-red-600 text-white font-medium rounded-lg hover:bg-red-700 disabled:opacity-50"
          >
            {{ cancelling ? 'Cancelling...' : 'Confirm Cancel' }}
          </button>
        </div>
      </div>
    </div>

    <!-- Image Modal -->
    <div
      v-if="selectedImage"
      class="fixed inset-0 bg-black/90 z-50 flex items-center justify-center p-4"
      @click="selectedImage = null"
    >
      <button class="absolute top-4 right-4 p-2 text-white hover:bg-white/20 rounded-lg">
        <svg class="h-6 w-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12" />
        </svg>
      </button>
      <img :src="selectedImage" alt="Full size" class="max-w-full max-h-full object-contain" />
    </div>
  </div>
</template>

<script setup>
import { ref, onMounted, h } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import api from '@/services/api'
import { useToast } from '@/composables/useToast'

const route = useRoute()
const router = useRouter()
const toast = useToast()

const consultation = ref(null)
const loading = ref(true)
const error = ref(null)
const selectedImage = ref(null)
const cancelling = ref(false)
const showCancelModal = ref(false)
const cancelReason = ref('')
const cancelError = ref('')
const reviewRating = ref(0)
const reviewText = ref('')
const submittingReview = ref(false)

function getInitials(name) {
  return name?.split(' ').map(n => n[0]).join('').toUpperCase().slice(0, 2) || 'DR'
}

function formatPrice(price) {
  return Number(price || 0).toLocaleString('en-PH', { minimumFractionDigits: 2 })
}

function formatDate(dateStr) {
  return new Date(dateStr).toLocaleDateString('en-PH', {
    year: 'numeric',
    month: 'long',
    day: 'numeric',
    hour: '2-digit',
    minute: '2-digit',
    timeZone: 'Asia/Manila'
  })
}

function formatScheduledTime(dateStr) {
  if (!dateStr) return ''
  const d = new Date(dateStr)
  return d.toLocaleDateString('en-PH', { month: 'short', day: 'numeric', timeZone: 'Asia/Manila' })
    + ' at ' + d.toLocaleTimeString('en-PH', { hour: '2-digit', minute: '2-digit', timeZone: 'Asia/Manila' })
}

function formatDuration(duration) {
  const map = {
    less_than_week: 'Less than a week',
    '1_2_weeks': '1-2 weeks',
    '1_month': 'About a month',
    '1_3_months': '1-3 months',
    '3_6_months': '3-6 months',
    more_than_6_months: 'More than 6 months'
  }
  return map[duration] || duration
}

function getStatusBannerStyles(status) {
  const styles = {
    pending: 'bg-yellow-50 border border-yellow-200 text-yellow-800',
    assigned: 'bg-amber-50 border border-amber-200 text-amber-800',
    in_progress: 'bg-purple-50 border border-purple-200 text-purple-800',
    completed: 'bg-green-50 border border-green-200 text-green-800',
    cancelled: 'bg-red-50 border border-red-200 text-red-800'
  }
  return styles[status] || 'bg-gray-50 border border-gray-200 text-gray-800'
}

function getStatusIcon(status) {
  const icons = {
    pending: {
      render() {
        return h('svg', { fill: 'none', stroke: 'currentColor', viewBox: '0 0 24 24' }, [
          h('path', { 'stroke-linecap': 'round', 'stroke-linejoin': 'round', 'stroke-width': 2, d: 'M12 8v4l3 3m6-3a9 9 0 11-18 0 9 9 0 0118 0z' })
        ])
      }
    },
    assigned: {
      render() {
        return h('svg', { fill: 'none', stroke: 'currentColor', viewBox: '0 0 24 24' }, [
          h('path', { 'stroke-linecap': 'round', 'stroke-linejoin': 'round', 'stroke-width': 2, d: 'M12 8c-1.657 0-3 .895-3 2s1.343 2 3 2 3 .895 3 2-1.343 2-3 2m0-8c1.11 0 2.08.402 2.599 1M12 8V7m0 1v8m0 0v1m0-1c-1.11 0-2.08-.402-2.599-1M21 12a9 9 0 11-18 0 9 9 0 0118 0z' })
        ])
      }
    },
    in_progress: {
      render() {
        return h('svg', { fill: 'none', stroke: 'currentColor', viewBox: '0 0 24 24' }, [
          h('path', { 'stroke-linecap': 'round', 'stroke-linejoin': 'round', 'stroke-width': 2, d: 'M8 10h.01M12 10h.01M16 10h.01M9 16H5a2 2 0 01-2-2V6a2 2 0 012-2h14a2 2 0 012 2v8a2 2 0 01-2 2h-5l-5 5v-5z' })
        ])
      }
    },
    completed: {
      render() {
        return h('svg', { fill: 'none', stroke: 'currentColor', viewBox: '0 0 24 24' }, [
          h('path', { 'stroke-linecap': 'round', 'stroke-linejoin': 'round', 'stroke-width': 2, d: 'M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z' })
        ])
      }
    },
    cancelled: {
      render() {
        return h('svg', { fill: 'none', stroke: 'currentColor', viewBox: '0 0 24 24' }, [
          h('path', { 'stroke-linecap': 'round', 'stroke-linejoin': 'round', 'stroke-width': 2, d: 'M6 18L18 6M6 6l12 12' })
        ])
      }
    }
  }
  return icons[status] || icons.pending
}

function getStatusTitle(status) {
  if (status === 'pending' && consultation.value?.dermatologist) {
    return 'Awaiting Confirmation'
  }
  if (status === 'in_progress' && consultation.value?.is_scheduled_waiting) {
    return 'Consultation Scheduled'
  }
  const titles = {
    pending: 'Awaiting Dermatologist',
    assigned: 'Awaiting Your Payment',
    in_progress: 'Consultation In Progress',
    completed: 'Consultation Completed',
    cancelled: 'Consultation Cancelled'
  }
  return titles[status] || 'Unknown Status'
}

function getStatusDescription(status) {
  if (status === 'pending' && consultation.value?.dermatologist) {
    const dermaName = consultation.value.dermatologist.name
    const displayName = dermaName.startsWith('Dr.') ? dermaName : `Dr. ${dermaName}`
    return `Your consultation request has been sent to ${displayName}. Waiting for confirmation.`
  }
  if (status === 'in_progress' && consultation.value?.is_scheduled_waiting) {
    const d = new Date(consultation.value.scheduled_at)
    return 'Payment confirmed. Your consultation will begin on '
      + d.toLocaleDateString('en-PH', { weekday: 'long', month: 'long', day: 'numeric', timeZone: 'Asia/Manila' })
      + ' at ' + d.toLocaleTimeString('en-PH', { hour: '2-digit', minute: '2-digit', timeZone: 'Asia/Manila' }) + '.'
  }
  const descriptions = {
    pending: 'Your consultation request has been received. A dermatologist will be assigned shortly.',
    assigned: 'Your dermatologist has accepted. Please complete payment to start the conversation.',
    in_progress: 'Your consultation is active. You can chat with your dermatologist.',
    completed: 'This consultation has been completed. View your diagnosis for details.',
    cancelled: 'This consultation has been cancelled.'
  }
  return descriptions[status] || ''
}

async function submitReview() {
  if (!reviewRating.value) return
  submittingReview.value = true
  try {
    const response = await api.post(`/consultations/${route.params.id}/rate`, {
      rating: reviewRating.value,
      review: reviewText.value || null
    })
    if (response.data.success) {
      await loadConsultation()
    }
  } catch (err) {
    toast.error(err.response?.data?.message || 'Failed to submit review')
  } finally {
    submittingReview.value = false
  }
}

function openImage(url) {
  selectedImage.value = url
}

async function loadConsultation() {
  try {
    loading.value = true
    error.value = null
    const response = await api.get(`/patient/consultations/${route.params.id}`)
    if (response.data.success) {
      consultation.value = response.data.data
    } else {
      error.value = response.data.message || 'Failed to load consultation'
    }
  } catch (err) {
    error.value = err.response?.data?.message || err.message || 'Failed to load consultation'
  } finally {
    loading.value = false
  }
}

async function cancelConsultation() {
  if (!cancelReason.value.trim()) {
    cancelError.value = 'Please provide a reason for cancellation.'
    return
  }
  cancelError.value = ''
  
  try {
    cancelling.value = true
    const response = await api.post(`/patient/consultations/${route.params.id}/cancel`, {
      reason: cancelReason.value.trim()
    })
    if (response.data.success) {
      consultation.value.status = 'cancelled'
      showCancelModal.value = false
      cancelReason.value = ''
    }
  } catch (err) {
    cancelError.value = err.response?.data?.message || 'Failed to cancel consultation'
  } finally {
    cancelling.value = false
  }
}

onMounted(() => {
  loadConsultation()
})
</script>
