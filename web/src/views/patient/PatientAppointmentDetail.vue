<template>
  <div class="pb-20 lg:pb-0">
    <!-- Loading State -->
    <div v-if="loading" class="flex items-center justify-center py-16">
      <div class="animate-spin rounded-full h-10 w-10 border-b-2 border-blue-600"></div>
    </div>

    <!-- Error State -->
    <div v-else-if="error" class="bg-red-50 border border-red-200 rounded-xl p-6 text-center">
      <p class="text-red-600">{{ error }}</p>
      <button @click="loadAppointment" class="mt-4 text-blue-600 hover:underline">Try again</button>
    </div>

    <!-- Content -->
    <div v-else-if="appointment" class="max-w-3xl mx-auto">
      <!-- Back Button -->
      <button @click="$router.back()" class="flex items-center text-gray-600 hover:text-gray-900 mb-6">
        <svg class="h-5 w-5 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 19l-7-7 7-7" />
        </svg>
        Back to Appointments
      </button>

      <!-- Status Banner -->
      <div
        :class="[
          'rounded-xl p-4 mb-6',
          getStatusBannerStyles(appointment.status)
        ]"
      >
        <div class="flex items-center justify-between">
          <div class="flex items-center gap-3">
            <div class="h-10 w-10 rounded-full bg-white/20 flex items-center justify-center">
              <svg v-if="appointment.status === 'confirmed'" class="h-6 w-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7" />
              </svg>
              <svg v-else-if="appointment.status === 'pending'" class="h-6 w-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8v4l3 3m6-3a9 9 0 11-18 0 9 9 0 0118 0z" />
              </svg>
              <svg v-else-if="appointment.status === 'completed'" class="h-6 w-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z" />
              </svg>
              <svg v-else class="h-6 w-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12" />
              </svg>
            </div>
            <div>
              <p class="font-semibold">{{ formatStatus(appointment.status) }}</p>
              <p class="text-sm opacity-80">{{ getStatusDescription(appointment.status) }}</p>
            </div>
          </div>
          
          <!-- QR Code Button for Confirmed Appointments -->
          <button
            v-if="appointment.status === 'confirmed' && appointment.qr_code_url"
            @click="showQRCode = true"
            class="px-3 py-2 bg-white/20 rounded-lg font-medium hover:bg-white/30"
          >
            Show QR
          </button>
        </div>
      </div>

      <!-- Date & Time Card -->
      <div class="bg-gradient-to-r from-blue-500 to-blue-600 rounded-xl p-6 text-white mb-6">
        <p class="text-sm opacity-80 mb-1">Appointment Date & Time</p>
        <div class="flex items-center gap-4">
          <div>
            <p class="text-3xl font-bold">{{ formatDateShort(appointment.appointment_date) }}</p>
            <p class="text-lg">{{ formatFullDate(appointment.appointment_date) }}</p>
          </div>
          <div class="h-12 w-px bg-white/30"></div>
          <div>
            <p class="text-3xl font-bold">{{ formatTime(appointment.appointment_time) }}</p>
            <p class="text-sm opacity-80">{{ appointment.service?.duration_minutes ? appointment.service.duration_minutes + ' minutes' : '' }}</p>
          </div>
        </div>
      </div>

      <!-- Service Details -->
      <div class="bg-white border border-gray-200 rounded-xl p-6 mb-6">
        <h2 class="text-lg font-semibold text-gray-900 mb-4">Service Details</h2>
        
        <div class="flex items-start gap-4">
          <div class="h-16 w-16 rounded-lg bg-gray-100 overflow-hidden flex-shrink-0">
            <img
              v-if="appointment.service?.image_url"
              :src="appointment.service.image_url"
              :alt="appointment.service.name"
              class="w-full h-full object-cover"
            />
            <div v-else class="w-full h-full flex items-center justify-center">
              <svg class="h-8 w-8 text-gray-300" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="1.5" d="M19.428 15.428a2 2 0 00-1.022-.547l-2.387-.477a6 6 0 00-3.86.517l-.318.158a6 6 0 01-3.86.517L6.05 15.21a2 2 0 00-1.806.547M8 4h8l-1 1v5.172a2 2 0 00.586 1.414l5 5c1.26 1.26.367 3.414-1.415 3.414H4.828c-1.782 0-2.674-2.154-1.414-3.414l5-5A2 2 0 009 10.172V5L8 4z" />
              </svg>
            </div>
          </div>
          <div class="flex-1">
            <h3 class="font-semibold text-gray-900">{{ appointment.service?.name }}</h3>
            <p v-if="appointment.service?.category" class="text-sm text-gray-500">{{ appointment.service.category }}</p>
            <p class="text-blue-600 font-semibold mt-1">₱{{ formatPrice(appointment.service?.price) }}</p>
          </div>
        </div>

        <div v-if="appointment.service?.description" class="mt-4 pt-4 border-t border-gray-100">
          <p class="text-sm text-gray-600">{{ appointment.service.description }}</p>
        </div>
      </div>

      <!-- Clinic Details -->
      <div class="bg-white border border-gray-200 rounded-xl p-6 mb-6">
        <h2 class="text-lg font-semibold text-gray-900 mb-4">Clinic Location</h2>
        
        <div class="space-y-3">
          <div class="flex items-start gap-3">
            <svg class="h-5 w-5 text-gray-400 mt-0.5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 21V5a2 2 0 00-2-2H7a2 2 0 00-2 2v16m14 0h2m-2 0h-5m-9 0H3m2 0h5M9 7h1m-1 4h1m4-4h1m-1 4h1m-5 10v-5a1 1 0 011-1h2a1 1 0 011 1v5m-4 0h4" />
            </svg>
            <div>
              <p class="font-medium text-gray-900">{{ appointment.clinic?.name }}</p>
              <p v-if="appointment.clinic?.address" class="text-sm text-gray-500">{{ appointment.clinic.address }}</p>
            </div>
          </div>

          <div v-if="appointment.clinic?.phone" class="flex items-center gap-3">
            <svg class="h-5 w-5 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M3 5a2 2 0 012-2h3.28a1 1 0 01.948.684l1.498 4.493a1 1 0 01-.502 1.21l-2.257 1.13a11.042 11.042 0 005.516 5.516l1.13-2.257a1 1 0 011.21-.502l4.493 1.498a1 1 0 01.684.949V19a2 2 0 01-2 2h-1C9.716 21 3 14.284 3 6V5z" />
            </svg>
            <a :href="`tel:${appointment.clinic.phone}`" class="text-blue-600">{{ appointment.clinic.phone }}</a>
          </div>
        </div>

        <a
          v-if="appointment.clinic?.google_maps_url"
          :href="appointment.clinic.google_maps_url"
          target="_blank"
          class="mt-4 flex items-center justify-center gap-2 px-4 py-2 border border-gray-300 rounded-xl text-gray-700 hover:bg-gray-50"
        >
          <svg class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17.657 16.657L13.414 20.9a1.998 1.998 0 01-2.827 0l-4.244-4.243a8 8 0 1111.314 0z" />
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 11a3 3 0 11-6 0 3 3 0 016 0z" />
          </svg>
          View on Map
        </a>
      </div>

      <!-- Notes -->
      <div v-if="appointment.notes" class="bg-white border border-gray-200 rounded-xl p-6 mb-6">
        <h2 class="text-lg font-semibold text-gray-900 mb-3">Notes</h2>
        <p class="text-gray-600">{{ appointment.notes }}</p>
      </div>

      <!-- Payment Info -->
      <div class="bg-white border border-gray-200 rounded-xl p-6 mb-6">
        <h2 class="text-lg font-semibold text-gray-900 mb-4">Payment</h2>
        
        <div class="flex justify-between items-center mb-2">
          <span class="text-gray-600">Service Fee</span>
          <span class="font-medium">₱{{ formatPrice(appointment.service?.price) }}</span>
        </div>
        <div class="flex justify-between items-center pt-3 border-t border-gray-100">
          <span class="font-semibold text-gray-900">Total</span>
          <span class="text-xl font-bold text-blue-600">₱{{ formatPrice(appointment.total_amount || appointment.service?.price) }}</span>
        </div>
        
        <div class="mt-4 flex items-center gap-2">
          <span class="text-sm text-gray-500">Payment Status:</span>
          <span
            :class="[
              'px-2 py-1 text-xs font-medium rounded-full',
              appointment.payment_status === 'paid' ? 'bg-green-100 text-green-700'
                : appointment.payment_status === 'partially_paid' ? 'bg-blue-100 text-blue-700'
                : 'bg-yellow-100 text-yellow-700'
            ]"
          >
            {{ appointment.payment_status === 'paid' ? 'Paid'
              : appointment.payment_status === 'partially_paid' ? 'Downpayment Paid'
              : (appointment.payment_method === 'cash' ? 'Pay at Clinic' : 'Unpaid') }}
          </span>
          <span v-if="appointment.payment_method && appointment.payment_method !== 'cash'" class="text-xs text-gray-400 capitalize">via {{ appointment.payment_method }}</span>
        </div>
        <div v-if="appointment.payment_reference && appointment.payment_status === 'paid'" class="mt-1 text-xs text-gray-400">
          Ref: {{ appointment.payment_reference }}
        </div>
        <div v-if="appointment.payment_status === 'partially_paid'" class="mt-1 text-xs text-gray-500">
          Paid ₱{{ formatPrice(appointment.amount_paid) }} of ₱{{ formatPrice(appointment.total_amount) }} — remaining balance is payable at the clinic.
        </div>
        <!-- Pay Now button for unpaid online appointments -->
        <div v-if="appointment.payment_status !== 'paid' && appointment.status !== 'cancelled' && appointment.status !== 'completed'" class="mt-3">
          <router-link :to="`/my-appointments/${appointment.id}/payment`" class="inline-flex items-center px-4 py-2 bg-blue-600 text-white text-sm font-medium rounded-lg hover:bg-blue-700 transition-colors">
            Pay Now
          </router-link>
        </div>
      </div>

      <!-- Review Section (completed, not yet reviewed) -->
      <div v-if="appointment.status === 'completed' && !appointment.rating" class="bg-white border border-gray-200 rounded-xl p-6 mb-6">
        <h2 class="text-lg font-semibold text-gray-900 mb-2">Rate Your Appointment</h2>
        <p class="text-sm text-gray-500 mb-4">How was your experience?</p>
        <div class="flex gap-1 mb-4">
          <button v-for="star in 5" :key="star" type="button" @click="reviewRating = star" class="p-1 transition-transform hover:scale-110">
            <svg class="h-8 w-8" :class="star <= reviewRating ? 'text-yellow-400' : 'text-gray-300'" fill="currentColor" viewBox="0 0 20 20">
              <path d="M10 15l-5.878 3.09 1.123-6.545L.489 6.91l6.572-.955L10 0l2.939 5.955 6.572.955-4.756 4.635 1.123 6.545z"/>
            </svg>
          </button>
        </div>
        <textarea v-model="reviewText" rows="3" class="w-full px-4 py-3 border border-gray-300 rounded-xl focus:ring-2 focus:ring-blue-500 focus:border-blue-500 resize-none mb-4" placeholder="Write a review (optional)..." maxlength="1000"></textarea>
        <button @click="submitAppointmentReview" :disabled="!reviewRating || submittingReview" class="px-6 py-2.5 bg-blue-600 text-white font-medium rounded-xl hover:bg-blue-700 disabled:opacity-50">
          {{ submittingReview ? 'Submitting...' : 'Submit Review' }}
        </button>
      </div>

      <!-- Review Already Submitted -->
      <div v-else-if="appointment.status === 'completed' && appointment.rating" class="bg-white border border-gray-200 rounded-xl p-6 mb-6">
        <h2 class="text-lg font-semibold text-gray-900 mb-2">Your Review</h2>
        <div class="flex gap-0.5 mb-2">
          <svg v-for="star in 5" :key="star" class="h-5 w-5" :class="star <= appointment.rating ? 'text-yellow-400' : 'text-gray-300'" fill="currentColor" viewBox="0 0 20 20">
            <path d="M10 15l-5.878 3.09 1.123-6.545L.489 6.91l6.572-.955L10 0l2.939 5.955 6.572.955-4.756 4.635 1.123 6.545z"/>
          </svg>
        </div>
        <p v-if="appointment.review" class="text-gray-700 text-sm">{{ appointment.review }}</p>
      </div>

      <!-- Action Buttons -->
      <div v-if="canModify" class="flex flex-col sm:flex-row gap-3">
        <button
          v-if="appointment.status === 'pending'"
          @click="showCancelConfirm = true"
          :disabled="cancelling"
          class="flex-1 flex items-center justify-center px-6 py-3 border-2 border-red-500 text-red-500 font-semibold rounded-xl hover:bg-red-50"
        >
          {{ cancelling ? 'Cancelling...' : 'Cancel Appointment' }}
        </button>
        <router-link
          v-if="appointment.status === 'pending'"
          :to="`/my-appointments/${appointment.id}/reschedule`"
          class="flex-1 flex items-center justify-center px-6 py-3 bg-blue-600 text-white font-semibold rounded-xl hover:bg-blue-700"
        >
          Reschedule
        </router-link>
      </div>
    </div>

    <!-- QR Code Modal -->
    <div
      v-if="showQRCode"
      class="fixed inset-0 bg-black/50 z-50 flex items-center justify-center p-4"
      @click="showQRCode = false"
    >
      <div class="bg-white rounded-2xl p-6 max-w-sm w-full" @click.stop>
        <div class="text-center">
          <h3 class="text-lg font-semibold text-gray-900 mb-4">Check-in QR Code</h3>
          <div class="bg-white border border-gray-200 rounded-xl p-4 mb-4 inline-block">
            <img v-if="appointment?.qr_code_url" :src="appointment.qr_code_url" alt="QR Code" class="w-48 h-48" />
            <!-- Fallback QR placeholder -->
            <div v-else class="w-48 h-48 flex items-center justify-center bg-gray-100 rounded-lg">
              <p class="text-gray-500 text-sm">QR Code</p>
            </div>
          </div>
          <p class="text-sm text-gray-500 mb-2">
            <strong>Booking #{{ appointment?.booking_number || appointment?.id }}</strong>
          </p>
          <p class="text-sm text-gray-500 mb-4">
            Show this code at the clinic for check-in
          </p>
          <button
            @click="showQRCode = false"
            class="w-full px-4 py-2.5 bg-gray-100 text-gray-700 font-medium rounded-xl hover:bg-gray-200"
          >
            Close
          </button>
        </div>
      </div>
    </div>

    <!-- Cancel Confirmation Modal -->
    <div v-if="showCancelConfirm" class="fixed inset-0 z-50 flex items-center justify-center">
      <div class="absolute inset-0 bg-black/50" @click="showCancelConfirm = false"></div>
      <div class="relative bg-white rounded-xl p-6 w-full max-w-sm shadow-xl">
        <p class="text-gray-800 mb-4">Are you sure you want to cancel this appointment?</p>
        <div class="flex justify-end gap-3">
          <button @click="showCancelConfirm = false" class="px-4 py-2 text-gray-700 hover:bg-gray-100 rounded-lg">No</button>
          <button @click="cancelAppointment" class="px-4 py-2 bg-red-600 text-white rounded-lg hover:bg-red-700">Cancel Appointment</button>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, computed, onMounted } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import api from '@/services/api'
