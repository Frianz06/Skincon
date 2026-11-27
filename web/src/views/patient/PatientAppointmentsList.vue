<template>
  <div class="pb-20 lg:pb-0">
    <!-- Header -->
    <div class="flex flex-col sm:flex-row justify-between items-start sm:items-center gap-4 mb-6">
      <div>
        <h1 class="text-2xl lg:text-3xl font-bold text-gray-900">My Appointments</h1>
        <p class="text-gray-500 mt-1">Manage your clinic appointments and service bookings</p>
      </div>
      <router-link
        to="/discover/services"
        class="flex items-center px-4 py-2.5 bg-blue-600 text-white font-semibold rounded-xl hover:bg-blue-700 transition-colors"
      >
        <svg class="h-5 w-5 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 4v16m8-8H4" />
        </svg>
        Book Service
      </router-link>
    </div>

    <!-- Tabs -->
    <div class="flex border-b border-gray-200 mb-6">
      <button
        @click="activeTab = 'upcoming'"
        :class="[
          'px-4 py-3 font-medium border-b-2 -mb-px transition-colors',
          activeTab === 'upcoming'
            ? 'text-blue-600 border-blue-600'
            : 'text-gray-500 border-transparent hover:text-gray-700'
        ]"
      >
        Upcoming
        <span v-if="upcomingCount" class="ml-2 px-2 py-0.5 text-xs rounded-full bg-blue-100 text-blue-600">
          {{ upcomingCount }}
        </span>
      </button>
      <button
        @click="activeTab = 'past'"
        :class="[
          'px-4 py-3 font-medium border-b-2 -mb-px transition-colors',
          activeTab === 'past'
            ? 'text-blue-600 border-blue-600'
            : 'text-gray-500 border-transparent hover:text-gray-700'
        ]"
      >
        Past
      </button>
    </div>

    <!-- Loading State -->
    <div v-if="loading" class="space-y-4">
      <div v-for="i in 3" :key="i" class="bg-white border border-gray-200 rounded-xl p-5 animate-pulse">
        <div class="flex items-center gap-4">
          <div class="h-12 w-12 rounded-lg bg-gray-200"></div>
          <div class="flex-1">
            <div class="h-5 bg-gray-200 rounded w-1/2 mb-2"></div>
            <div class="h-4 bg-gray-200 rounded w-1/3"></div>
          </div>
        </div>
      </div>
    </div>

    <!-- Appointments List -->
    <div v-else-if="filteredAppointments.length" class="space-y-4">
      <router-link
        v-for="appointment in filteredAppointments"
        :key="appointment.id"
        :to="`/my-appointments/${appointment.id}`"
        class="block bg-white border border-gray-200 rounded-xl p-5 hover:shadow-md transition-shadow"
      >
        <div class="flex items-start gap-4">
          <!-- Service Icon -->
          <div class="h-12 w-12 rounded-lg bg-gradient-to-br from-purple-500 to-purple-600 flex items-center justify-center flex-shrink-0">
            <svg class="h-6 w-6 text-white" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M8 7V3m8 4V3m-9 8h10M5 21h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v12a2 2 0 002 2z" />
            </svg>
          </div>

          <div class="flex-1 min-w-0">
            <div class="flex items-start justify-between gap-2">
              <div>
                <h3 class="font-semibold text-gray-900">{{ appointment.service?.name || 'Service Appointment' }}</h3>
                <p class="text-sm text-gray-500">{{ appointment.clinic?.name }}</p>
              </div>
              <span
                :class="[
                  'px-2.5 py-1 text-xs font-medium rounded-full flex-shrink-0',
                  getStatusStyles(appointment.status)
                ]"
              >
                {{ formatStatus(appointment.status) }}
              </span>
            </div>

            <!-- Date & Time -->
            <div class="flex items-center gap-4 mt-3 text-sm">
              <div class="flex items-center text-gray-600">
                <svg class="h-4 w-4 mr-1.5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M8 7V3m8 4V3m-9 8h10M5 21h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v12a2 2 0 002 2z" />
                </svg>
                {{ formatDate(appointment.appointment_date) }}
              </div>
              <div class="flex items-center text-gray-600">
                <svg class="h-4 w-4 mr-1.5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8v4l3 3m6-3a9 9 0 11-18 0 9 9 0 0118 0z" />
                </svg>
                {{ appointment.appointment_time }}
              </div>
            </div>

            <!-- Quick Actions for Upcoming -->
            <div v-if="activeTab === 'upcoming' && isUpcoming(appointment)" class="flex gap-2 mt-3">
              <button
                v-if="appointment.status === 'confirmed'"
                @click.prevent="showQRCode(appointment)"
                class="text-xs px-3 py-1.5 bg-blue-50 text-blue-600 rounded-lg hover:bg-blue-100"
              >
                Show QR Code
              </button>
            </div>
          </div>
        </div>
      </router-link>
    </div>

    <!-- Empty State -->
    <div v-else class="bg-white border border-gray-200 rounded-xl p-12 text-center">
      <svg class="h-16 w-16 mx-auto text-gray-300 mb-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="1.5" d="M8 7V3m8 4V3m-9 8h10M5 21h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v12a2 2 0 002 2z" />
      </svg>
      <h3 class="text-lg font-medium text-gray-900 mb-2">
        {{ activeTab === 'upcoming' ? 'No upcoming appointments' : 'No past appointments' }}
      </h3>
      <p class="text-gray-500 mb-6">
        {{ activeTab === 'upcoming' ? 'Book a service to get started' : 'Your appointment history will appear here' }}
      </p>
      <router-link
        v-if="activeTab === 'upcoming'"
        to="/discover/services"
        class="inline-flex items-center px-6 py-3 bg-blue-600 text-white font-semibold rounded-xl hover:bg-blue-700 transition-colors"
      >
        Browse Services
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

    <!-- QR Code Modal -->
    <div
      v-if="selectedAppointment"
      class="fixed inset-0 bg-black/50 z-50 flex items-center justify-center p-4"
      @click="selectedAppointment = null"
    >
      <div class="bg-white rounded-2xl p-6 max-w-sm w-full" @click.stop>
        <div class="text-center">
          <h3 class="text-lg font-semibold text-gray-900 mb-4">Appointment QR Code</h3>
          <div class="bg-white border border-gray-200 rounded-xl p-4 mb-4 inline-block">
            <img :src="selectedAppointment.qr_code_url" alt="QR Code" class="w-48 h-48" />
          </div>
          <p class="text-sm text-gray-500 mb-4">
            Show this code at the clinic for check-in
          </p>
          <button
            @click="selectedAppointment = null"
            class="w-full px-4 py-2.5 bg-gray-100 text-gray-700 font-medium rounded-xl hover:bg-gray-200"
          >
            Close
          </button>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, computed, watch, onMounted } from 'vue'
