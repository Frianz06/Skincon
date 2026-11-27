<template>
  <div>
    <div class="mb-8">
      <div class="flex items-center gap-4 mb-4">
        <router-link to="/services" class="inline-flex items-center text-gray-600 hover:text-gray-900">
          <svg class="h-5 w-5 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 19l-7-7 7-7" />
          </svg>
          Back to Services
        </router-link>
      </div>
      <div class="flex items-center gap-4">
        <div class="w-12 h-12 bg-pink-100 rounded-xl flex items-center justify-center">
          <svg class="w-6 h-6 text-pink-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M8 7V3m8 4V3m-9 8h10M5 21h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v12a2 2 0 002 2z" />
          </svg>
        </div>
        <div>
          <h1 class="text-3xl font-bold text-gray-900">Service Schedule</h1>
          <p class="mt-1 text-sm text-gray-600" v-if="service">{{ service.name }} - Set availability for bookings</p>
        </div>
      </div>
    </div>

    <!-- Loading State -->
    <div v-if="loading" class="flex justify-center items-center py-12">
      <div class="animate-spin rounded-full h-8 w-8 border-b-2 border-blue-600"></div>
    </div>

    <!-- Error State -->
    <div v-else-if="error" class="bg-red-50 border border-red-200 rounded-xl p-6 text-center">
      <svg class="w-12 h-12 text-red-400 mx-auto mb-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8v4m0 4h.01M21 12a9 9 0 11-18 0 9 9 0 0118 0z" />
      </svg>
      <p class="text-red-600">{{ error }}</p>
      <button @click="loadSchedule" class="mt-4 px-4 py-2 bg-red-600 text-white rounded-lg hover:bg-red-700">
        Try Again
      </button>
    </div>

    <template v-else>
      <!-- Schedule Form -->
      <div class="bg-white border border-gray-200 rounded-xl shadow-sm overflow-hidden mb-8">
        <div class="p-6 border-b border-gray-200">
          <div class="flex items-center justify-between">
            <div>
              <h2 class="text-lg font-semibold text-gray-900">Weekly Availability</h2>
              <p class="text-sm text-gray-500 mt-1">Configure when this service is available for booking</p>
            </div>
            <button
              @click="saveAllSchedules"
              :disabled="saving"
              class="px-6 py-2.5 bg-blue-600 hover:bg-blue-700 text-white font-medium rounded-lg shadow-sm transition-colors disabled:opacity-50 disabled:cursor-not-allowed flex items-center"
            >
              <svg v-if="saving" class="animate-spin -ml-1 mr-2 h-4 w-4 text-white" fill="none" viewBox="0 0 24 24">
                <circle class="opacity-25" cx="12" cy="12" r="10" stroke="currentColor" stroke-width="4"></circle>
                <path class="opacity-75" fill="currentColor" d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4zm2 5.291A7.962 7.962 0 014 12H0c0 3.042 1.135 5.824 3 7.938l3-2.647z"></path>
              </svg>
              <span>{{ saving ? 'Saving...' : 'Save Changes' }}</span>
            </button>
          </div>
        </div>

        <!-- Service Duration Info -->
        <div class="px-6 py-4 bg-blue-50 border-b border-blue-100">
          <div class="flex items-center gap-3">
            <svg class="w-5 h-5 text-blue-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8v4l3 3m6-3a9 9 0 11-18 0 9 9 0 0118 0z" />
            </svg>
            <span class="text-sm text-blue-700">
              Service duration: <strong>{{ service?.duration_minutes || 30 }} minutes</strong> - Slots will be generated based on this duration
            </span>
          </div>
        </div>

        <!-- Schedule Grid -->
        <div class="divide-y divide-gray-200">
          <div
            v-for="(day, index) in daysOfWeek"
            :key="day.value"
            class="px-6 py-4 hover:bg-gray-50 transition-colors"
          >
            <div class="flex items-center gap-6">
              <!-- Day Toggle -->
              <div class="w-36 flex items-center">
                <label class="relative inline-flex items-center cursor-pointer">
                  <input
                    type="checkbox"
                    v-model="schedules[index].is_active"
                    class="sr-only peer"
                  />
                  <div class="w-11 h-6 bg-gray-200 peer-focus:outline-none peer-focus:ring-4 peer-focus:ring-blue-300 rounded-full peer peer-checked:after:translate-x-full peer-checked:after:border-white after:content-[''] after:absolute after:top-[2px] after:left-[2px] after:bg-white after:border-gray-300 after:border after:rounded-full after:h-5 after:w-5 after:transition-all peer-checked:bg-blue-600"></div>
                  <span class="ml-3 text-sm font-medium" :class="schedules[index].is_active ? 'text-gray-900' : 'text-gray-400'">
                    {{ day.label }}
                  </span>
                </label>
              </div>

              <!-- Time Range -->
              <div v-if="schedules[index].is_active" class="flex-1 flex items-center gap-4 flex-wrap">
                <div class="flex items-center gap-2">
                  <label class="text-sm text-gray-500">From</label>
                  <input
                    type="time"
                    v-model="schedules[index].start_time"
                    class="px-3 py-2 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent text-sm"
                  />
                </div>
                <div class="flex items-center gap-2">
                  <label class="text-sm text-gray-500">To</label>
                  <input
                    type="time"
                    v-model="schedules[index].end_time"
                    class="px-3 py-2 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent text-sm"
                  />
                </div>
                <div class="flex items-center gap-2">
                  <label class="text-sm text-gray-500">Max Bookings</label>
                  <select
                    v-model="schedules[index].max_appointments_per_slot"
                    class="px-3 py-2 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent text-sm"
                  >
                    <option v-for="n in maxBookingsLimit" :key="n" :value="n">{{ n }}</option>
                  </select>
                </div>
                <!-- Calculated Slots Preview -->
                <div class="text-sm text-gray-500 ml-2">
                  <span class="bg-gray-100 px-2 py-1 rounded">
                    ~{{ calculateSlots(schedules[index]) }} slots
                  </span>
                </div>
              </div>

              <!-- Unavailable Label -->
              <div v-else class="flex-1">
                <span class="text-sm text-gray-400 italic">Unavailable</span>
              </div>
            </div>
          </div>
        </div>
      </div>

      <!-- Blocked Dates Section -->
      <div class="bg-white border border-gray-200 rounded-xl shadow-sm overflow-hidden">
        <div class="p-6 border-b border-gray-200">
          <div class="flex items-center justify-between">
            <div>
              <h2 class="text-lg font-semibold text-gray-900">Blocked Dates</h2>
              <p class="text-sm text-gray-500 mt-1">Mark specific dates when this service is not available</p>
            </div>
            <button
              @click="showAddBlockedDate = true"
              class="px-4 py-2 bg-gray-100 hover:bg-gray-200 text-gray-700 font-medium rounded-lg transition-colors flex items-center gap-2"
            >
              <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 4v16m8-8H4" />
              </svg>
              Block Date
            </button>
          </div>
        </div>

        <!-- Blocked Dates List -->
        <div v-if="blockedDates.length === 0" class="p-8 text-center">
          <svg class="w-12 h-12 text-gray-300 mx-auto mb-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M8 7V3m8 4V3m-9 8h10M5 21h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v12a2 2 0 002 2z" />
          </svg>
          <p class="text-gray-500">No blocked dates</p>
        </div>

        <div v-else class="divide-y divide-gray-200">
          <div
            v-for="blocked in blockedDates"
            :key="blocked.id"
            class="px-6 py-4 flex items-center justify-between hover:bg-gray-50"
          >
            <div class="flex items-center gap-4">
              <div class="w-10 h-10 bg-red-100 rounded-lg flex items-center justify-center">
                <svg class="w-5 h-5 text-red-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M18.364 18.364A9 9 0 005.636 5.636m12.728 12.728A9 9 0 015.636 5.636m12.728 12.728L5.636 5.636" />
                </svg>
              </div>
              <div>
                <p class="font-medium text-gray-900">{{ formatDate(blocked.blocked_date) }}</p>
                <p class="text-sm text-gray-500">
                  {{ blocked.start_time ? `${formatTime(blocked.start_time)} - ${formatTime(blocked.end_time)}` : 'Full day' }}
                  <span v-if="blocked.reason" class="ml-2">• {{ blocked.reason }}</span>
                </p>
              </div>
            </div>
            <button
              @click="confirmRemoveBlockedDate(blocked.id)"
              class="text-red-600 hover:text-red-800 p-2"
            >
              <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 7l-.867 12.142A2 2 0 0116.138 21H7.862a2 2 0 01-1.995-1.858L5 7m5 4v6m4-6v6m1-10V4a1 1 0 00-1-1h-4a1 1 0 00-1 1v3M4 7h16" />
              </svg>
            </button>
          </div>
        </div>
      </div>

      <!-- Add Blocked Date Modal -->
      <div v-if="showAddBlockedDate" class="fixed inset-0 z-50 flex items-center justify-center">
        <!-- Backdrop -->
        <div class="absolute inset-0 bg-black/50" @click="showAddBlockedDate = false"></div>
        <!-- Modal Content -->
        <div class="relative bg-white rounded-xl shadow-xl max-w-md w-full mx-4 p-6">
          <h3 class="text-lg font-semibold text-gray-900 mb-4">Block Date</h3>
          
          <div class="space-y-4">
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">Date *</label>
              <input
                type="date"
                v-model="newBlockedDate.blocked_date"
                :min="today"
                class="w-full px-4 py-2 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500"
              />
            </div>

            <div class="flex items-center gap-4">
              <label class="flex items-center">
                <input type="checkbox" v-model="newBlockedDate.is_full_day" class="rounded border-gray-300 text-blue-600 mr-2" />
                <span class="text-sm text-gray-700">Block full day</span>
              </label>
            </div>

            <div v-if="!newBlockedDate.is_full_day" class="flex gap-4">
              <div class="flex-1">
                <label class="block text-sm font-medium text-gray-700 mb-2">Start Time</label>
                <input
                  type="time"
                  v-model="newBlockedDate.start_time"
                  class="w-full px-4 py-2 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500"
                />
              </div>
              <div class="flex-1">
                <label class="block text-sm font-medium text-gray-700 mb-2">End Time</label>
                <input
                  type="time"
                  v-model="newBlockedDate.end_time"
                  class="w-full px-4 py-2 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500"
                />
              </div>
            </div>

            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">Reason (optional)</label>
              <input
                type="text"
                v-model="newBlockedDate.reason"
                placeholder="e.g., Holiday, Maintenance"
                class="w-full px-4 py-2 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500"
              />
            </div>
          </div>

          <div class="flex justify-end gap-3 mt-6">
            <button
              @click="showAddBlockedDate = false"
              class="px-4 py-2 text-gray-700 hover:bg-gray-100 rounded-lg"
            >
              Cancel
            </button>
            <button
              @click="addBlockedDate"
              :disabled="!newBlockedDate.blocked_date"
              class="px-4 py-2 bg-blue-600 text-white rounded-lg hover:bg-blue-700 disabled:opacity-50"
            >
              Block Date
            </button>
          </div>
        </div>
      </div>
    </template>

    <!-- Remove Blocked Date Confirmation Modal -->
    <div v-if="showRemoveBlockedConfirm" class="fixed inset-0 z-50 flex items-center justify-center">
      <div class="absolute inset-0 bg-black/50" @click="showRemoveBlockedConfirm = false"></div>
      <div class="relative bg-white rounded-xl p-6 w-full max-w-sm shadow-xl">
        <p class="text-gray-800 mb-4">Remove this blocked date?</p>
        <div class="flex justify-end gap-3">
          <button @click="showRemoveBlockedConfirm = false" class="px-4 py-2 text-gray-700 hover:bg-gray-100 rounded-lg">Cancel</button>
          <button @click="removeBlockedDate" class="px-4 py-2 bg-red-600 text-white rounded-lg hover:bg-red-700">Remove</button>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, onMounted, computed } from 'vue'
