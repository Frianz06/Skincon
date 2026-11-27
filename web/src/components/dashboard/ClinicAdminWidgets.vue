<template>
  <div class="space-y-6">
    <!-- Revenue Overview -->
    <div v-if="revenue" class="bg-white border border-gray-200 rounded-xl shadow-sm p-6">
      <h3 class="text-lg font-semibold text-gray-900 mb-4">Revenue Overview</h3>
      <div class="grid grid-cols-2 gap-6">
        <!-- Orders Revenue -->
        <div class="bg-gradient-to-br from-green-50 to-green-100 rounded-lg p-4">
          <h4 class="text-sm font-medium text-green-800 mb-3">Product Orders</h4>
          <div class="grid grid-cols-2 gap-3">
            <div>
              <p class="text-xl font-bold text-green-700">₱{{ formatCurrency(revenue.orders?.today) }}</p>
              <p class="text-xs text-green-600">Today</p>
            </div>
            <div>
              <p class="text-xl font-bold text-green-700">₱{{ formatCurrency(revenue.orders?.this_week) }}</p>
              <p class="text-xs text-green-600">This Week</p>
            </div>
            <div>
              <p class="text-xl font-bold text-green-700">₱{{ formatCurrency(revenue.orders?.this_month) }}</p>
              <p class="text-xs text-green-600">This Month</p>
            </div>
            <div>
              <p class="text-xl font-bold text-green-700">₱{{ formatCurrency(revenue.orders?.total) }}</p>
              <p class="text-xs text-green-600">Total</p>
            </div>
          </div>
        </div>
        <!-- Appointments Revenue -->
        <div class="bg-gradient-to-br from-blue-50 to-blue-100 rounded-lg p-4">
          <h4 class="text-sm font-medium text-blue-800 mb-3">Service Bookings</h4>
          <div class="grid grid-cols-2 gap-3">
            <div>
              <p class="text-xl font-bold text-blue-700">₱{{ formatCurrency(revenue.appointments?.today) }}</p>
              <p class="text-xs text-blue-600">Today</p>
            </div>
            <div>
              <p class="text-xl font-bold text-blue-700">₱{{ formatCurrency(revenue.appointments?.this_week) }}</p>
              <p class="text-xs text-blue-600">This Week</p>
            </div>
            <div>
              <p class="text-xl font-bold text-blue-700">₱{{ formatCurrency(revenue.appointments?.this_month) }}</p>
              <p class="text-xs text-blue-600">This Month</p>
            </div>
            <div>
              <p class="text-xl font-bold text-blue-700">₱{{ formatCurrency(revenue.appointments?.total) }}</p>
              <p class="text-xs text-blue-600">Total</p>
            </div>
          </div>
        </div>
      </div>
    </div>

    <!-- Quick Stats Row -->
    <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-4">
      <!-- Appointments -->
      <div v-if="appointments" class="bg-white border border-gray-200 rounded-xl shadow-sm p-5">
        <div class="flex items-center justify-between mb-3">
          <h4 class="text-sm font-medium text-gray-600">Service Bookings</h4>
          <router-link to="/appointments" class="text-xs text-blue-600 hover:text-blue-700">View</router-link>
        </div>
        <p class="text-3xl font-bold text-gray-900">{{ appointments.total }}</p>
        <div class="mt-2 flex gap-2 text-xs">
          <span class="px-2 py-1 bg-yellow-100 text-yellow-700 rounded">{{ appointments.pending }} pending</span>
          <span class="px-2 py-1 bg-blue-100 text-blue-700 rounded">{{ appointments.today }} today</span>
        </div>
      </div>

      <!-- Orders -->
      <div v-if="orders" class="bg-white border border-gray-200 rounded-xl shadow-sm p-5">
        <div class="flex items-center justify-between mb-3">
          <h4 class="text-sm font-medium text-gray-600">Orders</h4>
          <router-link to="/orders" class="text-xs text-blue-600 hover:text-blue-700">View</router-link>
        </div>
        <p class="text-3xl font-bold text-gray-900">{{ orders.total }}</p>
        <div class="mt-2 flex gap-2 text-xs">
          <span class="px-2 py-1 bg-yellow-100 text-yellow-700 rounded">{{ orders.pending }} pending</span>
          <span class="px-2 py-1 bg-purple-100 text-purple-700 rounded">{{ orders.processing }} processing</span>
        </div>
      </div>

      <!-- Products -->
      <div v-if="products" class="bg-white border border-gray-200 rounded-xl shadow-sm p-5">
        <div class="flex items-center justify-between mb-3">
          <h4 class="text-sm font-medium text-gray-600">Products</h4>
          <router-link to="/products" class="text-xs text-blue-600 hover:text-blue-700">View</router-link>
        </div>
        <p class="text-3xl font-bold text-gray-900">{{ products.total }}</p>
        <div class="mt-2 flex gap-2 text-xs">
          <span class="px-2 py-1 bg-green-100 text-green-700 rounded">{{ products.active }} active</span>
          <span v-if="products.low_stock > 0" class="px-2 py-1 bg-red-100 text-red-700 rounded">{{ products.low_stock }} low stock</span>
        </div>
      </div>

      <!-- Services -->
      <div v-if="services" class="bg-white border border-gray-200 rounded-xl shadow-sm p-5">
        <div class="flex items-center justify-between mb-3">
          <h4 class="text-sm font-medium text-gray-600">Services</h4>
          <router-link to="/services" class="text-xs text-blue-600 hover:text-blue-700">View</router-link>
        </div>
        <p class="text-3xl font-bold text-gray-900">{{ services.total }}</p>
        <div class="mt-2 flex gap-2 text-xs">
          <span class="px-2 py-1 bg-green-100 text-green-700 rounded">{{ services.active }} active</span>
          <span class="px-2 py-1 bg-gray-100 text-gray-700 rounded">{{ services.inactive }} inactive</span>
        </div>
      </div>
    </div>

    <!-- Consultations Section -->
    <div v-if="consultations" class="bg-white border border-gray-200 rounded-xl shadow-sm p-6">
      <div class="flex items-center justify-between mb-4">
        <h3 class="text-lg font-semibold text-gray-900">Consultations</h3>
        <router-link v-if="authStore.canAccessConsultations" to="/consultations" class="text-sm text-blue-600 hover:text-blue-700">View All →</router-link>
      </div>
      <div class="grid grid-cols-5 gap-4 mb-4">
        <div class="text-center p-3 bg-blue-50 rounded-lg">
          <p class="text-2xl font-bold text-blue-600">{{ consultations.total }}</p>
          <p class="text-xs text-gray-600">Total</p>
        </div>
        <div class="text-center p-3 bg-yellow-50 rounded-lg">
          <p class="text-2xl font-bold text-yellow-600">{{ consultations.pending }}</p>
          <p class="text-xs text-gray-600">Pending</p>
        </div>
        <div class="text-center p-3 bg-purple-50 rounded-lg">
          <p class="text-2xl font-bold text-purple-600">{{ consultations.in_progress }}</p>
          <p class="text-xs text-gray-600">In Progress</p>
        </div>
        <div class="text-center p-3 bg-green-50 rounded-lg">
          <p class="text-2xl font-bold text-green-600">{{ consultations.completed }}</p>
          <p class="text-xs text-gray-600">Completed</p>
        </div>
        <div class="text-center p-3 bg-orange-50 rounded-lg">
          <p class="text-2xl font-bold text-orange-600">{{ consultations.today }}</p>
          <p class="text-xs text-gray-600">Today</p>
        </div>
      </div>
      <!-- Upcoming Consultations -->
      <div v-if="consultations.upcoming?.length" class="mt-4">
        <h4 class="text-sm font-medium text-gray-700 mb-2">Upcoming Consultations</h4>
        <div class="space-y-2">
          <div v-for="item in consultations.upcoming" :key="item.id" class="flex items-center justify-between p-3 bg-gray-50 rounded-lg">
            <div>
              <span class="text-sm font-medium text-gray-900">{{ item.patient_name }}</span>
              <span class="text-xs text-gray-500 ml-2">{{ formatDateTime(item.scheduled_date, item.scheduled_time) }}</span>
            </div>
            <span :class="getStatusClass(item.status)" class="px-2 py-1 rounded text-xs font-medium">
              {{ formatStatus(item.status) }}
            </span>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { useAuthStore } from '@/stores/auth'

defineProps({
  revenue: Object,
  appointments: Object,
  orders: Object,
  products: Object,
  services: Object,
  consultations: Object,
})

// Aggregate counts stay visible for oversight; only the drill-through to
// patient records is hidden from non-medical staff.
const authStore = useAuthStore()

const formatCurrency = (amount) => {
  if (!amount) return '0.00'
  return parseFloat(amount).toLocaleString('en-PH', { minimumFractionDigits: 2 })
}

const formatDateTime = (date, time) => {
  if (!date) return ''
  const d = new Date(date)
  const dateStr = d.toLocaleDateString('en-US', { month: 'short', day: 'numeric' })
  return time ? `${dateStr} at ${time}` : dateStr
}

const formatStatus = (status) => {
  return status?.replace(/_/g, ' ').replace(/\b\w/g, l => l.toUpperCase())
}

const getStatusClass = (status) => {
  const classes = {
    pending: 'bg-yellow-100 text-yellow-800',
    assigned: 'bg-blue-100 text-blue-800',
    in_progress: 'bg-purple-100 text-purple-800',
    completed: 'bg-green-100 text-green-800',
    cancelled: 'bg-red-100 text-red-800',
  }
  return classes[status] || 'bg-gray-100 text-gray-800'
}
</script>