import api from '@/services/api'

const appointments = ref([])
const loading = ref(true)
const activeTab = ref('upcoming')
const currentPage = ref(1)
const totalPages = ref(1)
const upcomingCount = ref(0)
const selectedAppointment = ref(null)

const filteredAppointments = computed(() => {
  return appointments.value
})

function getStatusStyles(status) {
  const styles = {
    pending: 'bg-yellow-100 text-yellow-800',
    confirmed: 'bg-green-100 text-green-800',
    completed: 'bg-blue-100 text-blue-800',
    cancelled: 'bg-red-100 text-red-800',
    no_show: 'bg-gray-100 text-gray-800'
  }
  return styles[status] || 'bg-gray-100 text-gray-800'
}

function formatStatus(status) {
  return status?.replace(/_/g, ' ').replace(/\b\w/g, l => l.toUpperCase()) || 'Unknown'
}

function formatDate(dateStr) {
  return new Date(dateStr).toLocaleDateString('en-PH', {
    weekday: 'short',
    month: 'short',
    day: 'numeric',
    year: 'numeric'
  })
}

function isUpcoming(appointment) {
  const appointmentDate = new Date(appointment.appointment_date + ' ' + appointment.appointment_time)
  return appointmentDate > new Date() && !['cancelled', 'completed', 'no_show'].includes(appointment.status)
}

function showQRCode(appointment) {
  selectedAppointment.value = appointment
}

async function loadAppointments() {
  try {
    loading.value = true
    const response = await api.get('/patient/appointments', {
      params: {
        page: currentPage.value,
        per_page: 15,
        type: activeTab.value
      }
    })
    if (response.data.success) {
      appointments.value = response.data.data.data || response.data.data
      totalPages.value = response.data.data.last_page || 1
      
      if (response.data.meta?.upcoming_count !== undefined) {
        upcomingCount.value = response.data.meta.upcoming_count
      }
    }
  } catch (err) {
    console.error('Failed to load appointments:', err)
  } finally {
    loading.value = false
  }
}

watch([activeTab, currentPage], () => {
  loadAppointments()
})

onMounted(() => {
  loadAppointments()
})
</script>