import { useToast } from '@/composables/useToast'

const route = useRoute()
const router = useRouter()
const toast = useToast()
const showCancelConfirm = ref(false)

const appointment = ref(null)
const loading = ref(true)
const error = ref(null)
const cancelling = ref(false)
const verifyingPayment = ref(false)
const paymentVerified = ref(false)
const paymentCancelled = ref(false)
const showQRCode = ref(false)
const reviewRating = ref(0)
const reviewText = ref('')
const submittingReview = ref(false)

const canModify = computed(() => {
  if (!appointment.value) return false
  const status = appointment.value.status
  if (status === 'cancelled' || status === 'completed' || status === 'no_show') return false
  
  // Check if appointment is in the future
  const appointmentDate = new Date(appointment.value.appointment_date + ' ' + appointment.value.appointment_time)
  return appointmentDate > new Date()
})

function formatPrice(price) {
  return Number(price || 0).toLocaleString('en-PH', { minimumFractionDigits: 2 })
}

function formatStatus(status) {
  return status?.replace(/_/g, ' ').replace(/\b\w/g, l => l.toUpperCase()) || 'Unknown'
}

function formatTime(timeStr) {
  if (!timeStr) return ''
  const [h, m] = timeStr.split(':')
  const hour = parseInt(h)
  const ampm = hour >= 12 ? 'PM' : 'AM'
  const h12 = hour % 12 || 12
  return `${h12}:${m} ${ampm}`
}

