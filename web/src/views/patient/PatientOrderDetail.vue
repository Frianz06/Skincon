<template>
  <div class="pb-20 lg:pb-0">
    <!-- Loading State -->
    <div v-if="loading" class="flex items-center justify-center py-16">
      <div class="animate-spin rounded-full h-10 w-10 border-b-2 border-blue-600"></div>
    </div>

    <!-- Error State -->
    <div v-else-if="error" class="bg-red-50 border border-red-200 rounded-xl p-6 text-center">
      <p class="text-red-600">{{ error }}</p>
      <button @click="loadOrder" class="mt-4 text-blue-600 hover:underline">Try again</button>
    </div>

    <!-- Content -->
    <div v-else-if="order" class="max-w-4xl mx-auto">
      <!-- Back Button -->
      <button @click="$router.push('/my-orders')" class="flex items-center text-gray-600 hover:text-gray-900 mb-6">
        <svg class="h-5 w-5 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 19l-7-7 7-7" />
        </svg>
        Back to Orders
      </button>

      <!-- Order Header -->
      <div class="bg-white border border-gray-200 rounded-xl p-6 mb-6">
        <div class="flex flex-col sm:flex-row sm:items-center justify-between gap-4">
          <div>
            <h1 class="text-2xl font-bold text-gray-900">Order #{{ order.order_number }}</h1>
            <p class="text-gray-500">Placed on {{ formatDate(order.created_at) }}</p>
            <p v-if="order.clinic?.name" class="text-sm text-gray-500 flex items-center gap-1 mt-1">
              <svg class="h-3.5 w-3.5" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 21V5a2 2 0 00-2-2H7a2 2 0 00-2 2v16m14 0h2m-2 0h-5m-9 0H3m2 0h5M9 7h1m-1 4h1m4-4h1m-1 4h1m-5 10v-5a1 1 0 011-1h2a1 1 0 011 1v5m-4 0h4" /></svg>
              {{ order.clinic.name }}
            </p>
          </div>
          <span
            :class="[
              'self-start px-4 py-2 text-sm font-medium rounded-full',
              getStatusStyles(order.status)
            ]"
          >
            {{ formatStatus(order.status) }}
          </span>
        </div>

        <!-- Order Progress -->
        <div v-if="['pending', 'processing', 'shipped', 'delivered'].includes(order.status)" class="mt-6">
          <div class="flex items-center justify-between">
            <div
              v-for="(step, index) in orderSteps"
              :key="step.key"
              class="flex flex-col items-center flex-1"
            >
              <div class="relative flex items-center w-full">
                <div
                  :class="[
                    'w-10 h-10 rounded-full flex items-center justify-center z-10',
                    getStepIndex(order.status) >= index
                      ? 'bg-blue-600 text-white'
                      : 'bg-gray-200 text-gray-500'
                  ]"
                >
                  <svg v-if="getStepIndex(order.status) > index" class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7" />
                  </svg>
                  <span v-else class="text-sm font-semibold">{{ index + 1 }}</span>
                </div>
                <div
                  v-if="index < orderSteps.length - 1"
                  :class="[
                    'flex-1 h-1 mx-2',
                    getStepIndex(order.status) > index ? 'bg-blue-600' : 'bg-gray-200'
                  ]"
                ></div>
              </div>
              <p :class="['text-xs mt-2 text-center', getStepIndex(order.status) >= index ? 'text-blue-600 font-medium' : 'text-gray-500']">
                {{ step.label }}
              </p>
            </div>
          </div>
        </div>
      </div>

      <div class="grid grid-cols-1 lg:grid-cols-3 gap-6">
        <!-- Left Column -->
        <div class="lg:col-span-2 space-y-6">
          <!-- Order Items -->
          <div class="bg-white border border-gray-200 rounded-xl p-6">
            <h2 class="text-lg font-semibold text-gray-900 mb-4">Order Items</h2>
            
            <div class="space-y-4">
              <div
                v-for="item in order.items"
                :key="item.id"
                class="flex gap-4 pb-4 border-b border-gray-100 last:border-0 last:pb-0"
              >
                <router-link
                  :to="`/discover/products/${item.product_id}`"
                  class="h-20 w-20 rounded-lg bg-gray-100 overflow-hidden flex-shrink-0"
                >
                  <img
                    v-if="item.product_image"
                    :src="item.product_image"
                    :alt="item.product_name"
                    class="w-full h-full object-cover"
                  />
                </router-link>
                <div class="flex-1 min-w-0">
                  <router-link
                    :to="`/discover/products/${item.product_id}`"
                    class="font-medium text-gray-900 hover:text-blue-600"
                  >
                    {{ item.product_name }}
                  </router-link>
                  <p v-if="item.product_sku" class="text-sm text-gray-500">SKU: {{ item.product_sku }}</p>
                  <div class="flex items-center justify-between mt-2">
                    <span class="text-sm text-gray-500">Qty: {{ item.quantity }}</span>
                    <span class="font-semibold">₱{{ formatPrice(item.total_price) }}</span>
                  </div>
                </div>
              </div>
            </div>
          </div>

          <!-- Shipping Address -->
          <div class="bg-white border border-gray-200 rounded-xl p-6">
            <h2 class="text-lg font-semibold text-gray-900 mb-4">Shipping Address</h2>
            
            <div v-if="order.shipping_address" class="text-gray-600">
              <p class="font-medium text-gray-900">{{ order.shipping_phone }}</p>
              <p class="mt-2">{{ order.shipping_address }}</p>
              <p>{{ order.shipping_city }}, {{ order.shipping_province }} {{ order.shipping_postal_code }}</p>
            </div>
          </div>

          <!-- Tracking Info -->
          <div v-if="order.tracking_number" class="bg-white border border-gray-200 rounded-xl p-6">
            <h2 class="text-lg font-semibold text-gray-900 mb-4">Tracking Information</h2>
            
            <div class="flex items-center justify-between">
              <div>
                <p class="text-sm text-gray-500">Tracking Number</p>
                <p class="font-mono font-medium">{{ order.tracking_number }}</p>
              </div>
              <a
                v-if="order.tracking_url"
                :href="order.tracking_url"
                target="_blank"
                class="px-4 py-2 bg-blue-50 text-blue-600 font-medium rounded-lg hover:bg-blue-100"
              >
                Track Package
              </a>
            </div>
          </div>
        </div>

        <!-- Right Column - Payment Summary -->
        <div class="lg:col-span-1">
          <div class="bg-white border border-gray-200 rounded-xl p-6 sticky top-4">
            <h2 class="text-lg font-semibold text-gray-900 mb-4">Payment Summary</h2>
            
            <div class="space-y-3">
              <div class="flex justify-between">
                <span class="text-gray-600">Subtotal</span>
                <span>₱{{ formatPrice(order.subtotal) }}</span>
              </div>
              <div class="flex justify-between">
                <span class="text-gray-600">Shipping</span>
                <span>₱{{ formatPrice(order.shipping_fee) }}</span>
              </div>
              <div v-if="order.discount" class="flex justify-between text-green-600">
                <span>Discount</span>
                <span>-₱{{ formatPrice(order.discount) }}</span>
              </div>
            </div>

            <div class="border-t border-gray-100 pt-4 mt-4">
              <div class="flex justify-between">
                <span class="font-semibold text-gray-900">Total</span>
                <span class="text-xl font-bold text-blue-600">₱{{ formatPrice(order.total_amount) }}</span>
              </div>
            </div>

            <div class="mt-4 pt-4 border-t border-gray-100">
              <p class="text-sm text-gray-500 mb-1">Payment Method</p>
              <p class="font-medium text-gray-900">{{ formatPaymentMethod(order.payment_method) }}</p>
              <p :class="['text-sm', order.payment_status === 'paid' ? 'text-green-600' : 'text-yellow-600']">
                {{ order.payment_status === 'paid' ? 'Paid' : 'Pending Payment' }}
              </p>
            </div>

            <!-- Action Buttons -->
            <div class="mt-6 space-y-3">
              <!-- Pay Now button for unpaid online payment orders -->
              <button
                v-if="order.status === 'pending' && order.payment_status !== 'paid' && ['gcash', 'paymaya', 'card'].includes(order.payment_method)"
                @click="retryPayment"
                :disabled="paying"
                class="w-full px-4 py-2.5 bg-blue-600 text-white font-medium rounded-xl hover:bg-blue-700"
              >
                {{ paying ? 'Processing...' : 'Pay Now' }}
              </button>

              <button
                v-if="order.status === 'pending'"
                @click="showCancelConfirm = true"
                :disabled="cancelling"
                class="w-full px-4 py-2.5 border-2 border-red-500 text-red-500 font-medium rounded-xl hover:bg-red-50"
              >
                {{ cancelling ? 'Cancelling...' : 'Cancel Order' }}
              </button>

              <button
                v-if="order.status === 'shipped'"
                @click="showDeliveryConfirm = true"
                :disabled="confirming"
                class="w-full px-4 py-2.5 bg-green-600 text-white font-medium rounded-xl hover:bg-green-700"
              >
                {{ confirming ? 'Confirming...' : 'Confirm Delivery' }}
              </button>

              <button
                v-if="order.status === 'delivered'"
                @click="showReviewModal = true"
                class="w-full px-4 py-2.5 bg-blue-600 text-white font-medium rounded-xl hover:bg-blue-700"
              >
                Write a Review
              </button>
            </div>
          </div>
        </div>
      </div>

      <!-- Order Notes -->
      <div v-if="order.notes" class="bg-white border border-gray-200 rounded-xl p-6 mt-6">
        <h2 class="text-lg font-semibold text-gray-900 mb-3">Order Notes</h2>
        <p class="text-gray-600">{{ order.notes }}</p>
      </div>
    </div>

    <!-- Review Modal -->
    <div v-if="showReviewModal" class="fixed inset-0 z-50 overflow-y-auto">
      <div class="fixed inset-0 bg-black/50 backdrop-blur-sm" @click="showReviewModal = false"></div>
      <div class="relative min-h-screen flex items-center justify-center p-4">
        <div class="relative bg-white rounded-xl shadow-xl p-6 w-full max-w-md">
          <div class="flex justify-between items-center mb-4">
            <h2 class="text-lg font-semibold text-gray-900">Write a Review</h2>
            <button @click="showReviewModal = false" class="text-gray-400 hover:text-gray-600">
              <svg class="h-6 w-6" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12" /></svg>
            </button>
          </div>

          <!-- Star Rating -->
          <div class="mb-4">
            <label class="block text-sm font-medium text-gray-700 mb-2">Rating *</label>
            <div class="flex gap-1">
              <button
                v-for="star in 5"
                :key="star"
                type="button"
                @click="reviewForm.rating = star"
                class="p-1 transition-transform hover:scale-110"
              >
                <svg class="h-8 w-8" :class="star <= reviewForm.rating ? 'text-yellow-400' : 'text-gray-300'" fill="currentColor" viewBox="0 0 20 20">
                  <path d="M9.049 2.927c.3-.921 1.603-.921 1.902 0l1.07 3.292a1 1 0 00.95.69h3.462c.969 0 1.371 1.24.588 1.81l-2.8 2.034a1 1 0 00-.364 1.118l1.07 3.292c.3.921-.755 1.688-1.54 1.118l-2.8-2.034a1 1 0 00-1.175 0l-2.8 2.034c-.784.57-1.838-.197-1.539-1.118l1.07-3.292a1 1 0 00-.364-1.118L2.98 8.72c-.783-.57-.38-1.81.588-1.81h3.461a1 1 0 00.951-.69l1.07-3.292z" />
                </svg>
              </button>
            </div>
          </div>

          <!-- Review Items -->
          <div class="mb-4">
            <label class="block text-sm font-medium text-gray-700 mb-2">Review for</label>
            <div class="space-y-2">
              <div v-for="item in order.items" :key="item.id" class="flex items-center gap-2 text-sm text-gray-600">
                <svg class="h-4 w-4 text-green-500" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7" /></svg>
                {{ item.product_name || item.product?.name || item.name }}
              </div>
            </div>
          </div>

          <!-- Review Text -->
          <div class="mb-4">
            <label class="block text-sm font-medium text-gray-700 mb-2">Your Review</label>
            <textarea
              v-model="reviewForm.comment"
              rows="4"
              placeholder="Tell us about your experience with these products..."
              class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent text-sm"
            ></textarea>
          </div>

          <!-- Actions -->
          <div class="flex justify-end gap-3">
            <button @click="showReviewModal = false" class="px-4 py-2 text-gray-600 border border-gray-300 rounded-lg hover:bg-gray-50 text-sm">Cancel</button>
            <button
              @click="submitReview"
              :disabled="!reviewForm.rating || submittingReview"
              class="px-4 py-2 bg-blue-600 text-white rounded-lg hover:bg-blue-700 disabled:opacity-50 text-sm"
            >
              {{ submittingReview ? 'Submitting...' : 'Submit Review' }}
            </button>
          </div>
        </div>
      </div>
    </div>

    <!-- Cancel Order Confirmation Modal -->
    <div v-if="showCancelConfirm" class="fixed inset-0 z-50 overflow-y-auto" role="dialog" aria-modal="true" @keydown.esc="showCancelConfirm = false">
      <div class="fixed inset-0 bg-black/50 backdrop-blur-sm" @click="showCancelConfirm = false"></div>
      <div class="relative min-h-screen flex items-center justify-center p-4">
        <div class="relative bg-white rounded-xl shadow-xl p-6 w-full max-w-sm">
          <h3 class="text-lg font-semibold text-gray-900 mb-2">Cancel Order</h3>
          <p class="text-gray-600 mb-6">Are you sure you want to cancel this order?</p>
          <div class="flex justify-end gap-3">
            <button @click="showCancelConfirm = false" class="px-4 py-2 text-gray-600 border border-gray-300 rounded-lg hover:bg-gray-50 text-sm">No, Keep Order</button>
            <button @click="cancelOrder" :disabled="cancelling" class="px-4 py-2 bg-red-600 text-white rounded-lg hover:bg-red-700 disabled:opacity-50 text-sm">
              {{ cancelling ? 'Cancelling...' : 'Yes, Cancel' }}
            </button>
          </div>
        </div>
      </div>
    </div>

    <!-- Confirm Delivery Modal -->
    <div v-if="showDeliveryConfirm" class="fixed inset-0 z-50 overflow-y-auto" role="dialog" aria-modal="true" @keydown.esc="showDeliveryConfirm = false">
      <div class="fixed inset-0 bg-black/50 backdrop-blur-sm" @click="showDeliveryConfirm = false"></div>
      <div class="relative min-h-screen flex items-center justify-center p-4">
        <div class="relative bg-white rounded-xl shadow-xl p-6 w-full max-w-sm">
          <h3 class="text-lg font-semibold text-gray-900 mb-2">Confirm Delivery</h3>
          <p class="text-gray-600 mb-6">Confirm that you have received this order?</p>
          <div class="flex justify-end gap-3">
            <button @click="showDeliveryConfirm = false" class="px-4 py-2 text-gray-600 border border-gray-300 rounded-lg hover:bg-gray-50 text-sm">Cancel</button>
            <button @click="confirmDelivery" :disabled="confirming" class="px-4 py-2 bg-green-600 text-white rounded-lg hover:bg-green-700 disabled:opacity-50 text-sm">
              {{ confirming ? 'Confirming...' : 'Yes, Received' }}
            </button>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, reactive, onMounted } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import api from '@/services/api'
