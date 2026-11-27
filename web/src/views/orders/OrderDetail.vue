<template>
  <div class="p-6">
    <!-- Loading State -->
    <div v-if="loading" class="flex justify-center items-center py-12">
      <div class="animate-spin rounded-full h-8 w-8 border-4 border-blue-500 border-t-transparent"></div>
    </div>

    <!-- Error State -->
    <div v-else-if="error" class="bg-red-50 text-red-600 p-4 rounded-lg">
      {{ error }}
    </div>

    <!-- Order Details -->
    <template v-else-if="order">
      <!-- Header -->
      <div class="mb-6 flex flex-col sm:flex-row sm:items-center sm:justify-between gap-4">
        <div>
          <div class="flex items-center gap-3">
            <router-link to="/orders" class="text-gray-500 hover:text-gray-700">
              <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 19l-7-7 7-7" />
              </svg>
            </router-link>
            <h1 class="text-2xl font-bold text-gray-900">{{ order.order_number }}</h1>
            <span :class="getStatusBadgeClass(order.status)" class="px-3 py-1 text-sm font-medium rounded-full">
              {{ formatStatus(order.status) }}
            </span>
          </div>
          <p class="text-gray-500 mt-1">Placed on {{ formatDate(order.created_at) }}</p>
        </div>
        <div class="flex gap-2 flex-wrap">
          <!-- Action Buttons based on status -->
          <button
            v-if="order.status === 'pending'"
            @click="pendingAction = { fn: confirmOrder, title: 'Confirm Order', message: 'Confirm this order?' }"
            :disabled="actionLoading"
            class="px-4 py-2 bg-green-600 text-white rounded-lg hover:bg-green-700 disabled:opacity-50 flex items-center gap-2"
          >
            <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7" />
            </svg>
            Confirm Order
          </button>
          
          <button
            v-if="order.status === 'pending'"
            @click="openRejectModal"
            :disabled="actionLoading"
            class="px-4 py-2 bg-red-600 text-white rounded-lg hover:bg-red-700 disabled:opacity-50 flex items-center gap-2"
          >
            <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12" />
            </svg>
            Reject
          </button>

          <button
            v-if="order.status === 'confirmed'"
            @click="pendingAction = { fn: processOrder, title: 'Process Order', message: 'Start processing this order?' }"
            :disabled="actionLoading"
            class="px-4 py-2 bg-blue-600 text-white rounded-lg hover:bg-blue-700 disabled:opacity-50 flex items-center gap-2"
          >
            <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 4v5h.582m15.356 2A8.001 8.001 0 004.582 9m0 0H9m11 11v-5h-.581m0 0a8.003 8.003 0 01-15.357-2m15.357 2H15" />
            </svg>
            Start Processing
          </button>

          <button
            v-if="order.status === 'processing'"
            @click="openShipModal"
            :disabled="actionLoading"
            class="px-4 py-2 bg-indigo-600 text-white rounded-lg hover:bg-indigo-700 disabled:opacity-50 flex items-center gap-2"
          >
            <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 8h14M5 8a2 2 0 110-4h14a2 2 0 110 4M5 8v10a2 2 0 002 2h10a2 2 0 002-2V8" />
            </svg>
            Mark as Shipped
          </button>

          <button
            v-if="order.status === 'shipped'"
            @click="pendingAction = { fn: deliverOrder, title: 'Mark Delivered', message: 'Mark this order as delivered?' }"
            :disabled="actionLoading"
            class="px-4 py-2 bg-green-600 text-white rounded-lg hover:bg-green-700 disabled:opacity-50 flex items-center gap-2"
          >
            <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z" />
            </svg>
            Mark Delivered
          </button>

          <button
            v-if="order.status === 'delivered'"
            @click="pendingAction = { fn: completeOrder, title: 'Complete Order', message: 'Complete this order?' }"
            :disabled="actionLoading"
            class="px-4 py-2 bg-emerald-600 text-white rounded-lg hover:bg-emerald-700 disabled:opacity-50 flex items-center gap-2"
          >
            <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7" />
            </svg>
            Complete Order
          </button>

          <button
            v-if="!['cancelled', 'completed', 'refunded'].includes(order.status)"
            @click="openPaymentModal"
            :disabled="actionLoading"
            class="px-4 py-2 border border-gray-300 text-gray-700 rounded-lg hover:bg-gray-50 disabled:opacity-50 flex items-center gap-2"
          >
            <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17 9V7a2 2 0 00-2-2H5a2 2 0 00-2 2v6a2 2 0 002 2h2m2 4h10a2 2 0 002-2v-6a2 2 0 00-2-2H9a2 2 0 00-2 2v6a2 2 0 002 2zm7-5a2 2 0 11-4 0 2 2 0 014 0z" />
            </svg>
            Update Payment
          </button>
        </div>
      </div>

      <div class="grid grid-cols-1 lg:grid-cols-3 gap-6">
        <!-- Left Column: Order Items & Shipping -->
        <div class="lg:col-span-2 space-y-6">
          <!-- Order Items -->
          <div class="bg-white rounded-lg shadow">
            <div class="p-4 border-b border-gray-200">
              <h2 class="text-lg font-semibold">Order Items ({{ order.items?.length || 0 }})</h2>
            </div>
            <div class="divide-y divide-gray-200">
              <div v-for="item in order.items" :key="item.id" class="p-4 flex gap-4">
                <div class="w-16 h-16 bg-gray-100 rounded-lg flex-shrink-0 overflow-hidden">
                  <img
                    v-if="item.product_image"
                    :src="fixImageUrl(item.product_image)"
                    :alt="item.product_name"
                    class="w-full h-full object-cover"
                    @error="handleImageError"
                  />
                  <div v-else class="w-full h-full flex items-center justify-center text-gray-400">
                    <svg class="w-8 h-8" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                      <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M20 7l-8-4-8 4m16 0l-8 4m8-4v10l-8 4m0-10L4 7m8 4v10M4 7v10l8 4" />
                    </svg>
                  </div>
                </div>
                <div class="flex-1">
                  <h3 class="font-medium text-gray-900">{{ item.product_name }}</h3>
                  <p class="text-sm text-gray-500">SKU: {{ item.product_sku }}</p>
                  <div class="mt-1 flex items-center justify-between">
                    <span class="text-sm text-gray-600">₱{{ formatNumber(item.unit_price) }} × {{ item.quantity }}</span>
                    <span class="font-semibold">₱{{ formatNumber(item.total_price) }}</span>
                  </div>
                </div>
              </div>
            </div>
          </div>

          <!-- Shipping Information -->
          <div class="bg-white rounded-lg shadow">
            <div class="p-4 border-b border-gray-200">
              <h2 class="text-lg font-semibold">Shipping Information</h2>
            </div>
            <div class="p-4 space-y-4">
              <div class="flex justify-between">
                <span class="text-gray-500">Method</span>
                <span class="font-medium capitalize">{{ order.shipping_method }}</span>
              </div>
              <template v-if="order.shipping_method === 'delivery'">
                <div class="flex justify-between">
                  <span class="text-gray-500">Address</span>
                  <span class="text-right">{{ order.shipping_address || 'N/A' }}</span>
                </div>
                <div class="flex justify-between">
                  <span class="text-gray-500">City</span>
                  <span>{{ order.shipping_city || 'N/A' }}</span>
                </div>
                <div class="flex justify-between">
                  <span class="text-gray-500">Province</span>
                  <span>{{ order.shipping_province || 'N/A' }}</span>
                </div>
                <div class="flex justify-between">
                  <span class="text-gray-500">Postal Code</span>
                  <span>{{ order.shipping_postal_code || 'N/A' }}</span>
                </div>
              </template>
              <div class="flex justify-between">
                <span class="text-gray-500">Phone</span>
                <span>{{ order.shipping_phone || 'N/A' }}</span>
              </div>
              <div v-if="order.tracking_number" class="flex justify-between">
                <span class="text-gray-500">Tracking Number</span>
                <span class="font-mono text-blue-600">{{ order.tracking_number }}</span>
              </div>
              <div v-if="order.customer_notes" class="border-t pt-4 mt-4">
                <span class="text-gray-500 block mb-1">Customer Notes</span>
                <p class="text-gray-700 bg-gray-50 p-3 rounded-lg">{{ order.customer_notes }}</p>
              </div>
            </div>
          </div>

          <!-- Order Timeline -->
          <div class="bg-white rounded-lg shadow">
            <div class="p-4 border-b border-gray-200">
              <h2 class="text-lg font-semibold">Order Timeline</h2>
            </div>
            <div class="p-4">
              <div class="space-y-4">
                <div class="flex items-start gap-3">
                  <div class="w-8 h-8 rounded-full bg-green-100 flex items-center justify-center flex-shrink-0">
                    <svg class="w-4 h-4 text-green-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                      <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7" />
                    </svg>
                  </div>
                  <div>
                    <p class="font-medium">Order Placed</p>
                    <p class="text-sm text-gray-500">{{ formatDateTime(order.created_at) }}</p>
                  </div>
                </div>
                
                <div v-if="order.confirmed_at" class="flex items-start gap-3">
                  <div class="w-8 h-8 rounded-full bg-blue-100 flex items-center justify-center flex-shrink-0">
                    <svg class="w-4 h-4 text-blue-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                      <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z" />
                    </svg>
                  </div>
                  <div>
                    <p class="font-medium">Order Confirmed</p>
                    <p class="text-sm text-gray-500">{{ formatDateTime(order.confirmed_at) }}</p>
                  </div>
                </div>

                <div v-if="order.processing_at" class="flex items-start gap-3">
                  <div class="w-8 h-8 rounded-full bg-purple-100 flex items-center justify-center flex-shrink-0">
                    <svg class="w-4 h-4 text-purple-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                      <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 4v5h.582m15.356 2A8.001 8.001 0 004.582 9m0 0H9m11 11v-5h-.581m0 0a8.003 8.003 0 01-15.357-2m15.357 2H15" />
                    </svg>
                  </div>
                  <div>
                    <p class="font-medium">Processing Started</p>
                    <p class="text-sm text-gray-500">{{ formatDateTime(order.processing_at) }}</p>
                  </div>
                </div>

                <div v-if="order.shipped_at" class="flex items-start gap-3">
                  <div class="w-8 h-8 rounded-full bg-indigo-100 flex items-center justify-center flex-shrink-0">
                    <svg class="w-4 h-4 text-indigo-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                      <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 8h14M5 8a2 2 0 110-4h14a2 2 0 110 4M5 8v10a2 2 0 002 2h10a2 2 0 002-2V8" />
                    </svg>
                  </div>
                  <div>
                    <p class="font-medium">Order Shipped</p>
                    <p class="text-sm text-gray-500">{{ formatDateTime(order.shipped_at) }}</p>
                  </div>
                </div>

                <div v-if="order.delivered_at" class="flex items-start gap-3">
                  <div class="w-8 h-8 rounded-full bg-green-100 flex items-center justify-center flex-shrink-0">
                    <svg class="w-4 h-4 text-green-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                      <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7" />
                    </svg>
                  </div>
                  <div>
                    <p class="font-medium">Order Delivered</p>
                    <p class="text-sm text-gray-500">{{ formatDateTime(order.delivered_at) }}</p>
                  </div>
                </div>

                <div v-if="order.completed_at" class="flex items-start gap-3">
                  <div class="w-8 h-8 rounded-full bg-emerald-100 flex items-center justify-center flex-shrink-0">
                    <svg class="w-4 h-4 text-emerald-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                      <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4M7.835 4.697a3.42 3.42 0 001.946-.806 3.42 3.42 0 014.438 0 3.42 3.42 0 001.946.806 3.42 3.42 0 013.138 3.138 3.42 3.42 0 00.806 1.946 3.42 3.42 0 010 4.438 3.42 3.42 0 00-.806 1.946 3.42 3.42 0 01-3.138 3.138 3.42 3.42 0 00-1.946.806 3.42 3.42 0 01-4.438 0 3.42 3.42 0 00-1.946-.806 3.42 3.42 0 01-3.138-3.138 3.42 3.42 0 00-.806-1.946 3.42 3.42 0 010-4.438 3.42 3.42 0 00.806-1.946 3.42 3.42 0 013.138-3.138z" />
                    </svg>
                  </div>
                  <div>
                    <p class="font-medium">Order Completed</p>
                    <p class="text-sm text-gray-500">{{ formatDateTime(order.completed_at) }}</p>
                  </div>
                </div>

                <div v-if="order.cancelled_at" class="flex items-start gap-3">
                  <div class="w-8 h-8 rounded-full bg-red-100 flex items-center justify-center flex-shrink-0">
                    <svg class="w-4 h-4 text-red-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                      <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12" />
                    </svg>
                  </div>
                  <div>
                    <p class="font-medium text-red-600">Order Cancelled</p>
                    <p class="text-sm text-gray-500">{{ formatDateTime(order.cancelled_at) }}</p>
                    <p v-if="order.cancellation_reason" class="text-sm text-red-600 mt-1">
                      Reason: {{ order.cancellation_reason }}
                    </p>
                  </div>
                </div>
              </div>
            </div>
          </div>
        </div>

        <!-- Right Column: Customer & Payment -->
        <div class="space-y-6">
          <!-- Customer Information -->
          <div class="bg-white rounded-lg shadow">
            <div class="p-4 border-b border-gray-200">
              <h2 class="text-lg font-semibold">Customer</h2>
            </div>
            <div class="p-4">
              <div class="flex items-center gap-3 mb-4">
                <div class="w-12 h-12 rounded-full bg-blue-100 flex items-center justify-center">
                  <span class="text-blue-600 font-bold text-lg">
                    {{ order.customer?.name?.charAt(0).toUpperCase() || '?' }}
                  </span>
                </div>
                <div>
                  <p class="font-medium">{{ order.customer?.name || 'N/A' }}</p>
                  <p class="text-sm text-gray-500">{{ order.customer?.email || 'N/A' }}</p>
                </div>
              </div>
            </div>
          </div>

          <!-- Payment Summary -->
          <div class="bg-white rounded-lg shadow">
            <div class="p-4 border-b border-gray-200 flex items-center justify-between">
              <h2 class="text-lg font-semibold">Payment</h2>
              <span :class="getPaymentBadgeClass(order.payment_status)" class="px-2 py-1 text-xs font-medium rounded-full">
                {{ formatPaymentStatus(order.payment_status) }}
              </span>
            </div>
            <div class="p-4 space-y-3">
              <div class="flex justify-between text-gray-600">
                <span>Subtotal</span>
                <span>₱{{ formatNumber(order.subtotal) }}</span>
              </div>
              <div class="flex justify-between text-gray-600">
                <span>Shipping</span>
                <span>₱{{ formatNumber(order.shipping_fee) }}</span>
              </div>
              <div class="border-t pt-3 flex justify-between font-semibold text-lg">
                <span>Total</span>
                <span class="text-blue-600">₱{{ formatNumber(order.total_amount) }}</span>
              </div>
              <div v-if="order.payment_method" class="pt-2 text-sm text-gray-500">
                Payment Method: <span class="capitalize">{{ order.payment_method }}</span>
              </div>
              <div v-if="order.paid_at" class="text-sm text-green-600">
                Paid on {{ formatDateTime(order.paid_at) }}
              </div>
            </div>
          </div>

          <!-- Clinic Information -->
          <div v-if="order.clinic" class="bg-white rounded-lg shadow">
            <div class="p-4 border-b border-gray-200">
              <h2 class="text-lg font-semibold">Clinic</h2>
            </div>
            <div class="p-4">
              <p class="font-medium">{{ order.clinic.name }}</p>
            </div>
          </div>
        </div>
      </div>
    </template>

    <!-- Ship Modal -->
    <div v-if="showShipModal" class="fixed inset-0 bg-black/50 flex items-center justify-center z-50">
      <div class="bg-white rounded-lg shadow-xl w-full max-w-md mx-4">
        <div class="p-6">
          <h3 class="text-lg font-semibold mb-4">Ship Order</h3>
          <div class="mb-4">
            <label class="block text-sm font-medium text-gray-700 mb-1">Tracking Number (Optional)</label>
            <input
              v-model="trackingNumber"
              type="text"
              placeholder="Enter tracking number..."
              class="w-full px-4 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
            />
          </div>
          <div class="flex gap-3 justify-end">
            <button @click="closeShipModal" class="px-4 py-2 border border-gray-300 rounded-lg text-gray-700 hover:bg-gray-50">
              Cancel
            </button>
            <button @click="shipOrder" :disabled="actionLoading" class="px-4 py-2 bg-blue-600 text-white rounded-lg hover:bg-blue-700 disabled:opacity-50">
              {{ actionLoading ? 'Shipping...' : 'Confirm Ship' }}
            </button>
          </div>
        </div>
      </div>
    </div>

    <!-- Reject Modal -->
    <div v-if="showRejectModal" class="fixed inset-0 bg-black/50 flex items-center justify-center z-50">
      <div class="bg-white rounded-lg shadow-xl w-full max-w-md mx-4">
        <div class="p-6">
          <h3 class="text-lg font-semibold mb-4 text-red-600">Reject Order</h3>
          <div class="mb-4">
            <label class="block text-sm font-medium text-gray-700 mb-1">Reason for rejection *</label>
            <textarea
              v-model="rejectReason"
              rows="3"
              placeholder="Enter reason..."
              class="w-full px-4 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-red-500 focus:border-red-500"
            ></textarea>
          </div>
          <div class="flex gap-3 justify-end">
            <button @click="closeRejectModal" class="px-4 py-2 border border-gray-300 rounded-lg text-gray-700 hover:bg-gray-50">
              Cancel
            </button>
            <button @click="rejectOrder" :disabled="actionLoading || !rejectReason" class="px-4 py-2 bg-red-600 text-white rounded-lg hover:bg-red-700 disabled:opacity-50">
              {{ actionLoading ? 'Rejecting...' : 'Reject Order' }}
            </button>
          </div>
        </div>
      </div>
    </div>

    <!-- Payment Modal -->
    <div v-if="showPaymentModal" class="fixed inset-0 bg-black/50 flex items-center justify-center z-50">
      <div class="bg-white rounded-lg shadow-xl w-full max-w-md mx-4">
        <div class="p-6">
          <h3 class="text-lg font-semibold mb-4">Update Payment Status</h3>
          <div class="mb-4 space-y-2">
            <label class="flex items-center gap-3 p-3 border rounded-lg cursor-pointer hover:bg-gray-50" :class="{ 'border-green-500 bg-green-50': selectedPaymentStatus === 'paid' }">
              <input type="radio" v-model="selectedPaymentStatus" value="paid" class="text-green-600" />
              <span class="font-medium text-green-700">Paid</span>
            </label>
            <label class="flex items-center gap-3 p-3 border rounded-lg cursor-pointer hover:bg-gray-50" :class="{ 'border-orange-500 bg-orange-50': selectedPaymentStatus === 'unpaid' }">
              <input type="radio" v-model="selectedPaymentStatus" value="unpaid" class="text-orange-600" />
              <span class="font-medium text-orange-700">Unpaid</span>
            </label>
            <label class="flex items-center gap-3 p-3 border rounded-lg cursor-pointer hover:bg-gray-50" :class="{ 'border-gray-500 bg-gray-100': selectedPaymentStatus === 'refunded' }">
              <input type="radio" v-model="selectedPaymentStatus" value="refunded" class="text-gray-600" />
              <span class="font-medium text-gray-700">Refunded</span>
            </label>
          </div>
          <div class="flex gap-3 justify-end">
            <button @click="closePaymentModal" class="px-4 py-2 border border-gray-300 rounded-lg text-gray-700 hover:bg-gray-50">
              Cancel
            </button>
            <button @click="updatePaymentStatus" :disabled="actionLoading" class="px-4 py-2 bg-blue-600 text-white rounded-lg hover:bg-blue-700 disabled:opacity-50">
              {{ actionLoading ? 'Updating...' : 'Update' }}
            </button>
          </div>
        </div>
      </div>
    </div>
    <!-- Generic Action Confirmation Modal -->
    <div v-if="pendingAction" class="fixed inset-0 z-50 overflow-y-auto" role="dialog" aria-modal="true" @keydown.esc="pendingAction = null">
      <div class="fixed inset-0 bg-black/50 backdrop-blur-sm" @click="pendingAction = null"></div>
      <div class="relative min-h-screen flex items-center justify-center p-4">
        <div class="relative bg-white rounded-xl shadow-xl p-6 w-full max-w-sm">
          <h3 class="text-lg font-semibold text-gray-900 mb-2">{{ pendingAction.title }}</h3>
          <p class="text-gray-600 mb-6">{{ pendingAction.message }}</p>
          <div class="flex justify-end gap-3">
            <button @click="pendingAction = null" class="px-4 py-2 text-gray-600 border border-gray-300 rounded-lg hover:bg-gray-50 text-sm">Cancel</button>
            <button @click="pendingAction.fn()" :disabled="actionLoading" class="px-4 py-2 bg-blue-600 text-white rounded-lg hover:bg-blue-700 disabled:opacity-50 text-sm">
              {{ actionLoading ? 'Processing...' : 'Confirm' }}
            </button>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import orderService from '@/services/order'
