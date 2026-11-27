<template>
  <div class="max-w-2xl mx-auto">
    <div class="mb-6">
      <h1 class="text-2xl font-bold text-gray-800">Clock In / Out</h1>
      <p class="text-gray-500 mt-1">Record your daily attendance</p>
    </div>

    <!-- Loading -->
    <div v-if="loading" class="flex justify-center py-12">
      <div class="animate-spin h-8 w-8 border-4 border-blue-500 rounded-full border-t-transparent"></div>
    </div>

    <template v-else>
      <!-- Status Card -->
      <div class="bg-white rounded-lg shadow p-8 text-center mb-6">
        <div class="mb-4">
          <p class="text-sm text-gray-500 mb-1">Current Time</p>
          <p class="text-4xl font-bold text-gray-800">{{ currentTime }}</p>
          <p class="text-gray-500 mt-1">{{ currentDate }}</p>
        </div>

        <div class="my-6 py-4 border-t border-b border-gray-100">
          <p class="text-sm text-gray-500 mb-1">Status</p>
          <span v-if="isClockedIn" class="inline-flex items-center px-4 py-2 rounded-full bg-green-100 text-green-800 text-lg font-semibold">
            <span class="w-3 h-3 bg-green-500 rounded-full mr-2 animate-pulse"></span>
            Clocked In
          </span>
          <span v-else class="inline-flex items-center px-4 py-2 rounded-full bg-gray-100 text-gray-600 text-lg font-semibold">
            <span class="w-3 h-3 bg-gray-400 rounded-full mr-2"></span>
            Not Clocked In
          </span>
        </div>

        <div v-if="todayEntry" class="mb-6 text-sm text-gray-600">
          <p>Clock In: <span class="font-medium text-gray-800">{{ formatTime(todayEntry.clock_in) }}</span></p>
          <p v-if="todayEntry.clock_out">Clock Out: <span class="font-medium text-gray-800">{{ formatTime(todayEntry.clock_out) }}</span></p>
        </div>

        <!-- Geolocation Info -->
        <div v-if="geoStatus" class="mb-4 text-sm">
          <p :class="geoError ? 'text-orange-600' : 'text-green-600'">{{ geoStatus }}</p>
        </div>

        <!-- Break Minutes (clock out only) -->
        <div v-if="isClockedIn" class="mb-4 max-w-xs mx-auto">
          <label class="block text-sm font-medium text-gray-700 mb-1">Break Minutes (optional)</label>
          <input v-model.number="breakMinutes" type="number" min="0" max="120" placeholder="0"
            class="w-full px-3 py-2 border border-gray-300 rounded-lg text-center focus:ring-2 focus:ring-blue-500 focus:border-blue-500" />
        </div>

        <!-- Action Button -->
        <button v-if="!isClockedIn && !todayEntry?.clock_out" @click="handleClockIn"
          :disabled="actionLoading"
          class="w-full max-w-xs mx-auto bg-green-600 text-white px-8 py-4 rounded-xl text-lg font-semibold hover:bg-green-700 disabled:opacity-50 transition">
          {{ actionLoading ? 'Clocking In...' : 'Clock In' }}
        </button>

        <button v-else-if="isClockedIn" @click="handleClockOut"
          :disabled="actionLoading"
          class="w-full max-w-xs mx-auto bg-red-600 text-white px-8 py-4 rounded-xl text-lg font-semibold hover:bg-red-700 disabled:opacity-50 transition">
          {{ actionLoading ? 'Clocking Out...' : 'Clock Out' }}
        </button>

        <div v-else class="text-green-600 font-medium py-4">
          You have completed your shift today.
        </div>

        <!-- Success/Error Messages -->
        <p v-if="successMsg" class="mt-4 text-green-600 text-sm">{{ successMsg }}</p>
        <p v-if="errorMsg" class="mt-4 text-red-600 text-sm">{{ errorMsg }}</p>
      </div>

      <!-- Today's Summary -->
      <div v-if="todayEntry && todayEntry.total_hours" class="bg-white rounded-lg shadow p-6">
        <h3 class="text-lg font-semibold text-gray-800 mb-4">Today's Summary</h3>
        <div class="grid grid-cols-3 gap-4 text-center">
          <div>
            <p class="text-2xl font-bold text-blue-600">{{ Number(todayEntry.total_hours).toFixed(1) }}h</p>
            <p class="text-sm text-gray-500">Total Hours</p>
          </div>
          <div>
            <p class="text-2xl font-bold text-orange-600">{{ todayEntry.break_minutes || 0 }}m</p>
            <p class="text-sm text-gray-500">Break</p>
          </div>
          <div>
            <p class="text-2xl font-bold" :class="!todayEntry.scheduled_start ? 'text-gray-400' : todayEntry.is_late ? 'text-red-600' : 'text-green-600'">
              {{ !todayEntry.scheduled_start ? 'N/A' : todayEntry.is_late ? 'Late' : 'On Time' }}
            </p>
            <p class="text-sm text-gray-500">Punctuality</p>
          </div>
        </div>
      </div>
    </template>
  </div>
