<template>
  <div class="pb-20 lg:pb-0">
    <!-- Back Button -->
    <button @click="$router.back()" class="flex items-center text-gray-600 hover:text-gray-900 mb-6">
      <svg class="h-5 w-5 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 19l-7-7 7-7" />
      </svg>
      Back to Cart
    </button>

    <div class="max-w-4xl mx-auto">
      <h1 class="text-2xl lg:text-3xl font-bold text-gray-900 mb-6">Checkout</h1>

      <form @submit.prevent="submitOrder" class="grid grid-cols-1 lg:grid-cols-3 gap-6">
        <!-- Left Column - Forms -->
        <div class="lg:col-span-2 space-y-6">
          <!-- Shipping Address -->
          <div class="bg-white border border-gray-200 rounded-xl p-6">
            <h2 class="text-lg font-semibold text-gray-900 mb-4">Shipping Address</h2>
            
            <!-- Saved Addresses -->
            <div v-if="addresses.length" class="mb-4 space-y-3">
              <label
                v-for="address in addresses"
                :key="address.id"
                :class="[
                  'block p-4 border-2 rounded-xl cursor-pointer transition-colors',
                  selectedAddressId === address.id ? 'border-blue-500 bg-blue-50' : 'border-gray-200 hover:border-gray-300'
                ]"
              >
                <input
                  type="radio"
                  v-model="selectedAddressId"
                  :value="address.id"
                  class="sr-only"
                />
                <div class="flex items-start justify-between">
                  <div>
                    <p class="font-medium text-gray-900">{{ address.recipient_name }}</p>
                    <p class="text-sm text-gray-600">{{ address.phone }}</p>
                    <p class="text-sm text-gray-500 mt-1">{{ address.address_line }}, {{ address.city }}, {{ address.province }} {{ address.postal_code }}</p>
                  </div>
                  <span v-if="address.is_default" class="px-2 py-0.5 text-xs bg-blue-100 text-blue-700 rounded-full">Default</span>
                </div>
              </label>
            </div>

            <!-- Add New Address -->
            <button
              type="button"
              @click="showNewAddress = !showNewAddress"
              class="text-blue-600 text-sm font-medium hover:underline"
            >
              {{ showNewAddress ? 'Cancel' : '+ Add New Address' }}
            </button>

            <div v-if="showNewAddress" class="mt-4 space-y-4">
              <div class="grid grid-cols-2 gap-4">
                <div>
                  <label class="block text-sm font-medium text-gray-700 mb-1">Full Name *</label>
                  <input
                    v-model="newAddress.name"
                    type="text"
                    class="w-full px-4 py-2.5 border border-gray-300 rounded-xl focus:ring-2 focus:ring-blue-500"
                    required
                  />
                </div>
                <div>
                  <label class="block text-sm font-medium text-gray-700 mb-1">Phone *</label>
                  <input
                    v-model="newAddress.phone"
                    type="tel"
                    class="w-full px-4 py-2.5 border border-gray-300 rounded-xl focus:ring-2 focus:ring-blue-500"
                    required
                  />
                </div>
              </div>
              <div>
                <label class="block text-sm font-medium text-gray-700 mb-1">Address *</label>
                <input
                  v-model="newAddress.address_line"
                  type="text"
                  class="w-full px-4 py-2.5 border border-gray-300 rounded-xl focus:ring-2 focus:ring-blue-500"
                  placeholder="Street address, building, unit"
                  required
                />
              </div>
              <div class="grid grid-cols-3 gap-4">
                <div>
                  <label class="block text-sm font-medium text-gray-700 mb-1">City *</label>
                  <input
                    v-model="newAddress.city"
                    type="text"
                    class="w-full px-4 py-2.5 border border-gray-300 rounded-xl focus:ring-2 focus:ring-blue-500"
                    required
                  />
                </div>
                <div>
                  <label class="block text-sm font-medium text-gray-700 mb-1">Province *</label>
                  <input
                    v-model="newAddress.province"
                    type="text"
                    class="w-full px-4 py-2.5 border border-gray-300 rounded-xl focus:ring-2 focus:ring-blue-500"
                    required
                  />
                </div>
                <div>
                  <label class="block text-sm font-medium text-gray-700 mb-1">ZIP Code</label>
                  <input
                    v-model="newAddress.zip_code"
                    type="text"
                    class="w-full px-4 py-2.5 border border-gray-300 rounded-xl focus:ring-2 focus:ring-blue-500"
                  />
                </div>
              </div>
            </div>
          </div>

          <!-- Payment Method -->
          <div class="bg-white border border-gray-200 rounded-xl p-6">
            <h2 class="text-lg font-semibold text-gray-900 mb-4">Payment Method</h2>
            
            <div class="space-y-3">
              <label
                v-for="method in paymentMethods"
                :key="method.id"
                :class="[
                  'flex items-center gap-4 p-4 border-2 rounded-xl cursor-pointer transition-colors',
                  selectedPaymentMethod === method.id ? 'border-blue-500 bg-blue-50' : 'border-gray-200 hover:border-gray-300'
                ]"
              >
                <input
                  type="radio"
                  v-model="selectedPaymentMethod"
                  :value="method.id"
                  class="h-5 w-5 text-blue-600"
                />
                <div class="flex items-center gap-3 flex-1">
                  <component :is="method.icon" class="h-8 w-8 text-gray-600" />
                  <div>
                    <p class="font-medium text-gray-900">{{ method.name }}</p>
                    <p class="text-sm text-gray-500">{{ method.description }}</p>
                  </div>
                </div>
              </label>
            </div>
          </div>

          <!-- Order Notes -->
          <div class="bg-white border border-gray-200 rounded-xl p-6">
            <h2 class="text-lg font-semibold text-gray-900 mb-4">Order Notes (Optional)</h2>
            <textarea
              v-model="orderNotes"
              rows="3"
              class="w-full px-4 py-3 border border-gray-300 rounded-xl focus:ring-2 focus:ring-blue-500 resize-none"
              placeholder="Special instructions for your order"
            ></textarea>
          </div>
        </div>

        <!-- Right Column - Order Summary -->
        <div class="lg:col-span-1">
          <div class="bg-white border border-gray-200 rounded-xl p-6 sticky top-4">
            <h2 class="text-lg font-semibold text-gray-900 mb-4">Order Summary</h2>

            <!-- Items -->
            <div class="max-h-60 overflow-y-auto mb-4 space-y-3">
              <div v-for="item in checkoutItems" :key="item.id" class="flex gap-3">
                <div class="h-14 w-14 rounded-lg bg-gray-100 overflow-hidden flex-shrink-0">
                  <img
                    v-if="item.product?.image"
                    :src="item.product.image"
                    :alt="item.product.name"
                    class="w-full h-full object-cover"
                  />
                </div>
                <div class="flex-1 min-w-0">
                  <p class="text-sm font-medium text-gray-900 line-clamp-1">{{ item.product?.name }}</p>
                  <p class="text-sm text-gray-500">Qty: {{ item.quantity }}</p>
                </div>
                <p class="text-sm font-medium">₱{{ formatPrice((item.product?.price || 0) * item.quantity) }}</p>
              </div>
            </div>

            <div class="border-t border-gray-100 pt-4 space-y-2">
              <div class="flex justify-between text-sm">
                <span class="text-gray-600">Subtotal</span>
                <span class="font-medium">₱{{ formatPrice(checkoutSubtotal) }}</span>
              </div>
              <div class="flex justify-between text-sm">
                <span class="text-gray-600">Shipping</span>
                <span class="font-medium">₱{{ formatPrice(shippingFee) }}</span>
              </div>
            </div>

            <div class="border-t border-gray-100 pt-4 mt-4">
              <div class="flex justify-between">
                <span class="font-semibold text-gray-900">Total</span>
                <span class="text-xl font-bold text-blue-600">₱{{ formatPrice(checkoutSubtotal + shippingFee) }}</span>
              </div>
            </div>

            <!-- Error Message -->
            <div v-if="error" class="mt-4 p-3 bg-red-50 border border-red-200 rounded-lg">
              <p class="text-red-600 text-sm">{{ error }}</p>
            </div>

            <button
              type="submit"
              :disabled="submitting || (!selectedAddressId && !isNewAddressValid)"
              class="w-full mt-6 flex items-center justify-center px-6 py-3 bg-blue-600 text-white font-semibold rounded-xl hover:bg-blue-700 transition-colors disabled:opacity-50 disabled:cursor-not-allowed"
            >
              {{ submitting ? 'Placing Order...' : 'Place Order' }}
            </button>

            <p class="text-center text-xs text-gray-500 mt-4">
              By placing your order, you agree to our Terms of Service
            </p>
          </div>
        </div>
      </form>
    </div>
  </div>
