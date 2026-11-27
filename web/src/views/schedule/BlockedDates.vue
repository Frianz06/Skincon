<template>
  <div>
    <div class="mb-8">
      <div class="flex items-center gap-4">
        <router-link to="/schedule" class="text-gray-500 hover:text-gray-700">
          <svg class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 19l-7-7 7-7" />
          </svg>
        </router-link>
        <div>
          <h1 class="text-3xl font-bold text-gray-900">Blocked Dates</h1>
          <p class="mt-2 text-sm text-gray-600">Manage specific dates when you're unavailable for consultations</p>
        </div>
      </div>
    </div>

    <!-- Add Blocked Date Form -->
    <div class="bg-white border border-gray-200 rounded-xl shadow-sm p-6 mb-6">
      <h2 class="text-lg font-semibold text-gray-900 mb-4">Add Blocked Date</h2>
      <form @submit.prevent="addBlockedDate" class="flex flex-wrap items-end gap-4">
        <div class="flex-1 min-w-[200px]">
          <label class="block text-sm font-medium text-gray-700 mb-1">Date</label>
          <input
            type="date"
            v-model="newBlockedDate.blocked_date"
            :min="minDate"
            required
            class="w-full px-4 py-2.5 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent"
          />
        </div>
        <div class="w-32">
          <label class="block text-sm font-medium text-gray-700 mb-1">Start Time</label>
          <input
            type="time"
            v-model="newBlockedDate.start_time"
            class="w-full px-4 py-2.5 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent"
          />
        </div>
        <div class="w-32">
          <label class="block text-sm font-medium text-gray-700 mb-1">End Time</label>
          <input
            type="time"
            v-model="newBlockedDate.end_time"
            class="w-full px-4 py-2.5 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent"
          />
        </div>
        <div class="flex-1 min-w-[200px]">
          <label class="block text-sm font-medium text-gray-700 mb-1">Reason (Optional)</label>
          <input
            type="text"
            v-model="newBlockedDate.reason"
            placeholder="e.g., Vacation, Medical Leave, Conference..."
            class="w-full px-4 py-2.5 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent"
          />
        </div>
        <button
          type="submit"
          :disabled="adding"
          class="px-6 py-2.5 bg-blue-600 hover:bg-blue-700 text-white font-medium rounded-lg shadow-sm transition-colors disabled:opacity-50 disabled:cursor-not-allowed"
        >
          {{ adding ? 'Adding...' : 'Add Blocked Date' }}
        </button>
      </form>
      <p class="mt-3 text-xs text-gray-500">
        * Leave start/end time empty to block the entire day
      </p>
    </div>

    <!-- Blocked Dates List -->
    <div class="bg-white border border-gray-200 rounded-xl shadow-sm overflow-hidden">
      <div class="px-6 py-4 border-b border-gray-200">
        <h2 class="text-lg font-semibold text-gray-900">Your Blocked Dates</h2>
      </div>

      <div v-if="loading" class="flex justify-center items-center py-12">
        <div class="animate-spin rounded-full h-8 w-8 border-b-2 border-blue-600"></div>
      </div>

      <div v-else-if="blockedDates.length === 0" class="text-center py-12">
        <svg class="mx-auto h-12 w-12 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M8 7V3m8 4V3m-9 8h10M5 21h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v12a2 2 0 002 2z" />
        </svg>
        <h3 class="mt-2 text-sm font-semibold text-gray-900">No blocked dates</h3>
        <p class="mt-1 text-sm text-gray-500">You haven't blocked any dates yet.</p>
      </div>

      <div v-else class="divide-y divide-gray-200">
        <div
          v-for="blockedDate in sortedBlockedDates"
          :key="blockedDate.id"
          class="px-6 py-4 flex items-center justify-between hover:bg-gray-50 transition-colors"
        >
          <div class="flex items-center gap-4">
            <div class="h-12 w-12 rounded-lg flex items-center justify-center" :class="isPastDate(blockedDate.blocked_date) ? 'bg-gray-100' : 'bg-red-100'">
              <svg class="h-6 w-6" :class="isPastDate(blockedDate.blocked_date) ? 'text-gray-400' : 'text-red-600'" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12" />
              </svg>
            </div>
            <div>
              <div class="font-medium" :class="isPastDate(blockedDate.blocked_date) ? 'text-gray-400' : 'text-gray-900'">
                {{ formatDate(blockedDate.blocked_date) }}
                <span v-if="isPastDate(blockedDate.blocked_date)" class="ml-2 text-xs bg-gray-100 text-gray-500 px-2 py-0.5 rounded">Past</span>
                <span v-else-if="isToday(blockedDate.blocked_date)" class="ml-2 text-xs bg-yellow-100 text-yellow-700 px-2 py-0.5 rounded">Today</span>
              </div>
              <div class="text-sm text-gray-500">
                <span v-if="blockedDate.start_time && blockedDate.end_time">
                  {{ formatTime(blockedDate.start_time) }} - {{ formatTime(blockedDate.end_time) }}
                </span>
                <span v-else>All day</span>
                <span v-if="blockedDate.reason" class="ml-2">• {{ blockedDate.reason }}</span>
              </div>
            </div>
          </div>
          <button
            @click="removeBlockedDate(blockedDate.id)"
            :disabled="removing === blockedDate.id"
            class="p-2 text-gray-400 hover:text-red-600 hover:bg-red-50 rounded-lg transition-colors disabled:opacity-50"
            title="Remove blocked date"
          >
            <svg v-if="removing === blockedDate.id" class="animate-spin h-5 w-5" fill="none" viewBox="0 0 24 24">
              <circle class="opacity-25" cx="12" cy="12" r="10" stroke="currentColor" stroke-width="4"></circle>
              <path class="opacity-75" fill="currentColor" d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4zm2 5.291A7.962 7.962 0 014 12H0c0 3.042 1.135 5.824 3 7.938l3-2.647z"></path>
            </svg>
            <svg v-else class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 7l-.867 12.142A2 2 0 0116.138 21H7.862a2 2 0 01-1.995-1.858L5 7m5 4v6m4-6v6m1-10V4a1 1 0 00-1-1h-4a1 1 0 00-1 1v3M4 7h16" />
            </svg>
          </button>
        </div>
      </div>
    </div>


  </div>
