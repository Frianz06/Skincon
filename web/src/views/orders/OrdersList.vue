<template>
  <div class="p-6">
    <!-- Page Header -->
    <div class="mb-6">
      <h1 class="text-2xl font-bold text-gray-900">Orders Management</h1>
      <p class="text-gray-600">Manage and track customer orders</p>
    </div>

    <!-- Statistics Cards -->
    <div class="grid grid-cols-2 md:grid-cols-3 lg:grid-cols-5 gap-4 mb-6">
      <div class="bg-white rounded-lg shadow p-6">
        <div class="flex items-center">
          <div class="p-3 rounded-full bg-orange-100 text-orange-600">
            <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8v4l3 3m6-3a9 9 0 11-18 0 9 9 0 0118 0z" />
            </svg>
          </div>
          <div class="ml-4">
            <p class="text-sm text-gray-500">Pending</p>
            <p class="text-2xl font-bold text-gray-900">{{ stats.pending || 0 }}</p>
          </div>
        </div>
      </div>

      <div class="bg-white rounded-lg shadow p-6">
        <div class="flex items-center">
          <div class="p-3 rounded-full bg-blue-100 text-blue-600">
            <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 4v5h.582m15.356 2A8.001 8.001 0 004.582 9m0 0H9m11 11v-5h-.581m0 0a8.003 8.003 0 01-15.357-2m15.357 2H15" />
            </svg>
          </div>
          <div class="ml-4">
            <p class="text-sm text-gray-500">Processing</p>
            <p class="text-2xl font-bold text-gray-900">{{ stats.processing || 0 }}</p>
          </div>
        </div>
      </div>

      <div class="bg-white rounded-lg shadow p-6">
        <div class="flex items-center">
          <div class="p-3 rounded-full bg-purple-100 text-purple-600">
            <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M13 16V6a1 1 0 00-1-1H4a1 1 0 00-1 1v10a1 1 0 001 1h1m8-1a1 1 0 01-1 1H9m4-1V8a1 1 0 011-1h2.586a1 1 0 01.707.293l3.414 3.414a1 1 0 01.293.707V16a1 1 0 01-1 1h-1m-6-1a1 1 0 001 1h1M5 17a2 2 0 104 0m-4 0a2 2 0 114 0m6 0a2 2 0 104 0m-4 0a2 2 0 114 0" />
            </svg>
          </div>
          <div class="ml-4">
            <p class="text-sm text-gray-500">Shipped</p>
            <p class="text-2xl font-bold text-gray-900">{{ stats.shipped || 0 }}</p>
          </div>
        </div>
      </div>

      <div class="bg-white rounded-lg shadow p-6">
        <div class="flex items-center">
          <div class="p-3 rounded-full bg-green-100 text-green-600">
            <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z" />
            </svg>
          </div>
          <div class="ml-4">
            <p class="text-sm text-gray-500">Completed</p>
            <p class="text-2xl font-bold text-gray-900">{{ stats.completed_this_week || 0 }}</p>
          </div>
        </div>
      </div>

      <div class="bg-white rounded-lg shadow p-6">
        <div class="flex items-center">
          <div class="p-3 rounded-full bg-emerald-100 text-emerald-600">
            <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8c-1.657 0-3 .895-3 2s1.343 2 3 2 3 .895 3 2-1.343 2-3 2m0-8c1.11 0 2.08.402 2.599 1M12 8V7m0 1v8m0 0v1m0-1c-1.11 0-2.08-.402-2.599-1M21 12a9 9 0 11-18 0 9 9 0 0118 0z" />
            </svg>
          </div>
          <div class="ml-4">
            <p class="text-sm text-gray-500">Revenue</p>
            <p class="text-2xl font-bold text-gray-900">₱{{ formatNumber(stats.revenue_this_month || 0) }}</p>
          </div>
        </div>
      </div>
    </div>

    <!-- Filters -->
    <div class="bg-white rounded-lg shadow mb-6 p-4">
      <div class="flex flex-wrap gap-4">
        <!-- Search -->
        <div class="flex-1 min-w-[200px]">
          <input
            v-model="filters.search"
            type="text"
            placeholder="Search order number or customer..."
            class="w-full px-4 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
            @input="debouncedSearch"
          />
        </div>

        <!-- Status Filter -->
        <select
          v-model="filters.status"
          class="px-4 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
          @change="loadOrders"
        >
          <option value="">All Status</option>
          <option value="pending">Pending</option>
          <option value="confirmed">Confirmed</option>
          <option value="processing">Processing</option>
          <option value="shipped">Shipped</option>
          <option value="delivered">Delivered</option>
          <option value="completed">Completed</option>
          <option value="cancelled">Cancelled</option>
        </select>

        <!-- Payment Status Filter -->
        <select
          v-model="filters.payment_status"
          class="px-4 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
          @change="loadOrders"
        >
          <option value="">All Payment</option>
          <option value="unpaid">Unpaid</option>
          <option value="paid">Paid</option>
          <option value="refunded">Refunded</option>
        </select>

        <!-- Refresh Button -->
        <button
          @click="refreshAll"
          class="px-4 py-2 bg-gray-100 text-gray-700 rounded-lg hover:bg-gray-200 transition-colors"
        >
          <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 4v5h.582m15.356 2A8.001 8.001 0 004.582 9m0 0H9m11 11v-5h-.581m0 0a8.003 8.003 0 01-15.357-2m15.357 2H15" />
          </svg>
        </button>
      </div>
    </div>

    <!-- Orders Table -->
    <div class="bg-white rounded-lg shadow overflow-hidden">
      <div v-if="loading" class="p-8 text-center">
        <div class="inline-block animate-spin rounded-full h-8 w-8 border-4 border-blue-500 border-t-transparent"></div>
        <p class="mt-2 text-gray-500">Loading orders...</p>
      </div>

      <div v-else-if="orders.length === 0" class="p-8 text-center">
        <svg class="mx-auto h-12 w-12 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5H7a2 2 0 00-2 2v12a2 2 0 002 2h10a2 2 0 002-2V7a2 2 0 00-2-2h-2M9 5a2 2 0 002 2h2a2 2 0 002-2M9 5a2 2 0 012-2h2a2 2 0 012 2" />
        </svg>
        <p class="mt-2 text-gray-500">No orders found</p>
      </div>

      <table v-else class="min-w-full divide-y divide-gray-200">
        <thead class="bg-gray-50">
          <tr>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Order</th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Customer</th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Items</th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Total</th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Payment</th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Status</th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Date</th>
            <th class="px-6 py-3 text-right text-xs font-medium text-gray-500 uppercase tracking-wider">Actions</th>
          </tr>
        </thead>
        <tbody class="bg-white divide-y divide-gray-200">
          <tr v-for="order in orders" :key="order.id" class="hover:bg-gray-50">
            <td class="px-6 py-4 whitespace-nowrap">
              <router-link
                :to="`/orders/${order.order_number}`"
                class="text-blue-600 hover:text-blue-800 font-medium"
              >
                {{ order.order_number }}
              </router-link>
              <p class="text-xs text-gray-500">{{ order.shipping_method }}</p>
            </td>
            <td class="px-6 py-4 whitespace-nowrap">
              <div class="text-sm text-gray-900">{{ order.customer?.name || 'N/A' }}</div>
              <div class="text-xs text-gray-500">{{ order.customer?.email || '' }}</div>
            </td>
            <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-500">
              {{ order.item_count }} item{{ order.item_count > 1 ? 's' : '' }}
            </td>
            <td class="px-6 py-4 whitespace-nowrap">
              <div class="text-sm font-medium text-gray-900">₱{{ formatNumber(order.total_amount) }}</div>
            </td>
            <td class="px-6 py-4 whitespace-nowrap">
              <span :class="getPaymentBadgeClass(order.payment_status)" class="px-2 py-1 text-xs font-medium rounded-full">
                {{ formatPaymentStatus(order.payment_status) }}
              </span>
            </td>
            <td class="px-6 py-4 whitespace-nowrap">
              <span :class="getStatusBadgeClass(order.status)" class="px-2 py-1 text-xs font-medium rounded-full">
                {{ formatStatus(order.status) }}
              </span>
            </td>
            <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-500">
              {{ formatDate(order.created_at) }}
            </td>
            <td class="px-6 py-4 whitespace-nowrap text-right text-sm font-medium">
              <div class="flex items-center justify-end gap-2">
                <!-- Quick Actions based on status -->
                <button
                  v-if="canManageOrders && order.status === 'pending'"
                  @click="requestConfirmAction(() => confirmOrder(order), `Confirm order ${order.order_number}?`)"
                  class="px-3 py-1 bg-green-100 text-green-700 rounded hover:bg-green-200 text-xs font-medium"
                  :disabled="actionLoading === order.order_number"
                >
                  Confirm
                </button>
                <button
                  v-if="canManageOrders && order.status === 'confirmed'"
                  @click="requestConfirmAction(() => processOrder(order), `Start processing order ${order.order_number}?`)"
                  class="px-3 py-1 bg-blue-100 text-blue-700 rounded hover:bg-blue-200 text-xs font-medium"
                  :disabled="actionLoading === order.order_number"
                >
                  Process
                </button>
                <button
                  v-if="canManageOrders && order.status === 'processing'"
                  @click="openShipModal(order)"
                  class="px-3 py-1 bg-indigo-100 text-indigo-700 rounded hover:bg-indigo-200 text-xs font-medium"
                  :disabled="actionLoading === order.order_number"
                >
                  Ship
                </button>
                <router-link
                  :to="`/orders/${order.order_number}`"
                  class="px-3 py-1 bg-gray-100 text-gray-700 rounded hover:bg-gray-200 text-xs font-medium"
                >
                  View
                </router-link>
              </div>
            </td>
          </tr>
        </tbody>
      </table>

      <!-- Pagination -->
      <div v-if="meta.last_page > 1" class="bg-white px-4 py-3 border-t border-gray-200 sm:px-6">
        <div class="flex items-center justify-between">
          <div class="text-sm text-gray-700">
            Showing page {{ meta.current_page }} of {{ meta.last_page }} ({{ meta.total }} total)
          </div>
          <div class="flex gap-2">
            <button
              @click="prevPage"
              :disabled="meta.current_page === 1"
              class="px-3 py-1 border rounded text-sm disabled:opacity-50 disabled:cursor-not-allowed hover:bg-gray-50"
            >
              Previous
            </button>
            <button
              @click="nextPage"
              :disabled="meta.current_page === meta.last_page"
              class="px-3 py-1 border rounded text-sm disabled:opacity-50 disabled:cursor-not-allowed hover:bg-gray-50"
            >
              Next
            </button>
          </div>
        </div>
      </div>
    </div>

    <!-- Confirm Action Modal -->
    <div v-if="showConfirmAction" class="fixed inset-0 z-50 flex items-center justify-center">
      <div class="absolute inset-0 bg-black/50" @click="showConfirmAction = false"></div>
      <div class="relative bg-white rounded-xl p-6 w-full max-w-sm shadow-xl">
        <p class="text-gray-800 mb-4">{{ pendingActionMessage }}</p>
        <div class="flex justify-end gap-3">
          <button @click="showConfirmAction = false" class="px-4 py-2 text-gray-700 hover:bg-gray-100 rounded-lg">Cancel</button>
          <button @click="executePendingAction" class="px-4 py-2 bg-blue-600 text-white rounded-lg hover:bg-blue-700">Confirm</button>
        </div>
      </div>
    </div>

    <!-- Ship Order Modal -->
    <div v-if="showShipModal" class="fixed inset-0 bg-black/50 flex items-center justify-center z-50">
      <div class="bg-white rounded-lg shadow-xl w-full max-w-md mx-4">
        <div class="p-6">
          <h3 class="text-lg font-semibold mb-4">Ship Order {{ selectedOrder?.order_number }}</h3>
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
            <button
              @click="closeShipModal"
              class="px-4 py-2 border border-gray-300 rounded-lg text-gray-700 hover:bg-gray-50"
            >
              Cancel
            </button>
            <button
              @click="shipOrder"
              :disabled="actionLoading"
              class="px-4 py-2 bg-blue-600 text-white rounded-lg hover:bg-blue-700 disabled:opacity-50"
            >
              {{ actionLoading ? 'Shipping...' : 'Confirm Ship' }}
            </button>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, reactive, computed, onMounted } from 'vue'
