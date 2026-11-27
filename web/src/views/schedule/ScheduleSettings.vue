<template>
  <div>
    <div class="mb-8">
      <h1 class="text-3xl font-bold text-gray-900">Schedule Settings</h1>
      <p class="mt-2 text-sm text-gray-600">Set your weekly availability for consultations</p>
    </div>

    <!-- Loading State -->
    <div v-if="loading" class="flex justify-center items-center py-12">
      <div class="animate-spin rounded-full h-8 w-8 border-b-2 border-blue-600"></div>
    </div>

    <!-- Schedule Form -->
    <div v-else class="bg-white border border-gray-200 rounded-xl shadow-sm overflow-hidden">
      <div class="p-6 border-b border-gray-200">
        <div class="flex items-center justify-between">
          <div>
            <h2 class="text-lg font-semibold text-gray-900">Weekly Availability</h2>
            <p class="text-sm text-gray-500 mt-1">Configure your working hours for each day of the week</p>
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

      <!-- Schedule Grid -->
      <div class="divide-y divide-gray-200">
        <div
          v-for="(day, index) in daysOfWeek"
          :key="day.value"
          class="px-6 py-4 hover:bg-gray-50 transition-colors"
        >
          <!-- Day Row -->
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

            <!-- Time Range + Slot Duration -->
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
                <label class="text-sm text-gray-500">Slot Duration</label>
                <select
                  v-model="schedules[index].slot_duration_minutes"
                  class="px-3 py-2 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent text-sm"
                >
                  <option :value="15">15 minutes</option>
                  <option :value="30">30 minutes</option>
                  <option :value="45">45 minutes</option>
                  <option :value="60">1 hour</option>
                  <option :value="90">1.5 hours</option>
                  <option :value="120">2 hours</option>
                </select>
              </div>

              <!-- Add Break Button -->
              <button
                @click="toggleAddBreak(day.value)"
                class="ml-auto flex items-center gap-1 text-sm text-orange-600 hover:text-orange-700 font-medium"
              >
                <svg class="h-4 w-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 4v16m8-8H4" />
                </svg>
                Add Break
              </button>
            </div>

            <!-- Unavailable Label -->
            <div v-else class="flex-1">
              <span class="text-sm text-gray-400 italic">Unavailable</span>
            </div>
          </div>

          <!-- Break Times Section (shown when day is active) -->
          <div v-if="schedules[index].is_active" class="mt-3 ml-36 pl-6 border-l-2 border-orange-100">
            <!-- Existing Break Times -->
            <div
              v-for="brk in breakTimesByDay[day.value] || []"
              :key="brk.id"
              class="flex items-center gap-3 mb-2"
            >
              <svg class="h-4 w-4 text-orange-400 flex-shrink-0" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8v4l3 3m6-3a9 9 0 11-18 0 9 9 0 0118 0z" />
              </svg>
              <span class="text-sm text-gray-700">
                <span class="font-medium">{{ formatTime(brk.start_time) }} – {{ formatTime(brk.end_time) }}</span>
                <span v-if="brk.label" class="text-gray-500 ml-1">({{ brk.label }})</span>
              </span>
              <button
                @click="deleteBreakTime(brk.id, day.value)"
                class="text-gray-400 hover:text-red-500 transition-colors"
                title="Remove break"
              >
                <svg class="h-4 w-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12" />
                </svg>
              </button>
            </div>

            <!-- Add Break Form -->
            <div v-if="addBreakForms[day.value]" class="flex items-center gap-2 mt-2 flex-wrap">
              <input
                type="time"
                v-model="newBreak[day.value].start_time"
                class="px-2 py-1.5 border border-gray-300 rounded-lg text-sm focus:ring-2 focus:ring-orange-400 focus:border-transparent"
              />
              <span class="text-sm text-gray-500">to</span>
              <input
                type="time"
                v-model="newBreak[day.value].end_time"
                class="px-2 py-1.5 border border-gray-300 rounded-lg text-sm focus:ring-2 focus:ring-orange-400 focus:border-transparent"
              />
              <input
                type="text"
                v-model="newBreak[day.value].label"
                placeholder="Label (e.g. Lunch)"
                class="px-2 py-1.5 border border-gray-300 rounded-lg text-sm focus:ring-2 focus:ring-orange-400 focus:border-transparent w-36"
              />
              <button
                @click="saveBreakTime(day.value)"
                :disabled="savingBreak[day.value]"
                class="px-3 py-1.5 bg-orange-500 hover:bg-orange-600 text-white text-sm font-medium rounded-lg disabled:opacity-50 transition-colors"
              >
                {{ savingBreak[day.value] ? 'Saving…' : 'Save' }}
              </button>
              <button
                @click="cancelAddBreak(day.value)"
                class="px-3 py-1.5 border border-gray-300 text-sm text-gray-600 rounded-lg hover:bg-gray-50 transition-colors"
              >
                Cancel
              </button>
            </div>

            <!-- Empty state hint -->
            <p
              v-if="!(breakTimesByDay[day.value]?.length) && !addBreakForms[day.value]"
              class="text-xs text-gray-400 italic"
            >
              No break times set. Click "+ Add Break" to add one.
            </p>
          </div>
        </div>
      </div>
    </div>

    <!-- Quick Actions -->
    <div class="mt-6 bg-white border border-gray-200 rounded-xl shadow-sm p-6">
      <h3 class="text-lg font-semibold text-gray-900 mb-4">Quick Actions</h3>
      <div class="flex flex-wrap gap-3">
        <button
          @click="setWeekdaysOnly"
          class="px-4 py-2 border border-gray-300 rounded-lg text-sm font-medium text-gray-700 hover:bg-gray-50 transition-colors"
        >
          Weekdays Only (Mon-Fri)
        </button>
        <button
          @click="setAllDays"
          class="px-4 py-2 border border-gray-300 rounded-lg text-sm font-medium text-gray-700 hover:bg-gray-50 transition-colors"
        >
          All Days
        </button>
        <button
          @click="clearAllDays"
          class="px-4 py-2 border border-gray-300 rounded-lg text-sm font-medium text-gray-700 hover:bg-gray-50 transition-colors"
        >
          Clear All
        </button>
        <button
          @click="applyToAll"
          class="px-4 py-2 border border-gray-300 rounded-lg text-sm font-medium text-gray-700 hover:bg-gray-50 transition-colors"
        >
          Apply First Day's Time to All Active
        </button>
      </div>
    </div>

    <!-- Links to other schedule features -->
    <div class="mt-6 grid grid-cols-1 md:grid-cols-2 gap-6">
      <router-link
        to="/schedule/blocked-dates"
        class="bg-white border border-gray-200 rounded-xl shadow-sm p-6 hover:border-blue-300 transition-colors"
      >
        <div class="flex items-center gap-4">
          <div class="h-12 w-12 bg-red-100 rounded-lg flex items-center justify-center">
            <svg class="h-6 w-6 text-red-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12" />
            </svg>
          </div>
          <div>
            <h3 class="text-lg font-semibold text-gray-900">Blocked Dates</h3>
            <p class="text-sm text-gray-500">Manage specific dates when you're unavailable</p>
          </div>
          <svg class="h-5 w-5 text-gray-400 ml-auto" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5l7 7-7 7" />
          </svg>
        </div>
      </router-link>

      <router-link
        to="/schedule/consultations"
        class="bg-white border border-gray-200 rounded-xl shadow-sm p-6 hover:border-blue-300 transition-colors"
      >
        <div class="flex items-center gap-4">
          <div class="h-12 w-12 bg-green-100 rounded-lg flex items-center justify-center">
            <svg class="h-6 w-6 text-green-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M8 7V3m8 4V3m-9 8h10M5 21h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v12a2 2 0 002 2z" />
            </svg>
          </div>
          <div>
            <h3 class="text-lg font-semibold text-gray-900">Upcoming Consultations</h3>
            <p class="text-sm text-gray-500">View your scheduled consultations calendar</p>
          </div>
          <svg class="h-5 w-5 text-gray-400 ml-auto" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5l7 7-7 7" />
          </svg>
        </div>
      </router-link>
    </div>
  </div>
