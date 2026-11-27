<template>
  <div class="pb-20 lg:pb-0 max-w-lg mx-auto">
    <!-- Loading -->
    <div v-if="loading" class="flex items-center justify-center py-16">
      <div class="animate-spin rounded-full h-10 w-10 border-b-2 border-blue-600"></div>
    </div>

    <div v-else-if="appointment" class="space-y-6">
      <!-- Header -->
      <div class="text-center mb-6">
        <button @click="$router.back()" class="absolute left-4 top-4 flex items-center text-gray-600 hover:text-gray-900">
          <svg class="h-5 w-5 mr-1" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 19l-7-7 7-7" />
          </svg>
        </button>
        <h1 class="text-2xl font-bold text-gray-900">Check-in QR Code</h1>
        <p class="text-gray-500">Show this to the clinic staff</p>
      </div>

      <!-- QR Code Card -->
      <div class="bg-white border border-gray-200 rounded-2xl p-8 text-center">
        <!-- QR Code Display -->
        <div class="bg-white p-4 rounded-xl shadow-lg inline-block mb-6">
          <div v-if="qrCodeData" class="w-64 h-64 mx-auto">
            <!-- Using a QR code generator service -->
            <img 
              :src="`https://api.qrserver.com/v1/create-qr-code/?size=256x256&data=${encodeURIComponent(qrCodeData)}`"
              alt="QR Code"
              class="w-full h-full"
            />
          </div>
          <div v-else class="w-64 h-64 mx-auto bg-gray-100 rounded-lg flex items-center justify-center">
            <div class="text-center">
              <svg class="h-16 w-16 text-gray-400 mx-auto mb-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 4v1m6 11h2m-6 0h-2v4m0-11v3m0 0h.01M12 12h4.01M16 20h4M4 12h4m12 0h.01M5 8h2a1 1 0 001-1V5a1 1 0 00-1-1H5a1 1 0 00-1 1v2a1 1 0 001 1zm12 0h2a1 1 0 001-1V5a1 1 0 00-1-1h-2a1 1 0 00-1 1v2a1 1 0 001 1zM5 20h2a1 1 0 001-1v-2a1 1 0 00-1-1H5a1 1 0 00-1 1v2a1 1 0 001 1z" />
              </svg>
              <p class="text-gray-500 text-sm">QR code not available</p>
            </div>
          </div>
        </div>

        <!-- Appointment Number -->
        <div class="mb-6">
          <p class="text-sm text-gray-500 mb-1">Appointment Number</p>
          <p class="text-2xl font-mono font-bold text-gray-900">{{ appointment.appointment_number }}</p>
        </div>

        <!-- Brightness Notice -->
        <div class="bg-yellow-50 border border-yellow-200 rounded-lg p-3 text-sm text-yellow-700">
          <div class="flex items-center justify-center gap-2">
            <svg class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 3v1m0 16v1m9-9h-1M4 12H3m15.364 6.364l-.707-.707M6.343 6.343l-.707-.707m12.728 0l-.707.707M6.343 17.657l-.707.707M16 12a4 4 0 11-8 0 4 4 0 018 0z" />
            </svg>
            <span>Increase screen brightness for easier scanning</span>
          </div>
        </div>
      </div>

      <!-- Appointment Details -->
      <div class="bg-white border border-gray-200 rounded-xl p-6">
        <h3 class="font-semibold text-gray-900 mb-4">Appointment Details</h3>
        
        <div class="space-y-3 text-sm">
          <div class="flex justify-between">
            <span class="text-gray-500">Service</span>
            <span class="font-medium text-gray-900">{{ appointment.service?.name }}</span>
          </div>
          <div class="flex justify-between">
            <span class="text-gray-500">Clinic</span>
            <span class="font-medium text-gray-900">{{ appointment.clinic?.name }}</span>
          </div>
          <div class="flex justify-between">
            <span class="text-gray-500">Date</span>
            <span class="font-medium text-gray-900">{{ formatDate(appointment.appointment_date) }}</span>
          </div>
          <div class="flex justify-between">
            <span class="text-gray-500">Time</span>
            <span class="font-medium text-gray-900">{{ formatTime(appointment.appointment_time) }}</span>
          </div>
          <div class="flex justify-between">
            <span class="text-gray-500">Status</span>
            <span :class="getStatusColor(appointment.status)" class="font-medium capitalize">
              {{ appointment.status?.replace('_', ' ') }}
            </span>
          </div>
        </div>
      </div>

      <!-- Actions -->
      <div class="space-y-3">
        <button
          @click="downloadQRCode"
          class="w-full px-6 py-3 bg-blue-600 text-white font-medium rounded-xl hover:bg-blue-700 flex items-center justify-center gap-2"
        >
          <svg class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 16v1a3 3 0 003 3h10a3 3 0 003-3v-1m-4-4l-4 4m0 0l-4-4m4 4V4" />
          </svg>
          Save QR Code
        </button>
        
        <router-link
          :to="`/my-appointments/${appointment.id}`"
          class="w-full block text-center px-6 py-3 border border-gray-300 text-gray-700 font-medium rounded-xl hover:bg-gray-50"
        >
          View Full Details
        </router-link>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, computed, onMounted } from 'vue'
import { useRoute } from 'vue-router'
import api from '@/services/api'
import { useToast } from '@/composables/useToast'

const route = useRoute()
const toast = useToast()

const appointmentId = computed(() => route.params.id)
const appointment = ref(null)
const qrCodeData = ref(null)
const loading = ref(true)

function formatDate(dateStr) {
  return new Date(dateStr).toLocaleDateString('en-PH', {
    weekday: 'long',
    month: 'long',
    day: 'numeric',
    year: 'numeric'
  })
}

function formatTime(timeStr) {
  if (!timeStr) return ''
  const [hours, minutes] = timeStr.split(':')
  const date = new Date()
  date.setHours(parseInt(hours), parseInt(minutes))
  return date.toLocaleTimeString('en-PH', { hour: 'numeric', minute: '2-digit', hour12: true })
}

function getStatusColor(status) {
  const colors = {
    pending: 'text-yellow-600',
    confirmed: 'text-blue-600',
    checked_in: 'text-purple-600',
    in_progress: 'text-indigo-600',
    completed: 'text-green-600',
    cancelled: 'text-red-600',
    no_show: 'text-gray-600'
  }
  return colors[status] || 'text-gray-600'
}

async function loadAppointment() {
  try {
    loading.value = true
    const response = await api.get(`/patient/appointments/${appointmentId.value}`)
    if (response.data.success) {
      appointment.value = response.data.data
      qrCodeData.value = response.data.data.qr_code || response.data.data.appointment_number
    }
  } catch (err) {
    console.error('Failed to load appointment:', err)
  } finally {
    loading.value = false
  }
}

async function downloadQRCode() {
  if (!qrCodeData.value) return
  
  try {
    const response = await fetch(`https://api.qrserver.com/v1/create-qr-code/?size=512x512&data=${encodeURIComponent(qrCodeData.value)}`)
    const blob = await response.blob()
    const url = window.URL.createObjectURL(blob)
    const link = document.createElement('a')
    link.href = url
    link.download = `appointment-qr-${appointment.value.appointment_number}.png`
    document.body.appendChild(link)
    link.click()
    link.remove()
    window.URL.revokeObjectURL(url)
  } catch (err) {
    toast.error('Failed to download QR code')
  }
}

onMounted(() => {
  loadAppointment()
})
</script>