import { useToast } from '@/composables/useToast'

const route = useRoute()
const router = useRouter()
const toast = useToast()

const order = ref(null)
const loading = ref(true)
const error = ref(null)
const actionLoading = ref(false)

const showShipModal = ref(false)
const trackingNumber = ref('')

const showRejectModal = ref(false)
const rejectReason = ref('')

const showPaymentModal = ref(false)
const pendingAction = ref(null)
const selectedPaymentStatus = ref('')

onMounted(() => {
  loadOrder()
})

async function loadOrder() {
  loading.value = true
  error.value = null
  try {
    const response = await orderService.getOrder(route.params.orderNumber)
    if (response.success) {
      order.value = response.data
    }
  } catch (err) {
    error.value = err.response?.data?.message || 'Failed to load order'
  } finally {
    loading.value = false
  }
}

async function confirmOrder() {
  actionLoading.value = true
  try {
    await orderService.confirmOrder(order.value.order_number)
    toast.success('Order confirmed successfully.')
    await loadOrder()
  } catch (err) {
    toast.error(err.response?.data?.message || 'Failed to confirm order')
  } finally {
    actionLoading.value = false
    pendingAction.value = null
  }
}

async function processOrder() {
  actionLoading.value = true
  try {
    await orderService.processOrder(order.value.order_number)
    toast.success('Order is now being processed.')
    await loadOrder()
  } catch (err) {
    toast.error(err.response?.data?.message || 'Failed to process order')
  } finally {
    actionLoading.value = false
    pendingAction.value = null
  }
}

