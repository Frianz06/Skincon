<template>
  <div class="p-6 max-w-4xl mx-auto">
    <div class="mb-6">
      <router-link to="/hr/work-schedules" class="text-sm text-blue-600 hover:text-blue-800">&larr; Back to Schedules</router-link>
      <h1 class="text-2xl font-bold text-gray-800 mt-2">{{ isEdit ? 'Edit Schedule' : 'Create Schedule' }}</h1>
    </div>

    <div v-if="loading" class="flex justify-center py-12">
      <div class="animate-spin h-8 w-8 border-4 border-blue-500 rounded-full border-t-transparent"></div>
    </div>

    <form v-else @submit.prevent="save" class="space-y-6">
      <!-- Basic Info -->
      <div class="bg-white rounded-lg shadow p-6">
        <h2 class="text-lg font-semibold text-gray-800 mb-4">Schedule Details</h2>
        <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Name *</label>
            <input v-model="form.name" type="text" required
              class="w-full border rounded-lg px-3 py-2 text-sm focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
              placeholder="e.g. Morning Shift">
          </div>
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Code</label>
            <input v-model="form.code" type="text"
              class="w-full border rounded-lg px-3 py-2 text-sm focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
              placeholder="e.g. MORNING">
          </div>
          <div class="md:col-span-2">
            <label class="block text-sm font-medium text-gray-700 mb-1">Description</label>
            <textarea v-model="form.description" rows="2"
              class="w-full border rounded-lg px-3 py-2 text-sm focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
              placeholder="Brief description of this schedule"></textarea>
          </div>
          <div class="flex items-center space-x-4">
            <label class="flex items-center space-x-2">
              <input v-model="form.is_default" type="checkbox" class="rounded border-gray-300 text-blue-600">
              <span class="text-sm text-gray-700">Set as default schedule</span>
            </label>
          </div>
        </div>
      </div>

      <!-- Day Configuration -->
      <div class="bg-white rounded-lg shadow p-6">
        <h2 class="text-lg font-semibold text-gray-800 mb-4">Weekly Schedule</h2>
        <div class="space-y-3">
          <div v-for="day in form.days" :key="day.day_of_week"
            class="flex items-center space-x-4 p-3 rounded-lg"
            :class="day.is_rest_day ? 'bg-gray-50' : 'bg-blue-50/50'">
            <div class="w-24 font-medium text-sm text-gray-700">{{ dayName(day.day_of_week) }}</div>
            <label class="flex items-center space-x-2 w-24">
              <input v-model="day.is_rest_day" type="checkbox" class="rounded border-gray-300 text-gray-500"
                @change="onRestDayToggle(day)">
              <span class="text-sm text-gray-600">Rest Day</span>
            </label>
            <template v-if="!day.is_rest_day">
              <div class="flex items-center space-x-2">
                <label class="text-xs text-gray-500">Start</label>
                <input v-model="day.start_time" type="time"
                  class="border rounded px-2 py-1 text-sm focus:ring-1 focus:ring-blue-500">
              </div>
              <div class="flex items-center space-x-2">
                <label class="text-xs text-gray-500">End</label>
                <input v-model="day.end_time" type="time"
                  class="border rounded px-2 py-1 text-sm focus:ring-1 focus:ring-blue-500">
              </div>
              <div class="flex items-center space-x-2">
                <label class="text-xs text-gray-500">Break</label>
                <input v-model="day.break_start" type="time"
                  class="border rounded px-2 py-1 text-sm w-24 focus:ring-1 focus:ring-blue-500">
                <span class="text-xs text-gray-400">to</span>
                <input v-model="day.break_end" type="time"
                  class="border rounded px-2 py-1 text-sm w-24 focus:ring-1 focus:ring-blue-500">
              </div>
              <div class="text-sm text-gray-600 ml-auto font-medium">
                {{ day.total_hours || 0 }}h
              </div>
            </template>
            <span v-else class="text-sm text-gray-400 italic">No work</span>
          </div>
        </div>

        <!-- Summary -->
        <div class="mt-4 pt-4 border-t flex justify-between text-sm">
          <span class="text-gray-600">Total: <strong>{{ totalWorkDays }}</strong> work days, <strong>{{ totalWeeklyHours }}</strong> hours/week</span>
        </div>
      </div>

      <!-- Actions -->
      <div class="flex justify-end space-x-3">
        <router-link to="/hr/work-schedules" class="px-4 py-2 border rounded-lg text-sm text-gray-700 hover:bg-gray-50">Cancel</router-link>
        <button type="submit" :disabled="saving"
          class="bg-blue-600 text-white px-6 py-2 rounded-lg hover:bg-blue-700 text-sm font-medium disabled:opacity-50">
          {{ saving ? 'Saving...' : (isEdit ? 'Update Schedule' : 'Create Schedule') }}
        </button>
      </div>
    </form>
  </div>