import { useRoute } from 'vue-router'
import { serviceScheduleService } from '@/services/serviceSchedule'
import { useToast } from '@/composables/useToast'

const toast = useToast()
const { success: showSuccessToast } = toast

const route = useRoute()
const serviceId = computed(() => route.params.id)

const showRemoveBlockedConfirm = ref(false)
const blockedDateToRemove = ref(null)

// State
const loading = ref(true)
const saving = ref(false)
const error = ref('')
const service = ref(null)
const showAddBlockedDate = ref(false)
const blockedDates = ref([])

// Days of week
const daysOfWeek = [
  { value: 0, label: 'Sunday' },
  { value: 1, label: 'Monday' },
  { value: 2, label: 'Tuesday' },
  { value: 3, label: 'Wednesday' },
  { value: 4, label: 'Thursday' },
  { value: 5, label: 'Friday' },
  { value: 6, label: 'Saturday' }
]

// Default schedule for each day
const defaultSchedule = () => ({
  day_of_week: 0,
  start_time: '09:00',
  end_time: '17:00',
  slot_duration_minutes: 30,
  max_appointments_per_slot: 1,
  is_active: false
})

const schedules = ref(daysOfWeek.map((day, index) => ({
  ...defaultSchedule(),
  day_of_week: index
})))

