<template>
  <div class="pb-20 lg:pb-0">
    <!-- Back Button -->
    <button @click="$router.back()" class="flex items-center text-gray-600 hover:text-gray-900 mb-6">
      <svg class="h-5 w-5 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 19l-7-7 7-7" />
      </svg>
      Back
    </button>

    <!-- Loading -->
    <div v-if="loading" class="flex items-center justify-center py-16">
      <div class="animate-spin rounded-full h-10 w-10 border-b-2 border-blue-600"></div>
    </div>

    <div v-else class="max-w-3xl mx-auto">
      <h1 class="text-2xl lg:text-3xl font-bold text-gray-900 mb-6">Complete Your Booking</h1>

      <!-- Service Info Card -->
      <div v-if="service" class="bg-white border border-gray-200 rounded-xl p-6 mb-6">
        <div class="flex items-center gap-4">
          <div class="h-16 w-16 rounded-lg bg-gray-100 overflow-hidden flex-shrink-0">
            <img
              v-if="service.image_url"
              :src="service.image_url"
              :alt="service.name"
              class="w-full h-full object-cover"
            />
            <div v-else class="w-full h-full flex items-center justify-center">
              <svg class="h-8 w-8 text-gray-300" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="1.5" d="M19.428 15.428a2 2 0 00-1.022-.547l-2.387-.477a6 6 0 00-3.86.517l-.318.158a6 6 0 01-3.86.517L6.05 15.21a2 2 0 00-1.806.547M8 4h8l-1 1v5.172a2 2 0 00.586 1.414l5 5c1.26 1.26.367 3.414-1.415 3.414H4.828c-1.782 0-2.674-2.154-1.414-3.414l5-5A2 2 0 009 10.172V5L8 4z" />
              </svg>
            </div>
          </div>
          <div class="flex-1">
            <h2 class="text-lg font-semibold text-gray-900">{{ service.name }}</h2>
            <p v-if="service.clinic" class="text-sm text-gray-500">{{ service.clinic.name }}</p>
            <div class="flex items-center gap-4 mt-1">
              <span class="text-blue-600 font-semibold">₱{{ formatPrice(service.price) }}</span>
              <span v-if="service.duration" class="text-sm text-gray-500">{{ service.duration }} mins</span>
            </div>
          </div>
        </div>
      </div>

      <!-- Booking Form -->
      <form @submit.prevent="submitBooking" class="space-y-6">
        <!-- Selected Date & Time -->
        <div class="bg-blue-50 border border-blue-200 rounded-xl p-6">
          <h3 class="text-lg font-semibold text-gray-900 mb-4">Appointment Schedule</h3>
          
          <div class="grid grid-cols-2 gap-4">
            <div>
              <p class="text-sm text-gray-500 mb-1">Date</p>
              <div class="flex items-center gap-2">
                <svg class="h-5 w-5 text-blue-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M8 7V3m8 4V3m-9 8h10M5 21h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v12a2 2 0 002 2z" />
                </svg>
                <span class="font-semibold text-gray-900">{{ formatDate(selectedDate) }}</span>
              </div>
            </div>
            <div>
              <p class="text-sm text-gray-500 mb-1">Time</p>
              <div class="flex items-center gap-2">
                <svg class="h-5 w-5 text-blue-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8v4l3 3m6-3a9 9 0 11-18 0 9 9 0 0118 0z" />
                </svg>
                <span class="font-semibold text-gray-900">{{ selectedTime }}</span>
              </div>
            </div>
          </div>

          <button
            type="button"
            @click="$router.back()"
            class="mt-4 text-blue-600 text-sm hover:underline"
          >
            Change date or time
          </button>
        </div>

        <!-- Contact Information -->
        <div class="bg-white border border-gray-200 rounded-xl p-6">
          <h3 class="text-lg font-semibold text-gray-900 mb-4">Contact Information</h3>
          
          <div class="space-y-4">
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">Phone Number *</label>
              <input
                v-model="form.phone"
                type="tel"
                class="w-full px-4 py-3 border border-gray-300 rounded-xl focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
                placeholder="09XX XXX XXXX"
                required
              />
            </div>

            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">Special Requests or Notes</label>
              <textarea
                v-model="form.notes"
                rows="3"
                class="w-full px-4 py-3 border border-gray-300 rounded-xl focus:ring-2 focus:ring-blue-500 focus:border-blue-500 resize-none"
                placeholder="Any special requests or information the clinic should know"
              ></textarea>
            </div>
          </div>
        </div>

        <!-- Payment Method -->
        <div class="bg-white border border-gray-200 rounded-xl p-6">
          <h3 class="text-lg font-semibold text-gray-900 mb-4">Payment Method</h3>
          <div class="space-y-3">
            <label
              v-for="method in paymentMethods"
              :key="method.value"
              :class="form.payment_method === method.value ? 'border-blue-500 bg-blue-50 ring-2 ring-blue-200' : 'border-gray-200 hover:border-blue-300'"
              class="flex items-center gap-3 p-3 border-2 rounded-xl cursor-pointer transition-all"
            >
              <input v-model="form.payment_method" type="radio" :value="method.value" class="hidden" />
              <span class="text-lg">{{ method.icon }}</span>
              <div>
                <p class="text-sm font-semibold text-gray-900">{{ method.label }}</p>
                <p class="text-xs text-gray-500">{{ method.desc }}</p>
              </div>
            </label>
          </div>
        </div>

        <!-- Payment Summary -->
        <div class="bg-white border border-gray-200 rounded-xl p-6">
          <h3 class="text-lg font-semibold text-gray-900 mb-4">Payment Summary</h3>

          <div class="flex justify-between mb-2">
            <span class="text-gray-600">Service Fee</span>
            <span class="font-medium">₱{{ formatPrice(service?.price) }}</span>
          </div>
          <div class="flex justify-between pt-4 border-t border-gray-100">
            <span class="font-semibold text-gray-900">Total</span>
            <span class="text-xl font-bold text-blue-600">₱{{ formatPrice(service?.price) }}</span>
          </div>

          <div v-if="downpaymentAmount" class="flex justify-between mt-2 text-sm">
            <span class="text-gray-600">Required downpayment ({{ bookingPolicy.downpayment_percentage }}%)</span>
            <span class="font-semibold text-green-600">₱{{ formatPrice(downpaymentAmount) }}</span>
          </div>

          <div v-if="form.payment_method === 'cash'" class="mt-4 p-3 bg-yellow-50 border border-yellow-200 rounded-lg">
            <p class="text-sm text-yellow-800">
              <strong>Payment at Clinic:</strong> Pay when you arrive at the clinic.
            </p>
          </div>
          <div v-else class="mt-4 p-3 bg-blue-50 border border-blue-200 rounded-lg">
            <p class="text-sm text-blue-800">
              You'll be redirected to complete your payment after confirming the booking.
            </p>
          </div>
        </div>

        <!-- Error Message -->
        <div v-if="error" class="bg-red-50 border border-red-200 rounded-xl p-4">
          <p class="text-red-600">{{ error }}</p>
        </div>

        <!-- Submit Button -->
        <button
          type="submit"
          :disabled="submitting || !form.phone || !service"
          class="w-full flex items-center justify-center px-6 py-4 bg-blue-600 text-white font-semibold rounded-xl hover:bg-blue-700 transition-colors disabled:opacity-50 disabled:cursor-not-allowed"
        >
          <span v-if="submitting">Confirming Booking...</span>
          <span v-else>Confirm Booking</span>
        </button>

        <!-- Booking Policy -->
        <div v-if="bookingPolicy" class="bg-gray-50 border border-gray-200 rounded-xl p-4 text-sm text-gray-600">
          <p class="font-semibold text-gray-800 mb-2">Booking Policy</p>
          <ul class="space-y-1 list-disc pl-5">
            <li v-if="bookingPolicy.downpayment_percentage > 0">
              A {{ bookingPolicy.downpayment_percentage }}% downpayment (₱{{ formatPrice(downpaymentAmount) }}) secures your slot; the balance is payable at the clinic.
            </li>
            <li v-if="bookingPolicy.min_advance_booking_hours > 0">
              Bookings must be made at least {{ bookingPolicy.min_advance_booking_hours }} hour(s) in advance.
            </li>
            <li v-if="bookingPolicy.cancellation_window_hours > 0">
              Cancellations are allowed up to {{ bookingPolicy.cancellation_window_hours }} hour(s) before your appointment.
            </li>
            <li v-if="bookingPolicy.policy_notes">{{ bookingPolicy.policy_notes }}</li>
          </ul>
        </div>

        <p class="text-center text-sm text-gray-500">
          By booking, you agree to the clinic's booking and cancellation policy.
        </p>
      </form>
    </div>
  </div>