</template>

<script setup>
import { ref, computed, onMounted, watch } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import hrService from '@/services/hr'
import { useToast } from '@/composables/useToast'

const route = useRoute()
const router = useRouter()
const toast = useToast()
const isEdit = computed(() => !!route.params.id)
const loading = ref(false)
const saving = ref(false)

const defaultDays = () => [0, 1, 2, 3, 4, 5, 6].map(d => ({
  day_of_week: d,
  is_rest_day: d === 0 || d === 6,
  start_time: (d === 0 || d === 6) ? null : '08:00',
  end_time: (d === 0 || d === 6) ? null : '17:00',
  break_start: (d === 0 || d === 6) ? null : '12:00',
  break_end: (d === 0 || d === 6) ? null : '13:00',
  total_hours: (d === 0 || d === 6) ? null : 8,
}))

const form = ref({
  name: '',
  code: '',
  description: '',
  is_default: false,
  days: defaultDays(),
})

const dayName = (d) => ['Sunday', 'Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday'][d]

const calcHoursForDay = (day) => {
  if (!day.start_time || !day.end_time) return 0
  const [sh, sm] = day.start_time.split(':').map(Number)
  const [eh, em] = day.end_time.split(':').map(Number)
  let total = (eh * 60 + em) - (sh * 60 + sm)
  if (day.break_start && day.break_end) {
    const [bsh, bsm] = day.break_start.split(':').map(Number)
    const [beh, bem] = day.break_end.split(':').map(Number)
    total -= (beh * 60 + bem) - (bsh * 60 + bsm)
  }
  const hours = Math.round((total / 60) * 100) / 100
  return hours > 0 ? hours : 0
}

// Watch time changes to update total_hours reactively
watch(() => form.value.days.map(d => `${d.start_time}|${d.end_time}|${d.break_start}|${d.break_end}`), () => {
  form.value.days.forEach(day => {
    if (!day.is_rest_day) {
      day.total_hours = calcHoursForDay(day)
    }
  })
}, { deep: true })

const onRestDayToggle = (day) => {
  if (day.is_rest_day) {
    day.start_time = null
    day.end_time = null
    day.break_start = null
    day.break_end = null
    day.total_hours = null
  } else {
    day.start_time = '08:00'
    day.end_time = '17:00'
    day.break_start = '12:00'
    day.break_end = '13:00'
    day.total_hours = 8
  }
}

const totalWorkDays = computed(() => form.value.days.filter(d => !d.is_rest_day).length)
const totalWeeklyHours = computed(() => {
  return form.value.days.filter(d => !d.is_rest_day).reduce((sum, d) => sum + (parseFloat(d.total_hours) || 0), 0)
})

const loadSchedule = async () => {
  if (!isEdit.value) return
  loading.value = true
  try {
    const res = await hrService.getWorkSchedule(route.params.id)
    const data = res.data
    form.value.name = data.name
    form.value.code = data.code
    form.value.description = data.description
    form.value.is_default = data.is_default
    if (data.days && data.days.length) {
      form.value.days = [0, 1, 2, 3, 4, 5, 6].map(dow => {
        const existing = data.days.find(d => d.day_of_week === dow)
        return existing ? {
          day_of_week: dow,
          is_rest_day: existing.is_rest_day,
          start_time: existing.start_time?.substring(0, 5) || null,
          end_time: existing.end_time?.substring(0, 5) || null,
          break_start: existing.break_start?.substring(0, 5) || null,
          break_end: existing.break_end?.substring(0, 5) || null,
          total_hours: existing.total_hours,
        } : { day_of_week: dow, is_rest_day: true, start_time: null, end_time: null, break_start: null, break_end: null, total_hours: null }
      })
    }
  } catch (err) {
    console.error('Failed to load schedule:', err)
  } finally {
    loading.value = false
  }
}

const save = async () => {
  saving.value = true
  try {
    const payload = {
      name: form.value.name,
      code: form.value.code || null,
      description: form.value.description || null,
      is_default: form.value.is_default,
      days: form.value.days,
    }
    if (isEdit.value) {
      await hrService.updateWorkSchedule(route.params.id, payload)
    } else {
      await hrService.createWorkSchedule(payload)
    }
    router.push('/hr/work-schedules')
  } catch (err) {
    toast.error(err.response?.data?.message || 'Failed to save schedule')
  } finally {
    saving.value = false
  }
}

onMounted(loadSchedule)
</script>