// Max bookings per slot should match the service's max_daily_slots
const maxBookingsLimit = computed(() => service.value?.max_daily_slots || 10)

// New blocked date form
const today = computed(() => new Date().toISOString().split('T')[0])
const newBlockedDate = ref({
  blocked_date: '',
  is_full_day: true,
  start_time: '',
  end_time: '',
  reason: ''
})

// Load schedule data
async function loadSchedule() {
  loading.value = true
  error.value = ''
  
  try {
    const response = await serviceScheduleService.getSchedule(serviceId.value)
    
    if (response.success) {
      service.value = response.data.service
      
      // Merge existing schedules with defaults
      const existingSchedules = response.data.schedules || []
      schedules.value = daysOfWeek.map((day, index) => {
        const existing = existingSchedules.find(s => s.day_of_week === index)
        if (existing) {
          return {
            ...existing,
            start_time: existing.start_time?.substring(0, 5) || '09:00',
            end_time: existing.end_time?.substring(0, 5) || '17:00'
          }
        }
        return {
          ...defaultSchedule(),
          day_of_week: index
        }
      })
    }

    // Load blocked dates
    await loadBlockedDates()
  } catch (e) {
    error.value = e.response?.data?.message || 'Failed to load schedule'
    console.error('Load schedule error:', e)
  } finally {
    loading.value = false
  }
}