</template>

<script setup>
import { ref, computed, onMounted, h } from 'vue'
import { useRouter } from 'vue-router'
import { useCartStore } from '@/stores/cart'
import api from '@/services/api'

const router = useRouter()
const cartStore = useCartStore()

const addresses = ref([])
const selectedAddressId = ref(null)
const showNewAddress = ref(false)
const newAddress = ref({
  name: '',
  phone: '',
  address_line: '',
  city: '',
  province: '',
  zip_code: ''
})

// Only the items the patient ticked in the cart are ordered
const checkoutItems = computed(() =>
  cartStore.selectedItems.length ? cartStore.selectedItems : cartStore.items
)

const checkoutSubtotal = computed(() =>
  checkoutItems.value.reduce((sum, item) => {
    const price = item.unit_price
      || item.product?.effective_price
      || item.product?.discounted_price
      || item.product?.price
      || 0
    return sum + price * item.quantity
  }, 0)
)

const selectedPaymentMethod = ref('gcash')
const orderNotes = ref('')
const shippingFee = ref(100) // Default shipping
const submitting = ref(false)
const error = ref(null)

const paymentMethods = [
  {
    id: 'gcash',
    name: 'GCash',
    description: 'Pay using GCash e-wallet',
    icon: {
      render() {
        return h('svg', { fill: 'none', stroke: 'currentColor', viewBox: '0 0 24 24' }, [
          h('path', { 'stroke-linecap': 'round', 'stroke-linejoin': 'round', 'stroke-width': 2, d: 'M12 18h.01M8 21h8a2 2 0 002-2V5a2 2 0 00-2-2H8a2 2 0 00-2 2v14a2 2 0 002 2z' })
        ])
      }
    }
  },
  {
    id: 'paymaya',
    name: 'Maya',
    description: 'Pay using Maya e-wallet',
    icon: {
      render() {
        return h('svg', { fill: 'none', stroke: 'currentColor', viewBox: '0 0 24 24' }, [
          h('path', { 'stroke-linecap': 'round', 'stroke-linejoin': 'round', 'stroke-width': 2, d: 'M3 10h18M7 15h1m4 0h1m-7 4h12a3 3 0 003-3V8a3 3 0 00-3-3H6a3 3 0 00-3 3v8a3 3 0 003 3z' })
        ])
      }
    }
  },
  {
    id: 'card',
    name: 'Credit / Debit Card',
    description: 'Visa, Mastercard',
    icon: {
      render() {
        return h('svg', { fill: 'none', stroke: 'currentColor', viewBox: '0 0 24 24' }, [
          h('path', { 'stroke-linecap': 'round', 'stroke-linejoin': 'round', 'stroke-width': 2, d: 'M3 10h18M7 15h1m4 0h1m-7 4h12a3 3 0 003-3V8a3 3 0 00-3-3H6a3 3 0 00-3 3v8a3 3 0 003 3z' })
        ])
      }
    }
  },
]