function openShipModal() {
  trackingNumber.value = ''
  showShipModal.value = true
}

function closeShipModal() {
  showShipModal.value = false
}

async function shipOrder() {
  actionLoading.value = true
  try {
    await orderService.shipOrder(order.value.order_number, trackingNumber.value || null)
    closeShipModal()
    toast.success('Order shipped successfully.')
    await loadOrder()
  } catch (err) {
    toast.error(err.response?.data?.message || 'Failed to ship order')
  } finally {
    actionLoading.value = false
  }
}

async function deliverOrder() {
  actionLoading.value = true
  try {
    await orderService.deliverOrder(order.value.order_number)
    toast.success('Order marked as delivered.')
    await loadOrder()
  } catch (err) {
    toast.error(err.response?.data?.message || 'Failed to mark as delivered')
  } finally {
    actionLoading.value = false
    pendingAction.value = null
  }
}

async function completeOrder() {
  actionLoading.value = true
  try {
    await orderService.completeOrder(order.value.order_number)
    toast.success('Order completed successfully.')
    await loadOrder()
  } catch (err) {
    toast.error(err.response?.data?.message || 'Failed to complete order')
  } finally {
    actionLoading.value = false
    pendingAction.value = null
  }
}

function openRejectModal() {
  rejectReason.value = ''
  showRejectModal.value = true
}

