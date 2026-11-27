<template>
  <div class="pb-20 lg:pb-0">
    <!-- Header -->
    <div class="mb-6">
      <h1 class="text-2xl lg:text-3xl font-bold text-gray-900">My Orders</h1>
      <p class="text-gray-500 mt-1">Track and manage your orders</p>
    </div>

    <!-- Status Tabs -->
    <div class="flex gap-2 mb-6 overflow-x-auto pb-2">
      <button
        v-for="tab in statusTabs"
        :key="tab.value"
        @click="selectedStatus = tab.value"
        :class="[
          'px-4 py-2 rounded-lg font-medium whitespace-nowrap transition-colors',
          selectedStatus === tab.value
            ? 'bg-blue-600 text-white'
            : 'bg-gray-100 text-gray-600 hover:bg-gray-200'
        ]"
      >
        {{ tab.label }}
      </button>
    </div>

    <!-- Loading State -->
    <div v-if="loading" class="space-y-4">
      <div v-for="i in 3" :key="i" class="bg-white border border-gray-200 rounded-xl p-5 animate-pulse">
        <div class="flex justify-between mb-4">
          <div class="h-5 bg-gray-200 rounded w-32"></div>
          <div class="h-5 bg-gray-200 rounded w-20"></div>
        </div>
        <div class="h-16 bg-gray-100 rounded-lg"></div>
      </div>
    </div>

    <!-- Orders List -->
    <div v-else-if="filteredOrders.length" class="space-y-4">
      <router-link
        v-for="order in filteredOrders"
        :key="order.id"
        :to="`/my-orders/${order.order_number}`"
        class="block bg-white border border-gray-200 rounded-xl p-5 hover:shadow-md transition-shadow"
      >
        <!-- Order Header -->
        <div class="flex items-center justify-between mb-4">
          <div>
            <p class="text-sm text-gray-500">Order #{{ order.order_number }}</p>
            <p class="text-xs text-gray-400">{{ formatDate(order.created_at) }}</p>
          </div>
          <span
            :class="[
              'px-3 py-1 text-sm font-medium rounded-full',
              getStatusStyles(order.status)
            ]"
          >
            {{ formatStatus(order.status) }}
          </span>
        </div>

        <!-- Order Items Preview -->
        <div class="flex items-center gap-4">
          <div class="flex -space-x-3">
            <div
              v-for="(item, index) in (order.items || []).slice(0, 3)"
              :key="index"
              class="h-12 w-12 rounded-lg bg-gray-100 border-2 border-white overflow-hidden"
            >
              <img
                v-if="item.product_image || item.product?.image"
                :src="item.product_image || item.product?.image"
                :alt="item.product_name || item.product?.name"
                class="w-full h-full object-cover"
              />
            </div>
            <div
              v-if="(order.items?.length || 0) > 3"
              class="h-12 w-12 rounded-lg bg-gray-200 border-2 border-white flex items-center justify-center text-sm font-medium text-gray-600"
            >
              +{{ order.items.length - 3 }}
            </div>
          </div>
          
          <div class="flex-1">
            <p class="text-sm text-gray-600">
              {{ order.item_count || order.items?.length || 0 }} item{{ (order.item_count || order.items?.length || 0) !== 1 ? 's' : '' }}
            </p>
          </div>

          <div class="text-right">
            <p class="text-lg font-bold text-gray-900">₱{{ formatPrice(order.total_amount) }}</p>
          </div>
        </div>

        <!-- Status Progress for Active Orders -->
        <div v-if="['pending', 'processing', 'shipped'].includes(order.status)" class="mt-4 pt-4 border-t border-gray-100">
          <div class="flex items-center gap-2">
            <div
              v-for="(step, index) in orderSteps"
              :key="step"
              class="flex items-center"
            >
              <div
                :class="[
                  'w-3 h-3 rounded-full',
                  getStepIndex(order.status) >= index ? 'bg-blue-600' : 'bg-gray-200'
                ]"
              ></div>
              <div
                v-if="index < orderSteps.length - 1"
                :class="[
                  'w-8 h-0.5',
                  getStepIndex(order.status) > index ? 'bg-blue-600' : 'bg-gray-200'
                ]"
              ></div>
            </div>
            <span class="text-xs text-gray-500 ml-2">{{ getStatusMessage(order.status) }}</span>
          </div>
        </div>
      </router-link>
    </div>

    <!-- Empty State -->
    <div v-else class="bg-white border border-gray-200 rounded-xl p-12 text-center">
      <svg class="h-16 w-16 mx-auto text-gray-300 mb-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="1.5" d="M16 11V7a4 4 0 00-8 0v4M5 9h14l1 12H4L5 9z" />
      </svg>
      <h3 class="text-lg font-medium text-gray-900 mb-2">
        {{ selectedStatus === 'all' ? 'No orders yet' : `No ${selectedStatus} orders` }}
      </h3>
      <p class="text-gray-500 mb-6">Start shopping to see your orders here</p>
      <router-link
        to="/discover/products"
        class="inline-flex items-center px-6 py-3 bg-blue-600 text-white font-semibold rounded-xl hover:bg-blue-700 transition-colors"
      >
        Browse Products
      </router-link>
    </div>

    <!-- Pagination -->
    <div v-if="totalPages > 1" class="flex justify-center items-center gap-2 mt-8">
      <button
        @click="currentPage--"
        :disabled="currentPage === 1"
        class="p-2 rounded-lg border border-gray-300 disabled:opacity-50 disabled:cursor-not-allowed hover:bg-gray-50"
      >
        <svg class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 19l-7-7 7-7" />
        </svg>
      </button>
      <span class="text-gray-600">Page {{ currentPage }} of {{ totalPages }}</span>
      <button
        @click="currentPage++"
        :disabled="currentPage === totalPages"
        class="p-2 rounded-lg border border-gray-300 disabled:opacity-50 disabled:cursor-not-allowed hover:bg-gray-50"
      >
        <svg class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5l7 7-7 7" />
        </svg>
      </button>
    </div>
  </div>
