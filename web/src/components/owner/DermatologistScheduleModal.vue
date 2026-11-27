<template>
  <div class="fixed inset-0 z-50 overflow-y-auto">
    <div class="flex items-center justify-center min-h-screen px-4 pt-4 pb-20 text-center sm:block sm:p-0">
      <div class="fixed inset-0 transition-opacity bg-black/50 backdrop-blur-sm" @click="$emit('close')"></div>

      <span class="hidden sm:inline-block sm:align-middle sm:h-screen" aria-hidden="true">&#8203;</span>

      <div class="relative inline-block w-full max-w-3xl my-8 overflow-hidden text-left align-middle transition-all transform bg-white shadow-xl rounded-2xl z-10">
        <!-- Header -->
        <div class="flex items-center justify-between px-6 py-4 border-b border-gray-200">
          <div>
            <h3 class="text-lg font-bold text-gray-900">
              Manage Schedule — {{ dermatologist.name }}
            </h3>
            <p class="text-sm text-gray-500 mt-0.5">Configure weekly availability for this dermatologist</p>
          </div>
          <button @click="$emit('close')" class="text-gray-400 hover:text-gray-600 p-1 rounded-lg hover:bg-gray-100">
            <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12" />
            </svg>
          </button>
        </div>

        <!-- Loading -->
        <div v-if="loading" class="flex justify-center py-16">
          <div class="animate-spin rounded-full h-8 w-8 border-b-2 border-blue-600"></div>
        </div>

        <!-- Schedule Form -->
        <div v-else>
          <!-- Schedule Grid -->
          <div class="divide-y divide-gray-100 max-h-[28rem] overflow-y-auto">
            <div
              v-for="(day, index) in daysOfWeek"
              :key="day.value"
              class="px-6 py-3 hover:bg-gray-50 transition-colors"
            >
              <div class="flex items-center gap-4">
                <!-- Day Toggle -->
                <div class="w-32 flex items-center">
                  <label class="relative inline-flex items-center cursor-pointer">
                    <input
                      type="checkbox"
                      v-model="schedules[index].is_active"
                      class="sr-only peer"
                    />
                    <div class="w-10 h-5 bg-gray-200 peer-focus:outline-none peer-focus:ring-4 peer-focus:ring-blue-300 rounded-full peer peer-checked:after:translate-x-full peer-checked:after:border-white after:content-[''] after:absolute after:top-[2px] after:left-[2px] after:bg-white after:border-gray-300 after:border after:rounded-full after:h-4 after:w-4 after:transition-all peer-checked:bg-blue-600"></div>
                    <span class="ml-2 text-sm font-medium" :class="schedules[index].is_active ? 'text-gray-900' : 'text-gray-400'">
                      {{ day.label }}
                    </span>
                  </label>
                </div>

                <!-- Time Controls -->
                <div v-if="schedules[index].is_active" class="flex-1 flex items-center gap-3 flex-wrap">
                  <div class="flex items-center gap-1.5">
                    <label class="text-xs text-gray-500">From</label>
                    <input
                      type="time"
                      v-model="schedules[index].start_time"
                      class="px-2 py-1.5 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent text-sm"
                    />
                  </div>
                  <div class="flex items-center gap-1.5">
                    <label class="text-xs text-gray-500">To</label>
                    <input
                      type="time"
                      v-model="schedules[index].end_time"
                      class="px-2 py-1.5 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent text-sm"
                    />
                  </div>
                  <div class="flex items-center gap-1.5">
                    <label class="text-xs text-gray-500">Slot</label>
                    <select
                      v-model="schedules[index].slot_duration_minutes"
                      class="px-2 py-1.5 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent text-sm"
                    >
                      <option :value="15">15 min</option>
                      <option :value="30">30 min</option>
                      <option :value="45">45 min</option>
                      <option :value="60">1 hr</option>
                      <option :value="90">1.5 hr</option>
                      <option :value="120">2 hr</option>
                    </select>
                  </div>
                </div>

                <!-- Unavailable -->
                <div v-else class="flex-1">
                  <span class="text-xs text-gray-400 italic">Unavailable</span>
                </div>
              </div>
            </div>
          </div>

          <!-- Quick Actions -->
          <div class="px-6 py-3 border-t border-gray-100 bg-gray-50">
            <div class="flex flex-wrap gap-2">
              <button @click="setWeekdaysOnly" class="px-3 py-1.5 border border-gray-300 rounded-lg text-xs font-medium text-gray-600 hover:bg-white transition-colors">
                Weekdays Only
              </button>
              <button @click="setAllDays" class="px-3 py-1.5 border border-gray-300 rounded-lg text-xs font-medium text-gray-600 hover:bg-white transition-colors">
                All Days
              </button>
              <button @click="clearAllDays" class="px-3 py-1.5 border border-gray-300 rounded-lg text-xs font-medium text-gray-600 hover:bg-white transition-colors">
                Clear All
              </button>
              <button @click="applyToAll" class="px-3 py-1.5 border border-gray-300 rounded-lg text-xs font-medium text-gray-600 hover:bg-white transition-colors">
                Apply First to All Active
              </button>
            </div>
          </div>

          <!-- Error -->
          <div v-if="error" class="mx-6 mb-3 rounded-lg bg-red-50 border border-red-200 p-3">
            <p class="text-sm text-red-800">{{ error }}</p>
          </div>

          <!-- Footer Actions -->
          <div class="flex items-center justify-end gap-3 px-6 py-4 border-t border-gray-200">
            <button
              type="button"
              @click="$emit('close')"
              class="px-4 py-2 border border-gray-300 text-sm font-medium rounded-lg text-gray-700 bg-white hover:bg-gray-50"
            >
              Cancel
            </button>
            <button
              @click="saveSchedules"
              :disabled="saving"
              class="px-5 py-2 bg-blue-600 hover:bg-blue-700 text-white text-sm font-semibold rounded-lg shadow-sm transition-colors disabled:opacity-50 flex items-center"
            >
              <svg v-if="saving" class="animate-spin -ml-1 mr-2 h-4 w-4 text-white" fill="none" viewBox="0 0 24 24">
                <circle class="opacity-25" cx="12" cy="12" r="10" stroke="currentColor" stroke-width="4"></circle>
                <path class="opacity-75" fill="currentColor" d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4zm2 5.291A7.962 7.962 0 014 12H0c0 3.042 1.135 5.824 3 7.938l3-2.647z"></path>
              </svg>
              {{ saving ? 'Saving...' : 'Save Schedule' }}
            </button>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import { scheduleService } from '@/services/schedule'