import orderService from '@/services/order'
import { useToast } from '@/composables/useToast'
import { useAuthStore } from '@/stores/auth'

const toast = useToast()
const auth = useAuthStore()

const canManageOrders = computed(() => {
  if (auth.user?.access_level === 0) return true
  return (auth.user?.permissions || []).includes('manage_orders')
})
const orders = ref([])
const stats = ref({})
const loading = ref(true)
const actionLoading = ref(null)
const showConfirmAction = ref(false)
const pendingAction = ref(null)
const pendingActionMessage = ref('')

function requestConfirmAction(action, message) {
  pendingAction.value = action
  pendingActionMessage.value = message
  showConfirmAction.value = true
}

async function executePendingAction() {
  showConfirmAction.value = false
  if (pendingAction.value) await pendingAction.value()
  pendingAction.value = null
}
const meta = ref({ current_page: 1, last_page: 1, total: 0 })

const filters = reactive({
  search: '',
  status: '',
  payment_status: '',
  page: 1
})

const showShipModal = ref(false)
const selectedOrder = ref(null)
const trackingNumber = ref('')

let searchTimeout = null

onMounted(() => {
  loadStats()
  loadOrders()
})

async function loadStats() {
  try {
    const response = await orderService.getStatistics()
    if (response.success) {
      stats.value = response.data
    }
  } catch (error) {
    console.error('Failed to load stats:', error)
  }
}