function closeRejectModal() {
  showRejectModal.value = false
}

async function rejectOrder() {
  if (!rejectReason.value) return
  actionLoading.value = true
  try {
    await orderService.rejectOrder(order.value.order_number, rejectReason.value)
    closeRejectModal()
    toast.success('Order rejected.')
    await loadOrder()
  } catch (err) {
    toast.error(err.response?.data?.message || 'Failed to reject order')
  } finally {
    actionLoading.value = false
  }
}

function openPaymentModal() {
  selectedPaymentStatus.value = order.value.payment_status
  showPaymentModal.value = true
}

function closePaymentModal() {
  showPaymentModal.value = false
}

async function updatePaymentStatus() {
  actionLoading.value = true
  try {
    await orderService.updatePaymentStatus(order.value.order_number, selectedPaymentStatus.value)
    closePaymentModal()
    toast.success('Payment status updated.')
    await loadOrder()
  } catch (err) {
    toast.error(err.response?.data?.message || 'Failed to update payment status')
  } finally {
    actionLoading.value = false
  }
}

function formatNumber(num) {
  return Number(num).toLocaleString('en-PH', { minimumFractionDigits: 2, maximumFractionDigits: 2 })
}

function formatDate(dateStr) {
  return new Date(dateStr).toLocaleDateString('en-PH', {
    month: 'short',
    day: 'numeric',
    year: 'numeric'
  })
}

