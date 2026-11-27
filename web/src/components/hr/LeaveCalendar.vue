<template>
  <div class="bg-white rounded-lg shadow p-4">
    <div class="flex justify-between items-center mb-4">
      <h3 class="text-lg font-semibold text-gray-800">Team Leave Calendar</h3>
      <div class="flex items-center space-x-2">
        <button @click="prevWeek" class="p-1 rounded hover:bg-gray-100">
          <svg class="h-5 w-5 text-gray-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 19l-7-7 7-7" />
          </svg>
        </button>
        <span class="text-sm text-gray-600 min-w-[180px] text-center">{{ weekLabel }}</span>
        <button @click="nextWeek" class="p-1 rounded hover:bg-gray-100">
          <svg class="h-5 w-5 text-gray-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5l7 7-7 7" />
          </svg>
        </button>
      </div>
    </div>

    <div v-if="loading" class="flex justify-center py-8">
      <div class="animate-spin h-6 w-6 border-4 border-blue-500 rounded-full border-t-transparent"></div>
    </div>

    <template v-else>
      <!-- Day headers -->
      <div class="grid gap-1" :style="gridStyle">
        <div class="text-sm font-medium text-gray-500 py-2"></div>
        <div v-for="day in weekDays" :key="day.date"
          class="text-center text-xs font-medium py-2"
          :class="day.isToday ? 'text-blue-600 font-bold' : 'text-gray-500'">
          {{ day.label }}
        </div>
      </div>

      <!-- Employee rows -->
      <div v-for="emp in employees" :key="emp.id" class="grid gap-1 border-t border-gray-100" :style="gridStyle">
        <div class="text-sm text-gray-700 py-2 pr-2 truncate">{{ emp.name }}</div>
        <div v-for="day in weekDays" :key="day.date"
          class="py-2 flex items-center justify-center">
          <span v-if="getLeave(emp.id, day.date)"
            :class="leaveClass(getLeave(emp.id, day.date).status)"
            class="w-full text-center text-xs py-1 rounded"
            :title="getLeave(emp.id, day.date).leave_type">
            {{ getLeave(emp.id, day.date).short }}
          </span>
        </div>
      </div>

      <div v-if="employees.length === 0" class="py-8 text-center text-gray-500 text-sm">
        No team members found
      </div>
    </template>

    <!-- Legend -->
    <div class="flex flex-wrap gap-3 mt-4 pt-3 border-t text-xs text-gray-600">
      <span class="flex items-center"><span class="w-3 h-3 rounded bg-green-200 mr-1"></span> Approved</span>
      <span class="flex items-center"><span class="w-3 h-3 rounded bg-yellow-200 mr-1"></span> Pending</span>
    </div>
  </div>
</template>

<script setup>
import { ref, computed } from 'vue'

const props = defineProps({
  employees: { type: Array, default: () => [] },
  leaveRequests: { type: Array, default: () => [] },
  loading: { type: Boolean, default: false },
})

const weekOffset = ref(0)

const startOfWeek = computed(() => {
  const d = new Date()
  const day = d.getDay()
  const diff = d.getDate() - (day === 0 ? 6 : day - 1) + (weekOffset.value * 7)
  return new Date(d.getFullYear(), d.getMonth(), diff)
})

const weekDays = computed(() => {
  const days = []
  for (let i = 0; i < 7; i++) {
    const d = new Date(startOfWeek.value)
    d.setDate(d.getDate() + i)
    const dateStr = d.toISOString().split('T')[0]
    days.push({
      date: dateStr,
      label: d.toLocaleDateString('en-PH', { weekday: 'short', day: 'numeric' }),
      isToday: dateStr === new Date().toISOString().split('T')[0],
    })
  }
  return days
})

const weekLabel = computed(() => {
  const end = new Date(startOfWeek.value)
  end.setDate(end.getDate() + 6)
  return `${startOfWeek.value.toLocaleDateString('en-PH', { month: 'short', day: 'numeric' })} - ${end.toLocaleDateString('en-PH', { month: 'short', day: 'numeric', year: 'numeric' })}`
})

const gridStyle = computed(() => `grid-template-columns: 140px repeat(7, 1fr)`)

const leaveMap = computed(() => {
  const map = {}
  for (const req of props.leaveRequests) {
    if (req.status !== 'approved' && req.status !== 'pending') continue
    const empId = req.employee_id || req.employee?.id
    if (!empId) continue
    const start = new Date(req.start_date)
    const end = new Date(req.end_date)
    for (let d = new Date(start); d <= end; d.setDate(d.getDate() + 1)) {
      const dateStr = d.toISOString().split('T')[0]
      const key = `${empId}-${dateStr}`
      map[key] = {
        status: req.status,
        leave_type: req.leave_type?.name || 'Leave',
        short: (req.leave_type?.code || req.leave_type?.name?.substring(0, 2) || 'L').toUpperCase(),
      }
    }
  }
  return map
})

const getLeave = (empId, date) => leaveMap.value[`${empId}-${date}`] || null

const leaveClass = (status) => ({
  approved: 'bg-green-200 text-green-800',
  pending: 'bg-yellow-200 text-yellow-800',
}[status] || 'bg-gray-200 text-gray-700')

const prevWeek = () => weekOffset.value--
const nextWeek = () => weekOffset.value++
</script>
