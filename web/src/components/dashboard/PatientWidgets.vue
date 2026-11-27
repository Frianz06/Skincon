<template>
  <div class="space-y-6">
    <!-- Quick Stats Row -->
    <div class="grid grid-cols-1 md:grid-cols-3 gap-4">
      <!-- My Consultations -->
      <div v-if="consultations" class="bg-white border border-gray-200 rounded-xl shadow-sm p-5">
        <div class="flex items-center justify-between mb-3">
          <div class="flex items-center gap-2">
            <div class="p-2 bg-purple-100 rounded-lg">
              <svg class="h-5 w-5 text-purple-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M8 10h.01M12 10h.01M16 10h.01M9 16H5a2 2 0 01-2-2V6a2 2 0 012-2h14a2 2 0 012 2v8a2 2 0 01-2 2h-5l-5 5v-5z" />
              </svg>
            </div>
            <h4 class="text-sm font-medium text-gray-600">My Consultations</h4>
          </div>
          <router-link to="/consultations" class="text-xs text-blue-600 hover:text-blue-700 font-medium">View</router-link>
        </div>
        <p class="text-3xl font-bold text-gray-900">{{ consultations.total }}</p>
        <div class="mt-3 flex flex-wrap gap-2 text-xs">
          <span v-if="consultations.pending > 0" class="px-2 py-1 bg-yellow-100 text-yellow-700 rounded-full font-medium">
            {{ consultations.pending }} pending
          </span>
          <span v-if="consultations.in_progress > 0" class="px-2 py-1 bg-blue-100 text-blue-700 rounded-full font-medium">
            {{ consultations.in_progress }} in progress
          </span>
          <span v-if="consultations.completed > 0" class="px-2 py-1 bg-green-100 text-green-700 rounded-full font-medium">
            {{ consultations.completed }} completed
          </span>
        </div>
      </div>

      <!-- My Appointments -->
      <div v-if="appointments" class="bg-white border border-gray-200 rounded-xl shadow-sm p-5">
        <div class="flex items-center justify-between mb-3">
          <div class="flex items-center gap-2">
            <div class="p-2 bg-blue-100 rounded-lg">
              <svg class="h-5 w-5 text-blue-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M8 7V3m8 4V3m-9 8h10M5 21h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v12a2 2 0 002 2z" />
              </svg>
            </div>
            <h4 class="text-sm font-medium text-gray-600">My Appointments</h4>
          </div>
          <router-link to="/appointments" class="text-xs text-blue-600 hover:text-blue-700 font-medium">View</router-link>
        </div>
        <p class="text-3xl font-bold text-gray-900">{{ appointments.total }}</p>
        <div class="mt-3 flex flex-wrap gap-2 text-xs">
          <span v-if="appointments.pending > 0" class="px-2 py-1 bg-yellow-100 text-yellow-700 rounded-full font-medium">
            {{ appointments.pending }} pending
          </span>
          <span v-if="appointments.confirmed > 0" class="px-2 py-1 bg-blue-100 text-blue-700 rounded-full font-medium">
            {{ appointments.confirmed }} confirmed
          </span>
          <span v-if="appointments.today > 0" class="px-2 py-1 bg-emerald-100 text-emerald-700 rounded-full font-medium">
            {{ appointments.today }} today
          </span>
        </div>
      </div>

      <!-- My Orders -->
      <div v-if="orders" class="bg-white border border-gray-200 rounded-xl shadow-sm p-5">
        <div class="flex items-center justify-between mb-3">
          <div class="flex items-center gap-2">
            <div class="p-2 bg-amber-100 rounded-lg">
              <svg class="h-5 w-5 text-amber-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M16 11V7a4 4 0 00-8 0v4M5 9h14l1 12H4L5 9z" />
              </svg>
            </div>
            <h4 class="text-sm font-medium text-gray-600">My Orders</h4>
          </div>
          <router-link to="/orders" class="text-xs text-blue-600 hover:text-blue-700 font-medium">View</router-link>
        </div>
        <p class="text-3xl font-bold text-gray-900">{{ orders.total }}</p>
        <div class="mt-3 flex flex-wrap gap-2 text-xs">
          <span v-if="orders.pending > 0" class="px-2 py-1 bg-yellow-100 text-yellow-700 rounded-full font-medium">
            {{ orders.pending }} pending
          </span>
          <span v-if="orders.processing > 0" class="px-2 py-1 bg-purple-100 text-purple-700 rounded-full font-medium">
            {{ orders.processing }} processing
          </span>
          <span v-if="orders.shipped > 0" class="px-2 py-1 bg-blue-100 text-blue-700 rounded-full font-medium">
            {{ orders.shipped }} shipped
          </span>
        </div>
      </div>
    </div>

    <!-- Quick Actions -->
    <div class="bg-white border border-gray-200 rounded-xl shadow-sm p-6">
      <h3 class="text-lg font-semibold text-gray-900 mb-4">Quick Actions</h3>
      <div class="grid grid-cols-2 md:grid-cols-4 gap-3">
        <router-link to="/discover" class="flex flex-col items-center gap-2 p-4 rounded-lg border border-gray-200 hover:border-blue-300 hover:bg-blue-50 transition-colors">
          <svg class="h-6 w-6 text-blue-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M21 21l-6-6m2-5a7 7 0 11-14 0 7 7 0 0114 0z" />
          </svg>
          <span class="text-sm font-medium text-gray-700">Discover Clinics</span>
        </router-link>
        <router-link to="/consultations" class="flex flex-col items-center gap-2 p-4 rounded-lg border border-gray-200 hover:border-purple-300 hover:bg-purple-50 transition-colors">
          <svg class="h-6 w-6 text-purple-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M8 10h.01M12 10h.01M16 10h.01M9 16H5a2 2 0 01-2-2V6a2 2 0 012-2h14a2 2 0 012 2v8a2 2 0 01-2 2h-5l-5 5v-5z" />
          </svg>
          <span class="text-sm font-medium text-gray-700">Consultations</span>
        </router-link>
        <router-link to="/appointments" class="flex flex-col items-center gap-2 p-4 rounded-lg border border-gray-200 hover:border-emerald-300 hover:bg-emerald-50 transition-colors">
          <svg class="h-6 w-6 text-emerald-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M8 7V3m8 4V3m-9 8h10M5 21h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v12a2 2 0 002 2z" />
          </svg>
          <span class="text-sm font-medium text-gray-700">Appointments</span>
        </router-link>
        <router-link to="/medical-records" class="flex flex-col items-center gap-2 p-4 rounded-lg border border-gray-200 hover:border-red-300 hover:bg-red-50 transition-colors">
          <svg class="h-6 w-6 text-red-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z" />
          </svg>
          <span class="text-sm font-medium text-gray-700">Medical Records</span>
        </router-link>
      </div>
    </div>

    <!-- Upcoming Consultations -->
    <div v-if="consultations?.upcoming?.length > 0" class="bg-white border border-gray-200 rounded-xl shadow-sm p-6">
      <h3 class="text-lg font-semibold text-gray-900 mb-4">Upcoming Consultations</h3>
      <div class="space-y-3">
        <div v-for="item in consultations.upcoming" :key="item.id" class="flex items-center justify-between p-3 bg-gray-50 rounded-lg">
          <div>
            <p class="text-sm font-medium text-gray-900">Consultation #{{ item.id }}</p>
            <p class="text-xs text-gray-500">{{ formatDate(item.scheduled_at) }}</p>
          </div>
          <span :class="statusClass(item.status)" class="px-2 py-1 text-xs font-medium rounded-full">
            {{ item.status.replace(/_/g, ' ') }}
          </span>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
defineProps({
  consultations: { type: Object, default: null },
  appointments: { type: Object, default: null },
  orders: { type: Object, default: null },
})

const formatDate = (dateStr) => {
  if (!dateStr) return ''
  const date = new Date(dateStr)
  return date.toLocaleDateString('en-US', { month: 'short', day: 'numeric', year: 'numeric', hour: 'numeric', minute: '2-digit', timeZone: 'Asia/Manila' })
}

const statusClass = (status) => {
  const map = {
    pending: 'bg-yellow-100 text-yellow-800',
    assigned: 'bg-blue-100 text-blue-800',
    in_progress: 'bg-indigo-100 text-indigo-800',
    completed: 'bg-green-100 text-green-800',
    cancelled: 'bg-red-100 text-red-800',
  }
  return map[status] || 'bg-gray-100 text-gray-800'
}
</script>
