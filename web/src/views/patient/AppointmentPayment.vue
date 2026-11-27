<template>
  <div class="pb-20 lg:pb-0 max-w-2xl mx-auto">
    <!-- Loading -->
    <div v-if="loading" class="flex items-center justify-center py-16">
      <div class="animate-spin rounded-full h-10 w-10 border-b-2 border-blue-600"></div>
    </div>

    <div v-else-if="appointment" class="space-y-6">
      <!-- Header -->
      <div class="mb-6">
        <button @click="$router.back()" class="flex items-center text-gray-600 hover:text-gray-900 mb-2">
          <svg class="h-5 w-5 mr-1" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 19l-7-7 7-7" />
          </svg>
          Back
        </button>
        <h1 class="text-2xl font-bold text-gray-900">Complete Payment</h1>
        <p class="text-gray-500">Pay to confirm your appointment</p>
      </div>

      <!-- Appointment Summary -->
      <div class="bg-white border border-gray-200 rounded-xl p-6">
        <h3 class="font-semibold text-gray-900 mb-4">Appointment Details</h3>
        
        <div class="space-y-3">
          <div class="flex justify-between">
            <span class="text-gray-600">Service</span>
            <span class="font-medium text-gray-900">{{ appointment.service?.name }}</span>
          </div>
          <div class="flex justify-between">
            <span class="text-gray-600">Clinic</span>
            <span class="font-medium text-gray-900">{{ appointment.clinic?.name }}</span>
          </div>
          <div class="flex justify-between">
            <span class="text-gray-600">Date</span>
            <span class="font-medium text-gray-900">{{ formatDate(appointment.appointment_date) }}</span>
          </div>
          <div class="flex justify-between">
            <span class="text-gray-600">Time</span>
            <span class="font-medium text-gray-900">{{ formatTime(appointment.appointment_time) }}</span>
          </div>
          <div class="flex justify-between">
            <span class="text-gray-600">Duration</span>
            <span class="font-medium text-gray-900">{{ appointment.service?.duration }} mins</span>
          </div>
        </div>

        <div class="mt-4 pt-4 border-t border-gray-100 flex justify-between">
          <span class="text-gray-600">Total Amount</span>
          <span class="text-xl font-bold text-blue-600">₱{{ formatPrice(appointment.total_amount) }}</span>
        </div>
        <div v-if="Number(appointment.amount_paid) > 0" class="mt-2 flex justify-between text-sm">
          <span class="text-gray-600">Amount Paid</span>
          <span class="font-semibold text-green-600">₱{{ formatPrice(appointment.amount_paid) }}</span>
        </div>
        <div v-if="Number(appointment.amount_paid) > 0" class="mt-1 flex justify-between text-sm">
          <span class="text-gray-600">Balance Due</span>
          <span class="font-semibold text-orange-600">₱{{ formatPrice(balanceDue) }}</span>
        </div>
      </div>

      <!-- Payment Amount (downpayment vs full) -->
      <div v-if="canChoosePaymentType && selectedMethod !== 'cash'" class="bg-white border border-gray-200 rounded-xl p-6">
        <h3 class="font-semibold text-gray-900 mb-4">Payment Amount</h3>
        <div class="space-y-3">
          <label
            :class="[
              'flex items-center gap-4 p-4 border-2 rounded-xl cursor-pointer transition-all',
              paymentType === 'downpayment' ? 'border-green-500 bg-green-50' : 'border-gray-200 hover:border-gray-300'
            ]"
          >
            <input type="radio" v-model="paymentType" value="downpayment" class="sr-only" />
            <div class="flex-1">
              <p class="font-medium text-gray-900">Downpayment — ₱{{ formatPrice(appointment.downpayment_amount) }}</p>
              <p class="text-sm text-gray-500">Secure your slot now; pay the balance (₱{{ formatPrice(appointment.total_amount - appointment.downpayment_amount) }}) at the clinic.</p>
            </div>
            <div v-if="paymentType === 'downpayment'" class="text-green-600">
              <svg class="h-6 w-6" fill="currentColor" viewBox="0 0 20 20"><path fill-rule="evenodd" d="M10 18a8 8 0 100-16 8 8 0 000 16zm3.707-9.293a1 1 0 00-1.414-1.414L9 10.586 7.707 9.293a1 1 0 00-1.414 1.414l2 2a1 1 0 001.414 0l4-4z" clip-rule="evenodd" /></svg>
            </div>
          </label>
          <label
            :class="[
              'flex items-center gap-4 p-4 border-2 rounded-xl cursor-pointer transition-all',
              paymentType === 'full' ? 'border-blue-500 bg-blue-50' : 'border-gray-200 hover:border-gray-300'
            ]"
          >
            <input type="radio" v-model="paymentType" value="full" class="sr-only" />
            <div class="flex-1">
              <p class="font-medium text-gray-900">Full Payment — ₱{{ formatPrice(appointment.total_amount) }}</p>
              <p class="text-sm text-gray-500">Pay the entire amount now. Nothing to settle at the clinic.</p>
            </div>
            <div v-if="paymentType === 'full'" class="text-blue-600">
              <svg class="h-6 w-6" fill="currentColor" viewBox="0 0 20 20"><path fill-rule="evenodd" d="M10 18a8 8 0 100-16 8 8 0 000 16zm3.707-9.293a1 1 0 00-1.414-1.414L9 10.586 7.707 9.293a1 1 0 00-1.414 1.414l2 2a1 1 0 001.414 0l4-4z" clip-rule="evenodd" /></svg>
            </div>
          </label>
        </div>
      </div>

      <!-- Payment Method -->
      <div class="bg-white border border-gray-200 rounded-xl p-6">
        <h3 class="font-semibold text-gray-900 mb-4">Select Payment Method</h3>
        
        <div class="space-y-3">
          <label
            v-for="method in paymentMethods"
            :key="method.id"
            :class="[
              'flex items-center gap-4 p-4 border-2 rounded-xl cursor-pointer transition-all',
              selectedMethod === method.id
                ? 'border-blue-500 bg-blue-50'
                : 'border-gray-200 hover:border-gray-300'
            ]"
          >
            <input
              type="radio"
              v-model="selectedMethod"
              :value="method.id"
              class="sr-only"
            />
            <div class="p-2 rounded-lg bg-gray-100">
              <svg class="h-6 w-6 text-gray-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" :d="method.iconPath" />
              </svg>
            </div>
            <div class="flex-1">
              <p class="font-medium text-gray-900">{{ method.name }}</p>
              <p class="text-sm text-gray-500">{{ method.description }}</p>
            </div>
            <div v-if="selectedMethod === method.id" class="text-blue-600">
              <svg class="h-6 w-6" fill="currentColor" viewBox="0 0 20 20">
                <path fill-rule="evenodd" d="M10 18a8 8 0 100-16 8 8 0 000 16zm3.707-9.293a1 1 0 00-1.414-1.414L9 10.586 7.707 9.293a1 1 0 00-1.414 1.414l2 2a1 1 0 001.414 0l4-4z" clip-rule="evenodd" />
              </svg>
            </div>
          </label>
        </div>
      </div>

      <!-- Pay at Clinic Notice -->
      <div v-if="selectedMethod === 'cash'" class="bg-orange-50 border border-orange-200 rounded-xl p-6">
        <div class="flex gap-4">
          <div class="text-orange-500">
            <svg class="h-6 w-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M13 16h-1v-4h-1m1-4h.01M21 12a9 9 0 11-18 0 9 9 0 0118 0z" />
            </svg>
          </div>
          <div>
            <h4 class="font-medium text-orange-800">Pay at Clinic</h4>
            <p class="text-sm text-orange-700 mt-1">
              You will pay ₱{{ formatPrice(appointment.total_amount) }} at the clinic counter when you arrive.
              Please arrive 10-15 minutes early for check-in.
            </p>
          </div>
        </div>
      </div>

      <!-- Online Payment Notice -->
      <div v-else-if="selectedMethod" class="bg-blue-50 border border-blue-200 rounded-xl p-6">
        <div class="flex gap-4">
          <div class="text-blue-500">
            <svg class="h-6 w-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 15v2m-6 4h12a2 2 0 002-2v-6a2 2 0 00-2-2H6a2 2 0 00-2 2v6a2 2 0 002 2zm10-10V7a4 4 0 00-8 0v4h8z" />
            </svg>
          </div>
          <div>
            <h4 class="font-medium text-blue-800">Secure Payment</h4>
            <p class="text-sm text-blue-700 mt-1">
              You will be redirected to PayMongo's secure payment gateway to complete your payment.
            </p>
          </div>
        </div>
      </div>

      <!-- Confirm Button -->
      <button
        @click="processPayment"
        :disabled="processing"
        class="w-full px-6 py-4 bg-blue-600 text-white font-semibold rounded-xl hover:bg-blue-700 disabled:opacity-50 disabled:cursor-not-allowed"
      >
        {{ processing ? 'Processing...' : (selectedMethod === 'cash' ? 'Confirm Appointment' : `Pay ₱${formatPrice(payAmount)}`) }}
      </button>
    </div>

    <!-- Success Modal -->
    <div
      v-if="showSuccess"
      class="fixed inset-0 bg-black/50 flex items-center justify-center z-50 p-4"
    >
      <div class="bg-white rounded-2xl max-w-sm w-full p-8 text-center">
        <div class="h-20 w-20 rounded-full bg-green-100 flex items-center justify-center mx-auto mb-6">
          <svg class="h-10 w-10 text-green-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7" />
          </svg>
        </div>
        <h3 class="text-xl font-semibold text-gray-900 mb-2">Appointment Confirmed!</h3>
        <p class="text-gray-500 mb-6">
          {{ selectedMethod === 'cash' 
            ? 'Your appointment has been scheduled. Remember to pay at the clinic.'
            : 'Your payment has been received and appointment is confirmed.'
          }}
        </p>
        <router-link
          :to="`/my-appointments/${appointmentId}`"
          class="block w-full px-6 py-3 bg-blue-600 text-white font-medium rounded-xl hover:bg-blue-700"
        >
          View Appointment Details
        </router-link>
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