</template>

<script setup>
import { ref, computed, onMounted } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import { serviceService } from '@/services'
import api from '@/services/api'

const route = useRoute()
const router = useRouter()

const service = ref(null)
const loading = ref(true)
const submitting = ref(false)
const error = ref(null)

const selectedDate = ref(route.query.date || '')
const selectedTime = ref(route.query.time || '')

const form = ref({
  phone: '',
  notes: '',
  payment_method: 'cash',
})

const paymentMethods = [
  { value: 'cash', label: 'Pay at Clinic', desc: 'Pay when you arrive', icon: '💵' },
  { value: 'gcash', label: 'GCash', desc: 'Pay via GCash e-wallet', icon: '📱' },
  { value: 'card', label: 'Credit/Debit Card', desc: 'Pay securely via PayMongo', icon: '💳' },
]

function formatPrice(price) {
  return Number(price || 0).toLocaleString('en-PH', { minimumFractionDigits: 2 })
}

function formatDate(dateStr) {
  if (!dateStr) return ''
  return new Date(dateStr).toLocaleDateString('en-PH', {
    weekday: 'long',
    month: 'long',
    day: 'numeric',
    year: 'numeric'
  })
}

const bookingPolicy = ref(null)

const downpaymentAmount = computed(() => {
  const pct = Number(bookingPolicy.value?.downpayment_percentage || 0)
  const price = Number(service.value?.discounted_price ?? service.value?.price ?? 0)
  if (!pct || !price) return 0
  return Math.round(price * pct) / 100
})

