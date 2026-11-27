<template>
  <div class="pb-20 lg:pb-0 max-w-2xl mx-auto">
    <!-- Loading -->
    <div v-if="loading" class="flex items-center justify-center py-16">
      <div class="animate-spin rounded-full h-10 w-10 border-b-2 border-blue-600"></div>
    </div>

    <div v-else-if="consultation" class="space-y-6">
      <!-- Already Paid Guard -->
      <div v-if="consultation.is_paid" class="text-center py-12">
        <div class="h-20 w-20 rounded-full bg-green-100 flex items-center justify-center mx-auto mb-6">
          <svg class="h-10 w-10 text-green-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7" />
          </svg>
        </div>
        <h2 class="text-xl font-bold text-gray-900 mb-2">Payment Already Confirmed</h2>
        <p class="text-gray-500 mb-2">This consultation has been paid for.</p>
        <p v-if="consultation.payment_reference" class="text-sm text-gray-400 mb-6">
          Reference: {{ consultation.payment_reference }}
        </p>
        <router-link
          :to="`/my-consultations/${consultationId}/chat`"
          class="inline-flex items-center px-6 py-3 bg-blue-600 text-white font-semibold rounded-xl hover:bg-blue-700"
        >
          Go to Chat
        </router-link>
      </div>

      <!-- Not Yet Assigned Guard -->
      <div v-else-if="consultation.status !== 'assigned'" class="text-center py-12">
        <div class="h-20 w-20 rounded-full bg-yellow-100 flex items-center justify-center mx-auto mb-6">
          <svg class="h-10 w-10 text-yellow-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8v4l3 3m6-3a9 9 0 11-18 0 9 9 0 0118 0z" />
          </svg>
        </div>
        <h2 class="text-xl font-bold text-gray-900 mb-2">Payment Not Available Yet</h2>
        <p class="text-gray-500 mb-6">Your dermatologist needs to accept the consultation before you can pay.</p>
        <router-link
          :to="`/my-consultations/${consultationId}`"
          class="inline-flex items-center px-6 py-3 bg-gray-100 text-gray-700 font-semibold rounded-xl hover:bg-gray-200"
        >
          Back to Consultation
        </router-link>
      </div>

      <!-- Payment Form -->
      <template v-else>
      <!-- Header -->
      <div class="mb-6">
        <button @click="$router.back()" class="flex items-center text-gray-600 hover:text-gray-900 mb-2">
          <svg class="h-5 w-5 mr-1" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 19l-7-7 7-7" />
          </svg>
          Back
        </button>
        <h1 class="text-2xl font-bold text-gray-900">Complete Payment</h1>
        <p class="text-gray-500">Pay to start your consultation</p>
      </div>

      <!-- Consultation Summary -->
      <div class="bg-white border border-gray-200 rounded-xl p-6">
        <h3 class="font-semibold text-gray-900 mb-4">Consultation Details</h3>

        <div class="flex items-start gap-4">
          <div class="h-12 w-12 rounded-full bg-blue-100 flex items-center justify-center text-blue-600 font-semibold">
            {{ getInitials(consultation.dermatologist?.name) }}
          </div>
          <div class="flex-1">
            <p class="font-medium text-gray-900">{{ consultation.dermatologist?.name }}</p>
            <p class="text-sm text-gray-500">{{ { online_chat: 'Online Chat', online_video: 'Video Call', in_person: 'In-Person Visit' }[consultation.type] || consultation.type }}</p>
            <p class="text-sm text-gray-500 mt-1">{{ consultation.chief_complaint }}</p>
          </div>
        </div>

        <div class="mt-4 pt-4 border-t border-gray-100 flex justify-between">
          <span class="text-gray-600">Consultation Fee</span>
          <span class="text-xl font-bold text-blue-600">₱{{ formatPrice(consultation.consultation_fee || 500) }}</span>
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
            <div class="p-2 rounded-lg" :class="method.bgClass">
              <svg class="h-6 w-6" :class="method.iconClass" fill="none" stroke="currentColor" viewBox="0 0 24 24">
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

      <!-- PayMongo Info -->
      <div class="bg-blue-50 border border-blue-200 rounded-xl p-4 flex items-start gap-3">
        <svg class="h-5 w-5 text-blue-600 flex-shrink-0 mt-0.5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M13 16h-1v-4h-1m1-4h.01M21 12a9 9 0 11-18 0 9 9 0 0118 0z" />
        </svg>
        <p class="text-sm text-blue-800">
          You'll be redirected to PayMongo's secure payment page to complete your payment via <strong>{{ selectedMethodName }}</strong>.
        </p>
      </div>

      <!-- Non-Refundable Warning -->
      <div class="bg-amber-50 border border-amber-200 rounded-xl p-4 flex items-start gap-3">
        <svg class="h-5 w-5 text-amber-600 flex-shrink-0 mt-0.5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 9v2m0 4h.01m-6.938 4h13.856c1.54 0 2.502-1.667 1.732-2.5L13.732 4c-.77-.833-1.964-.833-2.732 0L4.082 16.5c-.77.833.192 2.5 1.732 2.5z" />
        </svg>
        <p class="text-sm text-amber-800">
          By confirming payment, you acknowledge that all consultation fees are <span class="font-semibold">non-refundable</span>, even if you cancel.
        </p>
      </div>

      <!-- Pay Button -->
      <button
        @click="initiatePayment"
        :disabled="processing"
        class="w-full px-6 py-4 bg-blue-600 text-white font-semibold rounded-xl hover:bg-blue-700 disabled:opacity-50 disabled:cursor-not-allowed flex items-center justify-center gap-2"
      >
        <svg v-if="processing" class="animate-spin h-5 w-5" fill="none" viewBox="0 0 24 24">
          <circle class="opacity-25" cx="12" cy="12" r="10" stroke="currentColor" stroke-width="4"></circle>
          <path class="opacity-75" fill="currentColor" d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4zm2 5.291A7.962 7.962 0 014 12H0c0 3.042 1.135 5.824 3 7.938l3-2.647z"></path>
        </svg>
        {{ processing ? 'Redirecting to payment...' : `Pay ₱${formatPrice(consultation.consultation_fee)} via ${selectedMethodName}` }}
      </button>

      <!-- Cancel Link -->
      <p class="text-center text-sm text-gray-500">
        Changed your mind?
        <router-link :to="`/my-consultations/${consultationId}`" class="text-blue-600 hover:underline">
          Go back to consultation
        </router-link>
      </p>
      </template>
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
        <h3 class="text-xl font-semibold text-gray-900 mb-2">Payment Confirmed!</h3>
        <p class="text-gray-500 mb-6">Your payment has been confirmed. You can now start chatting with your dermatologist!</p>
        <router-link
          :to="`/my-consultations/${consultationId}/chat`"
          class="block w-full px-6 py-3 bg-blue-600 text-white font-medium rounded-xl hover:bg-blue-700"
        >
          Start Chatting
        </router-link>
      </div>
    </div>

    <!-- Payment Error Modal -->
    <div
      v-if="paymentError"
      class="fixed inset-0 bg-black/50 flex items-center justify-center z-50 p-4"
    >
      <div class="bg-white rounded-2xl max-w-sm w-full p-8 text-center">
        <div class="h-20 w-20 rounded-full bg-red-100 flex items-center justify-center mx-auto mb-6">
          <svg class="h-10 w-10 text-red-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12" />
          </svg>
        </div>
        <h3 class="text-xl font-semibold text-gray-900 mb-2">Payment Issue</h3>
        <p class="text-gray-500 mb-6">{{ paymentError }}</p>
        <button
          @click="paymentError = null"
          class="w-full px-6 py-3 bg-blue-600 text-white font-medium rounded-xl hover:bg-blue-700"
        >
          Try Again
        </button>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, computed, onMounted } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import api from '@/services/api'