</template>

<script setup>
import { ref, reactive, onMounted } from 'vue'
import { scheduleService } from '@/services/schedule'
import { useToast } from '@/composables/useToast'

const { success: showToastSuccess, error: showToastError } = useToast()

const loading = ref(true)
const saving = ref(false)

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

// Break times keyed by day_of_week
const breakTimesByDay = reactive({})

// Which days have the "Add Break" form open
const addBreakForms = reactive({})

// New break time input per day
const newBreak = reactive({})

// Saving state per day's break form
const savingBreak = reactive({})

// Ensure every day has an initialized entry so v-for never sees undefined
const initAllDayState = () => {
  daysOfWeek.forEach(({ value }) => {
    if (!breakTimesByDay[value]) breakTimesByDay[value] = []
    if (!newBreak[value]) newBreak[value] = { start_time: '12:00', end_time: '13:00', label: '' }
    if (addBreakForms[value] === undefined) addBreakForms[value] = false
  })
}

const initBreakState = (dayValue) => {
  if (!newBreak[dayValue]) {
    newBreak[dayValue] = { start_time: '12:00', end_time: '13:00', label: '' }
  }
}

const formatTime = (time) => {
  if (!time) return ''
  const [h, m] = time.split(':').map(Number)
  const suffix = h >= 12 ? 'PM' : 'AM'
  const hour = h % 12 || 12
  return `${hour}:${String(m).padStart(2, '0')} ${suffix}`
}