const appointmentId = computed(() => route.params.id)
const appointment = ref(null)
const loading = ref(true)
const processing = ref(false)
const showSuccess = ref(false)
const selectedMethod = ref('cash')
const referenceNumber = ref('')

const paymentMethods = [
  {
    id: 'cash',
    name: 'Pay at Clinic',
    description: 'Pay when you arrive',
    iconPath: 'M17 9V7a2 2 0 00-2-2H5a2 2 0 00-2 2v6a2 2 0 002 2h2m2 4h10a2 2 0 002-2v-6a2 2 0 00-2-2H9a2 2 0 00-2 2v6a2 2 0 002 2zm7-5a2 2 0 11-4 0 2 2 0 014 0z'
  },
  {
    id: 'gcash',
    name: 'GCash',
    description: 'Pay using GCash e-wallet',
    iconPath: 'M12 18h.01M8 21h8a2 2 0 002-2V5a2 2 0 00-2-2H8a2 2 0 00-2 2v14a2 2 0 002 2z',
    instructions: 'Send the exact amount to our GCash number and enter the reference number below.',
    accountNumber: '0917-XXX-XXXX',
    accountName: 'DermaApp Clinic'
  },
  {
    id: 'card',
    name: 'Credit/Debit Card',
    description: 'Pay with Visa or Mastercard',
    iconPath: 'M3 10h18M7 15h1m4 0h1m-7 4h12a3 3 0 003-3V8a3 3 0 00-3-3H6a3 3 0 00-3 3v8a3 3 0 003 3z',
    instructions: 'You will be redirected to our secure payment gateway.',
    accountNumber: 'Secure Payment',
    accountName: 'via PayMongo'
  }
]