import { useToast } from '@/composables/useToast'

const route = useRoute()
const router = useRouter()
const toast = useToast()

const order = ref(null)
const loading = ref(true)
const error = ref(null)
const cancelling = ref(false)
const confirming = ref(false)
const paying = ref(false)
const showReviewModal = ref(false)
const showCancelConfirm = ref(false)
const showDeliveryConfirm = ref(false)
const submittingReview = ref(false)
const reviewForm = reactive({ rating: 0, comment: '' })

async function submitReview() {
  if (!reviewForm.rating) return
  try {
    submittingReview.value = true
    await api.post(`/orders/${order.value.order_number}/review`, {
      rating: reviewForm.rating,
      comment: reviewForm.comment
    })
    showReviewModal.value = false
    order.value.status = 'completed'
    toast.success('Thank you for your review!')
  } catch (err) {
    toast.error(err.response?.data?.message || 'Failed to submit review')
  } finally {
    submittingReview.value = false
  }
}

const orderSteps = [
  { key: 'pending', label: 'Confirmed' },
  { key: 'processing', label: 'Processing' },
  { key: 'shipped', label: 'Shipped' },
  { key: 'delivered', label: 'Delivered' }
]

function getStepIndex(status) {
  const stepKeys = orderSteps.map(s => s.key)
  return stepKeys.indexOf(status)
}