const fetchSchedules = async () => {
  loading.value = true
  try {
    const response = await scheduleService.getMySchedule()
    const existingSchedules = response.data || []

    schedules.value = daysOfWeek.map(day => {
      const existing = existingSchedules.find(s => s.day_of_week === day.value)
      if (existing) {
        // Populate break times for this day
        if (existing.break_times) {
          breakTimesByDay[day.value] = existing.break_times
        }
        return {
          ...existing,
          start_time: existing.start_time?.substring(0, 5) || '09:00',
          end_time: existing.end_time?.substring(0, 5) || '17:00'
        }
      }
      return getDefaultSchedule(day.value)
    })
  } catch (error) {
    console.error('Failed to fetch schedules:', error)
    showToastError('Failed to load schedules')
  } finally {
    loading.value = false
  }
}

const saveAllSchedules = async () => {
  saving.value = true
  try {
    const schedulesToSave = schedules.value.map(s => ({
      day_of_week: s.day_of_week,
      start_time: s.start_time,
      end_time: s.end_time,
      slot_duration_minutes: s.slot_duration_minutes,
      is_active: s.is_active
    }))

    await scheduleService.bulkUpdateSchedule(schedulesToSave)
    showToastSuccess('Schedule saved successfully!')
  } catch (error) {
    console.error('Failed to save schedules:', error)
    showToastError(error.response?.data?.message || 'Failed to save schedules')
  } finally {
    saving.value = false
  }
}

// ── Break Time Actions ──────────────────────────────────────

const toggleAddBreak = (dayValue) => {
  initBreakState(dayValue)
  addBreakForms[dayValue] = !addBreakForms[dayValue]
}

const cancelAddBreak = (dayValue) => {
  addBreakForms[dayValue] = false
  newBreak[dayValue] = { start_time: '12:00', end_time: '13:00', label: '' }
}

const saveBreakTime = async (dayValue) => {
  const data = newBreak[dayValue]
  if (!data.start_time || !data.end_time) {
    showToastError('Please set both start and end time for the break.')
    return
  }
  if (data.start_time >= data.end_time) {
    showToastError('Break end time must be after start time.')
    return
  }

  savingBreak[dayValue] = true
  try {
    const res = await scheduleService.addBreakTime({
      day_of_week: dayValue,
      start_time: data.start_time,
      end_time: data.end_time,
      label: data.label || null,
    })
    if (!breakTimesByDay[dayValue]) breakTimesByDay[dayValue] = []
    breakTimesByDay[dayValue].push(res.data)
    cancelAddBreak(dayValue)
    showToastSuccess('Break time added.')
  } catch (err) {
    showToastError(err.response?.data?.message || 'Failed to add break time.')
  } finally {
    savingBreak[dayValue] = false
  }
}

const deleteBreakTime = async (id, dayValue) => {
  try {
    await scheduleService.removeBreakTime(id)
    if (breakTimesByDay[dayValue]) {
      breakTimesByDay[dayValue] = breakTimesByDay[dayValue].filter(b => b.id !== id)
    }
    showToastSuccess('Break time removed.')
  } catch (err) {
    showToastError(err.response?.data?.message || 'Failed to remove break time.')
  }
}

// ── Quick Actions ───────────────────────────────────────────

const setWeekdaysOnly = () => {
  schedules.value.forEach((schedule, index) => {
    schedule.is_active = index >= 1 && index <= 5
  })
}

const setAllDays = () => {
  schedules.value.forEach(schedule => {
    schedule.is_active = true
  })
}

const clearAllDays = () => {
  schedules.value.forEach(schedule => {
    schedule.is_active = false
  })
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

onMounted(() => {
  initAllDayState()
  fetchSchedules()
})
</script>