</template>

<script setup>
import { ref, computed, onMounted } from 'vue'
import { scheduleService } from '@/services/schedule'
import { useToast } from '@/composables/useToast'

const { success: showToastSuccess, error: showToastError } = useToast()

const loading = ref(true)
const adding = ref(false)
const removing = ref(null)
const blockedDates = ref([])

const today = new Date()
const minDate = computed(() => {
  return today.toISOString().split('T')[0]
})

const newBlockedDate = ref({
  blocked_date: '',
  start_time: '',
  end_time: '',
  reason: ''
})

const sortedBlockedDates = computed(() => {
  return [...blockedDates.value].sort((a, b) => 
    new Date(a.blocked_date) - new Date(b.blocked_date)
  )
})

const formatDate = (dateStr) => {
  const date = new Date(dateStr + 'T00:00:00')
  return date.toLocaleDateString('en-US', {
    weekday: 'long',
    year: 'numeric',
    month: 'long',
    day: 'numeric'
  })
}

const formatTime = (timeStr) => {
  if (!timeStr) return ''
  const [hours, minutes] = timeStr.split(':')
  const date = new Date()
  date.setHours(parseInt(hours), parseInt(minutes))
  return date.toLocaleTimeString('en-US', {
    hour: 'numeric',
    minute: '2-digit',
    hour12: true
  })
}

const isPastDate = (dateStr) => {
  const date = new Date(dateStr + 'T23:59:59')
  return date < today
}

const isToday = (dateStr) => {
  const date = new Date(dateStr + 'T00:00:00')
  return date.toDateString() === today.toDateString()
}

const fetchBlockedDates = async () => {
  loading.value = true
  try {
    const response = await scheduleService.getBlockedDates()
    blockedDates.value = response.data || []
  } catch (error) {
    console.error('Failed to fetch blocked dates:', error)
    showToastError('Failed to load blocked dates')
  } finally {
    loading.value = false
  }
}

const addBlockedDate = async () => {
  if (!newBlockedDate.value.blocked_date) return

  adding.value = true
  try {
    const payload = {
      blocked_date: newBlockedDate.value.blocked_date,
      reason: newBlockedDate.value.reason || null
    }
    
    // Only include times if both are provided
    if (newBlockedDate.value.start_time && newBlockedDate.value.end_time) {
      payload.start_time = newBlockedDate.value.start_time
      payload.end_time = newBlockedDate.value.end_time
    }

    const response = await scheduleService.addBlockedDate(payload)
    blockedDates.value.push(response.data)
    
    // Reset form
    newBlockedDate.value = {
      blocked_date: '',
      start_time: '',
      end_time: '',
      reason: ''
    }
    
    showToastSuccess('Blocked date added successfully!')
  } catch (error) {
    console.error('Failed to add blocked date:', error)
    showToastError(error.response?.data?.message || 'Failed to add blocked date')
  } finally {
    adding.value = false
  }
}

const removeBlockedDate = async (id) => {
  removing.value = id
  try {
    await scheduleService.removeBlockedDate(id)
    blockedDates.value = blockedDates.value.filter(bd => bd.id !== id)
    
    showToastSuccess('Blocked date removed successfully!')
  } catch (error) {
    console.error('Failed to remove blocked date:', error)
    showToastError(error.response?.data?.message || 'Failed to remove blocked date')
  } finally {
    removing.value = null
  }
}

onMounted(() => {
  fetchBlockedDates()
})
</script>