</template>

<script setup>
import { ref, onMounted, onUnmounted } from 'vue'
import hrService from '@/services/hr'

const loading = ref(true)
const actionLoading = ref(false)
const isClockedIn = ref(false)
const todayEntry = ref(null)
const breakMinutes = ref(0)
const successMsg = ref('')
const errorMsg = ref('')
const currentTime = ref('')
const currentDate = ref('')
const geoStatus = ref('')
const geoError = ref(false)
const latitude = ref(null)
const longitude = ref(null)
const address = ref(null)

let timeInterval = null

const formatTime = (t) => t ? new Date(t).toLocaleTimeString('en-PH', { hour: '2-digit', minute: '2-digit' }) : '—'

const updateClock = () => {
  const now = new Date()
  currentTime.value = now.toLocaleTimeString('en-PH', { hour: '2-digit', minute: '2-digit', second: '2-digit' })
  currentDate.value = now.toLocaleDateString('en-PH', { weekday: 'long', year: 'numeric', month: 'long', day: 'numeric' })
}

const getGeolocation = () => {
  if (!navigator.geolocation) {
    geoStatus.value = 'Geolocation not supported by browser'
    geoError.value = true
    return
  }
  geoStatus.value = 'Getting your location...'
  navigator.geolocation.getCurrentPosition(
    (pos) => {
      latitude.value = pos.coords.latitude
      longitude.value = pos.coords.longitude
      geoStatus.value = `Location captured (${pos.coords.latitude.toFixed(4)}, ${pos.coords.longitude.toFixed(4)})`
      geoError.value = false
    },
    (err) => {
      geoStatus.value = 'Location unavailable - proceeding without geolocation'
      geoError.value = true
      console.warn('Geolocation error:', err.message)
    },
    { enableHighAccuracy: true, timeout: 10000 }
  )
}

const loadStatus = async () => {
  loading.value = true
  try {
    const res = await hrService.getMyAttendanceStatus()
    isClockedIn.value = res.data?.is_clocked_in || false
    todayEntry.value = res.data?.today_entry || null
  } catch (err) {
    console.error('Failed to load status:', err)
  } finally {
    loading.value = false
  }
}

const handleClockIn = async () => {
  actionLoading.value = true
  successMsg.value = ''
  errorMsg.value = ''
  try {
    const data = {}
    if (latitude.value) data.latitude = latitude.value
    if (longitude.value) data.longitude = longitude.value
    if (address.value) data.address = address.value
    const res = await hrService.clockIn(data)
    isClockedIn.value = true
    todayEntry.value = res.data
    successMsg.value = 'Clocked in successfully!'
  } catch (err) {
    errorMsg.value = err.response?.data?.message || 'Failed to clock in'
  } finally {
    actionLoading.value = false
  }
}

const handleClockOut = async () => {
  actionLoading.value = true
  successMsg.value = ''
  errorMsg.value = ''
  try {
    const data = { break_minutes: breakMinutes.value || 0 }
    if (latitude.value) data.latitude = latitude.value
    if (longitude.value) data.longitude = longitude.value
    if (address.value) data.address = address.value
    const res = await hrService.clockOut(data)
    isClockedIn.value = false
    todayEntry.value = res.data
    successMsg.value = 'Clocked out successfully!'
  } catch (err) {
    errorMsg.value = err.response?.data?.message || 'Failed to clock out'
  } finally {
    actionLoading.value = false
  }
}

onMounted(() => {
  updateClock()
  timeInterval = setInterval(updateClock, 1000)
  getGeolocation()
  loadStatus()
})

onUnmounted(() => {
  if (timeInterval) clearInterval(timeInterval)
})
</script>