const selectedMethodDetails = computed(() => {
  return paymentMethods.find(m => m.id === selectedMethod.value)
})

const paymentType = ref('full')

const balanceDue = computed(() => {
  if (!appointment.value) return 0
  return Math.max(0, Number(appointment.value.total_amount) - Number(appointment.value.amount_paid || 0))
})

// Downpayment choice only offered before any payment has been made
const canChoosePaymentType = computed(() => {
  return appointment.value
    && Number(appointment.value.downpayment_amount) > 0
    && Number(appointment.value.amount_paid || 0) === 0
})

const payAmount = computed(() => {
  if (!appointment.value) return 0
  if (canChoosePaymentType.value && paymentType.value === 'downpayment') {
    return Number(appointment.value.downpayment_amount)
  }
  return balanceDue.value
})

function formatDate(dateStr) {
  if (!dateStr) return ''
  return new Date(dateStr).toLocaleDateString('en-PH', {
    weekday: 'long',
    month: 'long',
    day: 'numeric',
    year: 'numeric'
  })
}

function formatTime(timeStr) {
  if (!timeStr) return ''
  const [hours, minutes] = timeStr.split(':')
  const date = new Date()
  date.setHours(parseInt(hours), parseInt(minutes))
  return date.toLocaleTimeString('en-PH', { hour: 'numeric', minute: '2-digit', hour12: true })
}

function formatPrice(price) {
  return Number(price || 0).toLocaleString('en-PH', { minimumFractionDigits: 2 })
}

async function loadAppointment() {
  try {
    loading.value = true
    const response = await api.get(`/patient/appointments/${appointmentId.value}`)
    if (response.data.success) {
      appointment.value = response.data.data
    }
  } catch (err) {
    console.error('Failed to load appointment:', err)
  } finally {
    loading.value = false
  }
}

async function processPayment() {
  try {
    processing.value = true

    if (selectedMethod.value === 'cash') {
      // Cash: mark and redirect to detail
      const response = await api.post(`/patient/appointments/${appointmentId.value}/mark-cash-payment`)
      if (response.data.success) {
        toast.success('Cash payment selected. Please pay at the clinic.')
        router.push(`/my-appointments/${appointmentId.value}`)
      }
    } else {
      // GCash/Card: create PayMongo session and redirect
      const response = await api.post(`/patient/appointments/${appointmentId.value}/create-payment`, {
        payment_method: selectedMethod.value,
        payment_type: canChoosePaymentType.value ? paymentType.value : 'full',
      })
      if (response.data.success && response.data.data?.checkout_url) {
        window.location.href = response.data.data.checkout_url
      } else {
        toast.error('Failed to create payment session. Please try again.')
      }
    }
  } catch (err) {
    toast.error(err.response?.data?.message || 'Failed to process payment')
  } finally {
    processing.value = false
  }
}

onMounted(() => {
  loadAppointment()
})
</script>