async function loadOrders() {
  loading.value = true
  try {
    const params = {
      page: filters.page,
      per_page: 15,
    }
    if (filters.search) params.search = filters.search
    if (filters.status) params.status = filters.status
    if (filters.payment_status) params.payment_status = filters.payment_status

    const response = await orderService.getOrders(params)
    if (response.success) {
      orders.value = response.data
      meta.value = response.meta
    }
  } catch (error) {
    console.error('Failed to load orders:', error)
  } finally {
    loading.value = false
  }
}

function debouncedSearch() {
  clearTimeout(searchTimeout)
  searchTimeout = setTimeout(() => {
    filters.page = 1
    loadOrders()
  }, 300)
}

function refreshAll() {
  loadStats()
  loadOrders()
}

function prevPage() {
  if (filters.page > 1) {
    filters.page--
    loadOrders()
  }
}

function nextPage() {
  if (filters.page < meta.value.last_page) {
    filters.page++
    loadOrders()
  }
}

async function confirmOrder(order) {
  actionLoading.value = order.order_number
  try {
    await orderService.confirmOrder(order.order_number)
    await refreshAll()
  } catch (error) {
    toast.error(error.response?.data?.message || 'Failed to confirm order')
  } finally {
    actionLoading.value = null
  }
}

async function processOrder(order) {
  actionLoading.value = order.order_number
  try {
    await orderService.processOrder(order.order_number)
    await refreshAll()
  } catch (error) {
    toast.error(error.response?.data?.message || 'Failed to process order')
  } finally {
    actionLoading.value = null
  }
}

function openShipModal(order) {
  selectedOrder.value = order
  trackingNumber.value = ''
  showShipModal.value = true
}

function closeShipModal() {
  showShipModal.value = false
  selectedOrder.value = null
  trackingNumber.value = ''
}

async function shipOrder() {
  if (!selectedOrder.value) return
  actionLoading.value = selectedOrder.value.order_number
  try {
    await orderService.shipOrder(selectedOrder.value.order_number, trackingNumber.value || null)
    closeShipModal()
    await refreshAll()
  } catch (error) {
    toast.error(error.response?.data?.message || 'Failed to ship order')
  } finally {
    actionLoading.value = null
  }
}

function formatNumber(num) {
  return Number(num).toLocaleString('en-PH', { minimumFractionDigits: 2, maximumFractionDigits: 2 })
}

function formatDate(dateStr) {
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
</script>