function formatDateShort(dateStr) {
  const date = new Date(dateStr)
  return date.toLocaleDateString('en-PH', { day: 'numeric' })
}

function formatFullDate(dateStr) {
  return new Date(dateStr).toLocaleDateString('en-PH', {
    weekday: 'long',
    month: 'long',
    year: 'numeric'
  })
}

function getStatusBannerStyles(status) {
  const styles = {
    pending: 'bg-yellow-500 text-white',
    confirmed: 'bg-green-500 text-white',
    completed: 'bg-blue-500 text-white',
    cancelled: 'bg-red-500 text-white',
    no_show: 'bg-gray-500 text-white'
  }
  return styles[status] || 'bg-gray-500 text-white'
}

function getStatusDescription(status) {
  const descriptions = {
    pending: 'Waiting for clinic confirmation',
    confirmed: 'Your appointment is confirmed',
    completed: 'This appointment has been completed',
    cancelled: 'This appointment was cancelled',
    no_show: 'You missed this appointment'
  }
  return descriptions[status] || ''
}

async function loadAppointment() {
  try {
    loading.value = true
    error.value = null
    const response = await api.get(`/patient/appointments/${route.params.id}`)
    if (response.data.success) {
      appointment.value = response.data.data
    } else {
      error.value = response.data.message || 'Failed to load appointment'
    }
  } catch (err) {
    error.value = err.response?.data?.message || err.message || 'Failed to load appointment'
  } finally {
    loading.value = false
  }
}

