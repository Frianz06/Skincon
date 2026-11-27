<template>
  <div class="pb-20 lg:pb-0">
    <!-- Header -->
    <div class="flex items-center justify-between mb-6">
      <div>
        <h1 class="text-2xl lg:text-3xl font-bold text-gray-900">Shopping Cart</h1>
        <p class="text-gray-500 mt-1">{{ cartStore.itemCount }} item{{ cartStore.itemCount !== 1 ? 's' : '' }} in your cart</p>
      </div>
      <button
        v-if="cartStore.items.length"
        @click="showClearConfirm = true"
        class="text-red-600 text-sm hover:underline"
      >
        Clear All
      </button>
    </div>

    <!-- Loading State -->
    <div v-if="cartStore.loading && !cartStore.items.length" class="space-y-4">
      <div v-for="i in 3" :key="i" class="bg-white border border-gray-200 rounded-xl p-4 animate-pulse">
        <div class="flex gap-4">
          <div class="h-20 w-20 bg-gray-200 rounded-lg"></div>
          <div class="flex-1">
            <div class="h-5 bg-gray-200 rounded w-3/4 mb-2"></div>
            <div class="h-4 bg-gray-200 rounded w-1/4"></div>
          </div>
        </div>
      </div>
    </div>

    <!-- Cart Items -->
    <div v-else-if="cartStore.items.length" class="grid grid-cols-1 lg:grid-cols-3 gap-6">
      <!-- Items List -->
      <div class="lg:col-span-2 space-y-4">
        <!-- Select all -->
        <div class="bg-white border border-gray-200 rounded-xl px-4 py-3 flex items-center gap-3">
          <input
            type="checkbox"
            :checked="cartStore.allSelected"
            @change="cartStore.toggleAll()"
            class="h-4 w-4 rounded border-gray-300 text-blue-600 focus:ring-blue-500"
          />
          <span class="text-sm font-medium text-gray-700">
            Select all items ({{ cartStore.selectedItems.length }} of {{ cartStore.items.length }} selected)
          </span>
        </div>

        <div
          v-for="item in cartStore.items"
          :key="item.id"
          class="bg-white border rounded-xl p-4 transition-colors"
          :class="cartStore.isSelected(item.id) ? 'border-blue-300 ring-1 ring-blue-100' : 'border-gray-200'"
        >
          <div class="flex gap-4">
            <!-- Selection checkbox -->
            <div class="flex items-start pt-1">
              <input
                type="checkbox"
                :checked="cartStore.isSelected(item.id)"
                @change="cartStore.toggleItem(item.id)"
                class="h-4 w-4 rounded border-gray-300 text-blue-600 focus:ring-blue-500"
              />
            </div>

            <!-- Product Image -->
            <router-link
              :to="`/discover/products/${item.product?.id}`"
              class="h-20 w-20 rounded-lg bg-gray-100 overflow-hidden flex-shrink-0"
            >
              <img
                v-if="item.product?.image_url || item.product?.image"
                :src="item.product.image_url || item.product.image"
                :alt="item.product.name"
                class="w-full h-full object-cover"
              />
              <div v-else class="w-full h-full flex items-center justify-center">
                <svg class="h-8 w-8 text-gray-300" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="1" d="M4 16l4.586-4.586a2 2 0 012.828 0L16 16m-2-2l1.586-1.586a2 2 0 012.828 0L20 14m-6-6h.01M6 20h12a2 2 0 002-2V6a2 2 0 00-2-2H6a2 2 0 00-2 2v12a2 2 0 002 2z" />
                </svg>
              </div>
            </router-link>

            <!-- Product Details -->
            <div class="flex-1 min-w-0">
              <router-link
                :to="`/discover/products/${item.product?.id}`"
                class="font-medium text-gray-900 hover:text-blue-600 line-clamp-2"
              >
                {{ item.product?.name }}
              </router-link>
              <p v-if="item.product?.brand" class="text-sm text-gray-500">{{ item.product.brand }}</p>
              <p v-if="item.product?.discounted_price && item.product.discounted_price < item.product.price" class="mt-1">
                <span class="text-xs text-gray-400 line-through">₱{{ formatPrice(item.product.price) }}</span>
                <span class="text-blue-600 font-semibold ml-1">₱{{ formatPrice(item.unit_price || item.product.discounted_price) }}</span>
              </p>
              <p v-else class="text-blue-600 font-semibold mt-1">₱{{ formatPrice(item.unit_price || item.product?.price) }}</p>
            </div>

            <!-- Quantity & Remove -->
            <div class="flex flex-col items-end justify-between">
              <button
                @click="removeItem(item.id)"
                class="text-gray-400 hover:text-red-500"
              >
                <svg class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 7l-.867 12.142A2 2 0 0116.138 21H7.862a2 2 0 01-1.995-1.858L5 7m5 4v6m4-6v6m1-10V4a1 1 0 00-1-1h-4a1 1 0 00-1 1v3M4 7h16" />
                </svg>
              </button>

              <div class="flex items-center gap-2">
                <button
                  @click="updateQuantity(item.id, item.quantity - 1)"
                  :disabled="item.quantity <= 1"
                  class="w-8 h-8 rounded-lg border border-gray-300 flex items-center justify-center hover:bg-gray-50 disabled:opacity-50"
                >
                  <svg class="h-4 w-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M20 12H4" />
                  </svg>
                </button>
                <span class="w-8 text-center font-medium">{{ item.quantity }}</span>
                <button
                  @click="updateQuantity(item.id, item.quantity + 1)"
                  :disabled="item.quantity >= (item.product?.stock_quantity || 99)"
                  class="w-8 h-8 rounded-lg border border-gray-300 flex items-center justify-center hover:bg-gray-50 disabled:opacity-50"
                >
                  <svg class="h-4 w-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 4v16m8-8H4" />
                  </svg>
                </button>
              </div>
            </div>
          </div>

          <!-- Item Subtotal -->
          <div class="mt-3 pt-3 border-t border-gray-100 flex justify-between text-sm">
            <span class="text-gray-500">Subtotal</span>
            <span class="font-semibold text-gray-900">₱{{ formatPrice((item.unit_price || item.product?.discounted_price || item.product?.price || 0) * item.quantity) }}</span>
          </div>
        </div>
      </div>

      <!-- Order Summary -->
      <div class="lg:col-span-1">
        <div class="bg-white border border-gray-200 rounded-xl p-6 sticky top-4">
          <h2 class="text-lg font-semibold text-gray-900 mb-4">Order Summary</h2>

          <div class="space-y-3 mb-4">
            <div class="flex justify-between text-sm">
              <span class="text-gray-600">Subtotal ({{ cartStore.selectedCount }} selected item{{ cartStore.selectedCount === 1 ? '' : 's' }})</span>
              <span class="font-medium">₱{{ formatPrice(cartStore.selectedSubtotal) }}</span>
            </div>
            <div class="flex justify-between text-sm">
              <span class="text-gray-600">Shipping</span>
              <span class="text-green-600">Calculated at checkout</span>
            </div>
          </div>

          <div class="border-t border-gray-100 pt-4 mb-6">
            <div class="flex justify-between">
              <span class="font-semibold text-gray-900">Estimated Total</span>
              <span class="text-xl font-bold text-blue-600">₱{{ formatPrice(cartStore.selectedSubtotal) }}</span>
            </div>
          </div>

          <router-link
            v-if="cartStore.selectedItems.length"
            to="/checkout"
            class="w-full flex items-center justify-center px-6 py-3 bg-blue-600 text-white font-semibold rounded-xl hover:bg-blue-700 transition-colors"
          >
            Checkout {{ cartStore.selectedItems.length }} item{{ cartStore.selectedItems.length > 1 ? 's' : '' }}
          </router-link>
          <button
            v-else
            disabled
            class="w-full flex items-center justify-center px-6 py-3 bg-blue-600 text-white font-semibold rounded-xl opacity-50 cursor-not-allowed"
          >
            Select items to checkout
          </button>

          <router-link
            to="/discover/products"
            class="w-full flex items-center justify-center px-6 py-3 mt-3 border border-gray-300 text-gray-700 font-medium rounded-xl hover:bg-gray-50 transition-colors"
          >
            Continue Shopping
          </router-link>
        </div>
      </div>
    </div>

    <!-- Empty State -->
    <div v-else class="bg-white border border-gray-200 rounded-xl p-12 text-center">
      <svg class="h-16 w-16 mx-auto text-gray-300 mb-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="1.5" d="M3 3h2l.4 2M7 13h10l4-8H5.4M7 13L5.4 5M7 13l-2.293 2.293c-.63.63-.184 1.707.707 1.707H17m0 0a2 2 0 100 4 2 2 0 000-4zm-8 2a2 2 0 11-4 0 2 2 0 014 0z" />
      </svg>
      <h3 class="text-lg font-medium text-gray-900 mb-2">Your cart is empty</h3>
      <p class="text-gray-500 mb-6">Browse our products and add items to your cart</p>
      <router-link
        to="/discover/products"
        class="inline-flex items-center px-6 py-3 bg-blue-600 text-white font-semibold rounded-xl hover:bg-blue-700 transition-colors"
      >
        Browse Products
      </router-link>
    </div>

    <!-- Clear Cart Confirmation -->
    <div v-if="showClearConfirm" class="fixed inset-0 z-50 overflow-y-auto" role="dialog" aria-modal="true" @keydown.esc="showClearConfirm = false">
      <div class="fixed inset-0 bg-black/50 backdrop-blur-sm" @click="showClearConfirm = false"></div>
      <div class="relative min-h-screen flex items-center justify-center p-4">
        <div class="relative bg-white rounded-xl shadow-xl p-6 w-full max-w-sm">
          <h3 class="text-lg font-semibold text-gray-900 mb-2">Clear Cart</h3>
          <p class="text-gray-600 mb-6">Are you sure you want to remove all items from your cart?</p>
          <div class="flex justify-end gap-3">
            <button @click="showClearConfirm = false" class="px-4 py-2 text-gray-600 border border-gray-300 rounded-lg hover:bg-gray-50 text-sm">Cancel</button>
            <button @click="clearCart" class="px-4 py-2 bg-red-600 text-white rounded-lg hover:bg-red-700 text-sm">Yes, Clear All</button>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import { useCartStore } from '@/stores/cart'
import { useToast } from '@/composables/useToast'

const cartStore = useCartStore()
const toast = useToast()

function formatPrice(price) {
  return Number(price || 0).toLocaleString('en-PH', { minimumFractionDigits: 2 })
}

async function updateQuantity(itemId, quantity) {
  if (quantity < 1) return
  await cartStore.updateItemQuantity(itemId, quantity)
}

async function removeItem(itemId) {
  await cartStore.removeItem(itemId)
}

const showClearConfirm = ref(false)

async function clearCart() {
  await cartStore.clearCart()
  showClearConfirm.value = false
  toast.success('Cart cleared successfully.')
}

onMounted(() => {
  cartStore.fetchCart()
})
</script>