</template>

<script setup>
import { ref, computed, watch, onMounted } from 'vue'
import api from '@/services/api'

const orders = ref([])
const loading = ref(true)
const selectedStatus = ref('all')
const currentPage = ref(1)
const totalPages = ref(1)

const statusTabs = [
  { label: 'All', value: 'all' },
  { label: 'Pending', value: 'pending' },
  { label: 'Processing', value: 'processing' },
  { label: 'Shipped', value: 'shipped' },
  { label: 'Delivered', value: 'delivered' },
  { label: 'Cancelled', value: 'cancelled' }
]

const orderSteps = ['pending', 'processing', 'shipped', 'delivered']

const filteredOrders = computed(() => {
  if (selectedStatus.value === 'all') {
    return orders.value
  }
  return orders.value.filter(o => o.status === selectedStatus.value)
})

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
    month: 'short',
    day: 'numeric',
    year: 'numeric'
  })
}

function formatPrice(price) {
  return Number(price || 0).toLocaleString('en-PH', { minimumFractionDigits: 2 })
}

function getStepIndex(status) {
  return orderSteps.indexOf(status)
}

function getStatusMessage(status) {
  const messages = {
    pending: 'Waiting for confirmation',
    processing: 'Preparing your order',
    shipped: 'On the way',
    delivered: 'Delivered'
  }
  return messages[status] || ''
}

async function loadOrders() {
  try {
    loading.value = true
    const response = await api.get('/patient/orders', {
      params: {
        page: currentPage.value,
        per_page: 10,
        status: selectedStatus.value !== 'all' ? selectedStatus.value : undefined
      }
    })
    if (response.data.success) {
      orders.value = response.data.data.data || response.data.data
      totalPages.value = response.data.data.last_page || 1
    }
  } catch (err) {
    console.error('Failed to load orders:', err)
  } finally {
    loading.value = false
  }
}

watch([selectedStatus, currentPage], () => {
  loadOrders()
})

onMounted(() => {
  loadOrders()
})
</script>
