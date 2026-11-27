<template>
  <div class="bg-white rounded-lg shadow p-4">
    <div class="flex justify-between items-center mb-4">
      <h3 class="text-lg font-semibold text-gray-800">{{ monthLabel }}</h3>
      <div class="flex space-x-2">
        <button @click="prevMonth" class="p-1 rounded hover:bg-gray-100">
          <svg class="h-5 w-5 text-gray-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 19l-7-7 7-7" />
          </svg>
        </button>
        <button @click="nextMonth" class="p-1 rounded hover:bg-gray-100">
          <svg class="h-5 w-5 text-gray-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5l7 7-7 7" />
          </svg>
        </button>
      </div>
    </div>

    <!-- Day headers -->
    <div class="grid grid-cols-7 gap-1 mb-1">
      <div v-for="day in ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun']" :key="day"
        class="text-center text-xs font-medium text-gray-500 py-1">
        {{ day }}
      </div>
    </div>

    <!-- Calendar grid -->
    <div class="grid grid-cols-7 gap-1">
      <div v-for="(cell, i) in calendarCells" :key="i"
        class="aspect-square flex items-center justify-center text-sm rounded-md"
        :class="cellClass(cell)"
        :title="cellTitle(cell)">
        {{ cell.day || '' }}
      </div>
    </div>

    <!-- Legend -->
    <div class="flex flex-wrap gap-3 mt-4 text-xs text-gray-600">
      <span class="flex items-center"><span class="w-3 h-3 rounded bg-green-200 mr-1"></span> Present</span>
      <span class="flex items-center"><span class="w-3 h-3 rounded bg-yellow-200 mr-1"></span> Late</span>
      <span class="flex items-center"><span class="w-3 h-3 rounded bg-red-200 mr-1"></span> Absent</span>
      <span class="flex items-center"><span class="w-3 h-3 rounded bg-blue-200 mr-1"></span> Adjusted</span>
      <span class="flex items-center"><span class="w-3 h-3 rounded bg-gray-100 mr-1"></span> Weekend</span>
    </div>
  </div>
</template>

<script setup>
import { ref, computed } from 'vue'

const props = defineProps({
  entries: { type: Array, default: () => [] },
  year: { type: Number, default: () => new Date().getFullYear() },
  month: { type: Number, default: () => new Date().getMonth() },
})

const emit = defineEmits(['monthChange'])

const currentYear = ref(props.year)
const currentMonth = ref(props.month)

const monthLabel = computed(() => {
  const d = new Date(currentYear.value, currentMonth.value)
  return d.toLocaleDateString('en-PH', { month: 'long', year: 'numeric' })
})

const entryMap = computed(() => {
  const map = {}
  for (const entry of props.entries) {
    const dateStr = entry.date || (entry.clock_in ? entry.clock_in.split('T')[0] : null)
    if (dateStr) map[dateStr] = entry
  }
  return map
})

const calendarCells = computed(() => {
  const first = new Date(currentYear.value, currentMonth.value, 1)
  const lastDay = new Date(currentYear.value, currentMonth.value + 1, 0).getDate()
  // Monday = 0, Sunday = 6
  let startDay = first.getDay() - 1
  if (startDay < 0) startDay = 6

  const cells = []
  for (let i = 0; i < startDay; i++) cells.push({ day: null })
  for (let d = 1; d <= lastDay; d++) {
    const dateStr = `${currentYear.value}-${String(currentMonth.value + 1).padStart(2, '0')}-${String(d).padStart(2, '0')}`
    const dayOfWeek = new Date(currentYear.value, currentMonth.value, d).getDay()
    cells.push({
      day: d,
      date: dateStr,
      entry: entryMap.value[dateStr] || null,
      isWeekend: dayOfWeek === 0 || dayOfWeek === 6,
      isToday: dateStr === new Date().toISOString().split('T')[0],
    })
  }
  return cells
})

const cellClass = (cell) => {
  if (!cell.day) return ''
  if (cell.isToday) {
    if (cell.entry) return statusBg(cell.entry.status) + ' ring-2 ring-blue-500'
    return 'bg-blue-50 ring-2 ring-blue-500'
  }
  if (cell.entry) return statusBg(cell.entry.status)
  if (cell.isWeekend) return 'bg-gray-50 text-gray-400'
  return 'text-gray-700'
}

const statusBg = (status) => ({
  present: 'bg-green-200 text-green-900',
  late: 'bg-yellow-200 text-yellow-900',
  absent: 'bg-red-200 text-red-900',
  adjusted: 'bg-blue-200 text-blue-900',
  clocked_in: 'bg-green-200 text-green-900',
  clocked_out: 'bg-green-100 text-green-800',
}[status] || 'bg-gray-100 text-gray-700')

const cellTitle = (cell) => {
  if (!cell.day || !cell.entry) return ''
  const e = cell.entry
  return `${e.status} - ${e.total_hours ? Number(e.total_hours).toFixed(1) + 'h' : 'In progress'}`
}

const prevMonth = () => {
  if (currentMonth.value === 0) {
    currentMonth.value = 11
    currentYear.value--
  } else {
    currentMonth.value--
  }
  emit('monthChange', { year: currentYear.value, month: currentMonth.value })
}

const nextMonth = () => {
  if (currentMonth.value === 11) {
    currentMonth.value = 0
    currentYear.value++
  } else {
    currentMonth.value++
  }
  emit('monthChange', { year: currentYear.value, month: currentMonth.value })
}
</script>