const props = defineProps({
  dermatologist: {
    type: Object,
    required: true
  }
})

const emit = defineEmits(['close', 'saved'])

const loading = ref(true)
const saving = ref(false)
const error = ref('')

const daysOfWeek = [
  { value: 0, label: 'Sunday' },
  { value: 1, label: 'Monday' },
  { value: 2, label: 'Tuesday' },
  { value: 3, label: 'Wednesday' },
  { value: 4, label: 'Thursday' },
  { value: 5, label: 'Friday' },
  { value: 6, label: 'Saturday' }
]

const getDefaultSchedule = (dayOfWeek) => ({
  day_of_week: dayOfWeek,
  start_time: '09:00',
  end_time: '17:00',
  slot_duration_minutes: 30,
  is_active: false
})

const schedules = ref(daysOfWeek.map(day => getDefaultSchedule(day.value)))

const fetchSchedules = async () => {
  loading.value = true
  try {
    const response = await scheduleService.getDermatologistSchedule(props.dermatologist.id)
    const existingSchedules = response.data || []

    schedules.value = daysOfWeek.map(day => {
      const existing = existingSchedules.find(s => s.day_of_week === day.value)
      if (existing) {
        return {
          ...existing,
          start_time: existing.start_time?.substring(0, 5) || '09:00',
          end_time: existing.end_time?.substring(0, 5) || '17:00'
        }
      }
      return getDefaultSchedule(day.value)
    })
  } catch (err) {
    error.value = err.response?.data?.message || 'Failed to load schedule'
  } finally {
    loading.value = false
  }
}

const saveSchedules = async () => {
  saving.value = true
  error.value = ''
  try {
    const schedulesToSave = schedules.value.map(s => ({
      day_of_week: s.day_of_week,
      start_time: s.start_time,
      end_time: s.end_time,
      slot_duration_minutes: s.slot_duration_minutes,
      is_active: s.is_active
    }))

    await scheduleService.adminBulkUpdateSchedule(props.dermatologist.id, schedulesToSave)
    emit('saved')
    emit('close')
  } catch (err) {
    error.value = err.response?.data?.message || 'Failed to save schedule'
  } finally {
    saving.value = false
  }
}

const setWeekdaysOnly = () => {
  schedules.value.forEach((schedule, index) => {
    schedule.is_active = index >= 1 && index <= 5
  })
}

const setAllDays = () => {
  schedules.value.forEach(schedule => { schedule.is_active = true })
}

const clearAllDays = () => {
  schedules.value.forEach(schedule => { schedule.is_active = false })
}

const applyToAll = () => {
  const firstActive = schedules.value.find(s => s.is_active)
  if (firstActive) {
    schedules.value.forEach(schedule => {
      if (schedule.is_active) {
        schedule.start_time = firstActive.start_time
        schedule.end_time = firstActive.end_time
        schedule.slot_duration_minutes = firstActive.slot_duration_minutes
      }
    })
  }
}

onMounted(fetchSchedules)
</script>