async function loadBlockedDates() {
  try {
    const response = await serviceScheduleService.getBlockedDates(serviceId.value)
    if (response.success) {
      blockedDates.value = response.data
    }
  } catch (e) {
    console.error('Load blocked dates error:', e)
  }
}

// Save all schedules
async function saveAllSchedules() {
  saving.value = true
  
  try {
    const schedulesToSave = schedules.value
      .filter(s => s.is_active)
      .map(s => ({
        day_of_week: s.day_of_week,
        start_time: s.start_time,
        end_time: s.end_time,
        slot_duration_minutes: service.value?.duration_minutes || 30,
        max_appointments_per_slot: s.max_appointments_per_slot,
        is_active: true
      }))

    await serviceScheduleService.bulkUpdateSchedule(serviceId.value, schedulesToSave)
    
    showSuccessToast('Schedule saved successfully')
  } catch (e) {
    error.value = e.response?.data?.message || 'Failed to save schedule'
    console.error('Save schedule error:', e)
  } finally {
    saving.value = false
  }
}

// Add blocked date
async function addBlockedDate() {
  try {
    const data = {
      blocked_date: newBlockedDate.value.blocked_date,
      reason: newBlockedDate.value.reason || null
    }
    
    if (!newBlockedDate.value.is_full_day) {
      data.start_time = newBlockedDate.value.start_time
      data.end_time = newBlockedDate.value.end_time
    }

    await serviceScheduleService.addBlockedDate(serviceId.value, data)
    
    showAddBlockedDate.value = false
    newBlockedDate.value = {
      blocked_date: '',
      is_full_day: true,
      start_time: '',
      end_time: '',
      reason: ''
    }
    
    await loadBlockedDates()
    showSuccessToast('Date blocked successfully')
  } catch (e) {
    console.error('Add blocked date error:', e)
  }
}

// Remove blocked date
function confirmRemoveBlockedDate(id) {
  blockedDateToRemove.value = id
  showRemoveBlockedConfirm.value = true
}

async function removeBlockedDate() {
  const id = blockedDateToRemove.value
  showRemoveBlockedConfirm.value = false
  try {
    await serviceScheduleService.removeBlockedDate(serviceId.value, id)
    await loadBlockedDates()
    showSuccessToast('Blocked date removed')
  } catch (e) {
    console.error('Remove blocked date error:', e)
  }
}

// Calculate number of slots
function calculateSlots(schedule) {
  if (!schedule.is_active || !schedule.start_time || !schedule.end_time) return 0
  
  const start = new Date(`2000-01-01T${schedule.start_time}`)
  const end = new Date(`2000-01-01T${schedule.end_time}`)
  const duration = service.value?.duration_minutes || 30
  
  const diffMinutes = (end - start) / (1000 * 60)
  return Math.floor(diffMinutes / duration)
}

// Format date
function formatDate(dateStr) {
  return new Date(dateStr).toLocaleDateString('en-US', {
    weekday: 'long',
    year: 'numeric',
    month: 'long',
    day: 'numeric'
  })
}

// Format time
function formatTime(timeStr) {
  if (!timeStr) return ''
  const [hours, minutes] = timeStr.split(':')
  const date = new Date()
  date.setHours(parseInt(hours), parseInt(minutes))
  return date.toLocaleTimeString('en-US', { hour: 'numeric', minute: '2-digit' })
}


onMounted(() => {
  loadSchedule()
})
</script>