function formatDateTime(dateStr) {
  if (!dateStr) return ''
  return new Date(dateStr).toLocaleDateString('en-PH', {
    month: 'short',
    day: 'numeric',
    year: 'numeric',
    hour: '2-digit',
    minute: '2-digit'
  })
}

function formatStatus(status) {
  const map = {
    pending: 'Pending',
    confirmed: 'Confirmed',
    processing: 'Processing',
    shipped: 'Shipped',
    delivered: 'Delivered',
    completed: 'Completed',
    cancelled: 'Cancelled',
    refunded: 'Refunded'
  }
  return map[status] || status
}

function formatPaymentStatus(status) {
  const map = {
    unpaid: 'Unpaid',
    paid: 'Paid',
    refunded: 'Refunded',
    partial_refund: 'Partial Refund'
  }
  return map[status] || status
}

function getStatusBadgeClass(status) {
  const classes = {
    pending: 'bg-orange-100 text-orange-800',
    confirmed: 'bg-blue-100 text-blue-800',
    processing: 'bg-purple-100 text-purple-800',
    shipped: 'bg-indigo-100 text-indigo-800',
    delivered: 'bg-green-100 text-green-800',
    completed: 'bg-green-100 text-green-800',
    cancelled: 'bg-red-100 text-red-800',
    refunded: 'bg-gray-100 text-gray-800'
  }
  return classes[status] || 'bg-gray-100 text-gray-800'
}

function getPaymentBadgeClass(status) {
  const classes = {
    unpaid: 'bg-orange-100 text-orange-800',
    paid: 'bg-green-100 text-green-800',
    refunded: 'bg-gray-100 text-gray-800',
    partial_refund: 'bg-yellow-100 text-yellow-800'
  }
  return classes[status] || 'bg-gray-100 text-gray-800'
}

function fixImageUrl(url) {
  if (!url) return ''
  // Replace Android emulator localhost (10.0.2.2) with actual localhost
  return url.replace('http://10.0.2.2:8000', 'http://localhost:8000')
}

function handleImageError(event) {
  // Hide broken image and show placeholder instead
  event.target.style.display = 'none'
  if (event.target.nextElementSibling) {
    event.target.nextElementSibling.style.display = 'flex'
  }
}
</script>