const route = useRoute()
const router = useRouter()

const consultationId = computed(() => route.params.id)
const consultation = ref(null)
const loading = ref(true)
const processing = ref(false)
const showSuccess = ref(false)
const paymentError = ref(null)
const selectedMethod = ref('gcash')

const paymentMethods = [
  {
    id: 'gcash',
    name: 'GCash',
    description: 'Pay using GCash e-wallet',
    bgClass: 'bg-blue-100',
    iconClass: 'text-blue-600',
    iconPath: 'M12 18h.01M8 21h8a2 2 0 002-2V5a2 2 0 00-2-2H8a2 2 0 00-2 2v14a2 2 0 002 2z',
  },
  {
    id: 'maya',
    name: 'Maya',
    description: 'Pay using Maya e-wallet',
    bgClass: 'bg-green-100',
    iconClass: 'text-green-600',
    iconPath: 'M3 10h18M7 15h1m4 0h1m-7 4h12a3 3 0 003-3V8a3 3 0 00-3-3H6a3 3 0 00-3 3v8a3 3 0 003 3z',
  },
  {
    id: 'card',
    name: 'Credit / Debit Card',
    description: 'Visa, Mastercard',
    bgClass: 'bg-purple-100',
    iconClass: 'text-purple-600',
    iconPath: 'M3 10h18M7 15h1m4 0h1m-7 4h12a3 3 0 003-3V8a3 3 0 00-3-3H6a3 3 0 00-3 3v8a3 3 0 003 3z',
  },
]

const selectedMethodName = computed(() => {
  return paymentMethods.find(m => m.id === selectedMethod.value)?.name || 'PayMongo'
})

function getInitials(name) {
  if (!name) return '?'
  return name.split(' ').map(n => n[0]).join('').toUpperCase().substring(0, 2)
}

function formatPrice(price) {
  return Number(price || 0).toLocaleString('en-PH', { minimumFractionDigits: 2 })
}

async function loadConsultation() {
  try {
    loading.value = true
    const response = await api.get(`/patient/consultations/${consultationId.value}`)
    if (response.data.success) {
      consultation.value = response.data.data
    }
  } catch (err) {
    console.error('Failed to load consultation:', err)
  } finally {
    loading.value = false
  }
}

async function initiatePayment() {
  try {
    processing.value = true
    paymentError.value = null

    const response = await api.post(`/patient/consultations/${consultationId.value}/create-payment`, {
      payment_method: selectedMethod.value
    })

    if (response.data.success && response.data.data?.checkout_url) {
      // Redirect to PayMongo checkout page
      window.location.href = response.data.data.checkout_url
    } else {
      paymentError.value = response.data.message || 'Failed to create payment session'
    }
  } catch (err) {
    paymentError.value = err.response?.data?.message || 'Failed to initiate payment. Please try again.'
  } finally {
    processing.value = false
  }
}

async function verifyPayment() {
  try {
    loading.value = true
    // Backend uses the stored session ID from payment_reference
    const response = await api.post(`/patient/consultations/${consultationId.value}/verify-payment`)

    if (response.data.success) {
      consultation.value = response.data.data
      showSuccess.value = true
    } else {
      paymentError.value = response.data.message || 'Payment verification failed'
    }
  } catch (err) {
    paymentError.value = err.response?.data?.message || 'Failed to verify payment'
  } finally {
    loading.value = false
  }
}

onMounted(async () => {
  await loadConsultation()

  // Check if returning from PayMongo checkout
  const status = route.query.status

  if (status === 'success') {
    await verifyPayment()
  } else if (status === 'cancelled') {
    paymentError.value = 'Payment was cancelled. You can try again.'
  }
})
</script>