async function loadService() {
  try {
    loading.value = true
    const response = await serviceService.getService(route.query.service_id)
    if (response.success) {
      service.value = response.data
      loadBookingPolicy(service.value?.clinic_id)
    }
  } catch (err) {
    console.error('Failed to load service:', err)
  } finally {
    loading.value = false
  }
}

async function loadBookingPolicy(clinicId) {
  if (!clinicId) return
  try {
    const res = await api.get(`/public/clinics/${clinicId}/booking-policy`)
    bookingPolicy.value = res.data.data
  } catch (err) {
    console.error('Failed to load booking policy:', err)
  }
}

async function submitBooking() {
  if (!form.value.phone || !selectedDate.value || !selectedTime.value) return

  try {
    submitting.value = true
    error.value = null

    // 1. Create the appointment
    const response = await api.post('/patient/appointments', {
      service_id: route.query.service_id,
      clinic_id: service.value?.clinic_id,
      appointment_date: selectedDate.value,
      appointment_time: selectedTime.value,
      phone: form.value.phone,
      patient_notes: form.value.notes,
    })

    if (!response.data.success) {
      error.value = response.data.message || 'Failed to create booking'
      return
    }

    const appointmentId = response.data.data.id

    // 2. Handle payment based on method
    if (form.value.payment_method === 'cash') {
      // Mark as cash payment, then go to detail
      await api.post(`/patient/appointments/${appointmentId}/mark-cash-payment`)
      router.push(`/my-appointments/${appointmentId}`)
    } else {
      // Create PayMongo session and redirect
      const payRes = await api.post(`/patient/appointments/${appointmentId}/create-payment`, {
        payment_method: form.value.payment_method,
      })
      if (payRes.data.success && payRes.data.data?.checkout_url) {
        window.location.href = payRes.data.data.checkout_url
      } else {
        // Payment session failed — go to detail page, user can retry
        router.push(`/my-appointments/${appointmentId}`)
      }
    }
  } catch (err) {
    error.value = err.response?.data?.message || err.message || 'Failed to create booking'
  } finally {
    submitting.value = false
  }
}

onMounted(() => {
  if (!route.query.service_id || !route.query.date || !route.query.time) {
    router.push('/discover/services')
    return
  }
  loadService()
})
</script>