async function submitAppointmentReview() {
  if (!reviewRating.value) return
  submittingReview.value = true
  try {
    await api.post(`/patient/appointments/${route.params.id}/rate`, {
      rating: reviewRating.value,
      review: reviewText.value || null
    })
    await loadAppointment()
  } catch (err) {
    toast.error(err.response?.data?.message || 'Failed to submit review')
  } finally {
    submittingReview.value = false
  }
}

async function cancelAppointment() {
  showCancelConfirm.value = false
  try {
    cancelling.value = true
    const response = await api.post(`/patient/appointments/${route.params.id}/cancel`)
    if (response.data.success) {
      appointment.value.status = 'cancelled'
    }
  } catch (err) {
    toast.error(err.response?.data?.message || 'Failed to cancel appointment')
  } finally {
    cancelling.value = false
  }
}

async function handlePaymentReturn() {
  const paymentStatus = route.query.payment
  if (!paymentStatus) return

  if (paymentStatus === 'success') {
    verifyingPayment.value = true
    try {
      const response = await api.post(`/patient/appointments/${route.params.id}/verify-payment`)
      if (response.data.success) {
        paymentVerified.value = true
        if (response.data.data) {
          appointment.value = response.data.data
        } else {
          await loadAppointment() // Reload if verify didn't return full data
        }
        toast.success('Payment verified successfully!')
      }
    } catch (err) {
      toast.error(err.response?.data?.message || 'Payment verification failed. Please contact support.')
    } finally {
      verifyingPayment.value = false
    }
  } else if (paymentStatus === 'cancelled') {
    paymentCancelled.value = true
    toast.warning('Payment was cancelled. You can try again or pay at the clinic.')
  }

  // Clean URL params
  router.replace({ path: route.path, query: {} })
}

onMounted(async () => {
  await loadAppointment()
  handlePaymentReturn()
})
</script>