function getStatusStyles(status) {
  const styles = {
    pending: 'bg-yellow-100 text-yellow-800',
    processing: 'bg-blue-100 text-blue-800',
    shipped: 'bg-purple-100 text-purple-800',
    delivered: 'bg-green-100 text-green-800',
    cancelled: 'bg-red-100 text-red-800',
    refunded: 'bg-gray-100 text-gray-800'
  }
  return styles[status] || 'bg-gray-100 text-gray-800'
}

function formatStatus(status) {
  return status?.replace(/_/g, ' ').replace(/\b\w/g, l => l.toUpperCase()) || 'Unknown'
}

function formatDate(dateStr) {
  return new Date(dateStr).toLocaleDateString('en-PH', {
    weekday: 'long',
    month: 'long',
    day: 'numeric',
    year: 'numeric'
  })
}

function formatPrice(price) {
  return Number(price || 0).toLocaleString('en-PH', { minimumFractionDigits: 2 })
}

function formatPaymentMethod(method) {
  const methods = {
    cod: 'Cash on Delivery',
    gcash: 'GCash',
    card: 'Credit/Debit Card'
  }
  return methods[method] || method
}

async function loadOrder() {
  try {
    loading.value = true
    error.value = null
    const response = await api.get(`/orders/${route.params.orderNumber}`)
    if (response.data.success) {
      order.value = response.data.data
    } else {
      error.value = response.data.message || 'Failed to load order'
    }
  } catch (err) {
    error.value = err.response?.data?.message || err.message || 'Failed to load order'
  } finally {
    loading.value = false
  }
}