const isNewAddressValid = computed(() => {
  return showNewAddress.value && 
    newAddress.value.name && 
    newAddress.value.phone && 
    newAddress.value.address_line && 
    newAddress.value.city && 
    newAddress.value.province
})

function formatPrice(price) {
  return Number(price || 0).toLocaleString('en-PH', { minimumFractionDigits: 2 })
}

async function loadAddresses() {
  try {
    const response = await api.get('/addresses')
    if (response.data.success) {
      addresses.value = response.data.data || []
      // Select default address
      const defaultAddr = addresses.value.find(a => a.is_default)
      if (defaultAddr) {
        selectedAddressId.value = defaultAddr.id
      } else if (addresses.value.length) {
        selectedAddressId.value = addresses.value[0].id
      }
    }
  } catch (err) {
    console.error('Failed to load addresses:', err)
  }
}

async function submitOrder() {
  if (cartStore.items.length === 0) {
    error.value = 'Your cart is empty'
    return
  }

  if (checkoutItems.value.length === 0) {
    error.value = 'Please select at least one item to checkout'
    return
  }

  try {
    submitting.value = true
    error.value = null

    let shippingData = {}
    
    if (selectedAddressId.value) {
      const addr = addresses.value.find(a => a.id === selectedAddressId.value)
      if (addr) {
        shippingData = {
          shipping_method: 'delivery',
          shipping_address: addr.address_line,
          shipping_city: addr.city,
          shipping_province: addr.province,
          shipping_postal_code: addr.postal_code,
          shipping_phone: addr.phone
        }
      }
    } else if (isNewAddressValid.value) {
      shippingData = {
        shipping_method: 'delivery',
        shipping_address: newAddress.value.address_line,
        shipping_city: newAddress.value.city,
        shipping_province: newAddress.value.province,
        shipping_postal_code: newAddress.value.zip_code,
        shipping_phone: newAddress.value.phone
      }
    } else {
      error.value = 'Please select or add a shipping address'
      return
    }

    const orderData = {
      payment_method: selectedPaymentMethod.value,
      customer_notes: orderNotes.value,
      cart_item_ids: checkoutItems.value.map(item => item.id),
      ...shippingData
    }

    // Use checkout endpoint
    const response = await api.post('/orders/checkout', orderData)

    if (response.data.success) {
      // Refresh the cart — unselected items stay for a later order
      try { await cartStore.fetchCart() } catch { cartStore.$reset() }

      const payment = response.data.data.payment
      const orderNumber = response.data.data.order?.order_number || response.data.data.order_number

      // If PayMongo session created, redirect to checkout
      if (payment?.checkout_url) {
        window.location.href = payment.checkout_url
        return
      }

      // Cash/fallback — go to order detail
      try {
        await router.push(`/my-orders/${orderNumber}`)
      } catch {
        window.location.href = `/my-orders/${orderNumber}`
      }
    } else {
      error.value = response.data.message || 'Failed to place order'
    }
  } catch (err) {
    console.error(err)
    error.value = err.response?.data?.message || err.message || 'Failed to place order'
  } finally {
    submitting.value = false
  }
}

onMounted(() => {
  if (cartStore.items.length === 0) {
    cartStore.fetchCart()
  }
  loadAddresses()
})
</script>