async function cancelOrder() {
  try {
    cancelling.value = true
    const response = await api.post(`/orders/${order.value.order_number}/cancel`)
    if (response.data.success) {
      order.value.status = 'cancelled'
      toast.success('Order cancelled successfully.')
    }
  } catch (err) {
    toast.error(err.response?.data?.message || 'Failed to cancel order')
  } finally {
    cancelling.value = false
    showCancelConfirm.value = false
  }
}

async function confirmDelivery() {
  try {
    confirming.value = true
    const response = await api.post(`/orders/${order.value.order_number}/confirm-delivery`)
    if (response.data.success) {
      order.value.status = 'delivered'
      toast.success('Delivery confirmed!')
    }
  } catch (err) {
    toast.error(err.response?.data?.message || 'Failed to confirm delivery')
  } finally {
    confirming.value = false
    showDeliveryConfirm.value = false
  }
}

async function verifyPayment() {
  try {
    loading.value = true
    const response = await api.post(`/orders/${route.params.orderNumber}/verify-payment`)
    if (response.data.success) {
      order.value = response.data.data
      toast.success('Payment confirmed! Your order is being processed.')
    }
  } catch (err) {
    error.value = err.response?.data?.message || 'Payment verification failed'
  } finally {
    loading.value = false
  }
}

async function retryPayment() {
  if (paying.value) return
  try {
    paying.value = true
    const response = await api.post(`/orders/${order.value.order_number}/retry-payment`)
    if (response.data.success && response.data.data?.payment?.checkout_url) {
      window.location.href = response.data.data.payment.checkout_url
      // paying stays true — page is navigating away
    } else {
      toast.error('Failed to create payment session. Please try again.')
      paying.value = false
    }
  } catch (err) {
    toast.error(err.response?.data?.message || 'Failed to initiate payment')
    paying.value = false
  }
}

onMounted(async () => {
  await loadOrder()

  // Handle return from PayMongo
  const status = route.query.status
  if (status === 'success' && order.value?.payment_status !== 'paid') {
    await verifyPayment()
  } else if (status === 'cancelled') {
    toast.warning('Payment was cancelled. You can try again from your order details.')
  }

  // Clean up URL query params
  if (status) {
    router.replace({ path: route.path, query: {} })
  }
})
</script>
