<template>
  <div class="p-6 max-w-5xl mx-auto">
    <div class="flex justify-between items-center mb-6">
      <div>
        <h1 class="text-2xl font-bold text-gray-800">My Attendance</h1>
        <p class="text-gray-500 mt-1">
          View your attendance history
          <span v-if="scheduleName" class="ml-2 text-xs bg-blue-100 text-blue-700 px-2 py-0.5 rounded-full">{{ scheduleName }}</span>
        </p>
      </div>
      <router-link to="/hr/attendance/clock"
        class="bg-blue-600 text-white px-4 py-2 rounded-lg hover:bg-blue-700 text-sm">
        Clock In/Out
      </router-link>
    </div>

    <!-- Month Selector -->
    <div class="bg-white rounded-lg shadow p-4 mb-6">
      <div class="flex items-center space-x-4">
        <label class="text-sm font-medium text-gray-700">Month:</label>
        <input v-model="selectedMonth" type="month" @change="loadData"
          class="px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-blue-500" />
      </div>
    </div>

    <!-- Loading -->
    <div v-if="loading" class="flex justify-center py-12">
      <div class="animate-spin h-8 w-8 border-4 border-blue-500 rounded-full border-t-transparent"></div>
    </div>

    <template v-else>
      <!-- Summary Cards -->
      <div v-if="summary" class="grid grid-cols-2 md:grid-cols-5 gap-4 mb-6">
        <div class="bg-white rounded-lg shadow p-4 text-center">
          <p class="text-2xl font-bold text-blue-600">{{ summary.total_entries }}</p>
          <p class="text-sm text-gray-500">Days Worked</p>
        </div>
        <div class="bg-white rounded-lg shadow p-4 text-center">
          <p class="text-2xl font-bold text-green-600">{{ Number(summary.total_hours || 0).toFixed(1) }}</p>
          <p class="text-sm text-gray-500">Total Hours</p>
        </div>
        <div class="bg-white rounded-lg shadow p-4 text-center">
          <p class="text-2xl font-bold text-orange-600">{{ summary.late_count || 0 }}</p>
          <p class="text-sm text-gray-500">Late Days</p>
        </div>
        <div class="bg-white rounded-lg shadow p-4 text-center">
          <p class="text-2xl font-bold text-red-600">{{ summary.undertime_count || 0 }}</p>
          <p class="text-sm text-gray-500">Undertime Days</p>
        </div>
        <div class="bg-white rounded-lg shadow p-4 text-center">
          <p class="text-2xl font-bold text-purple-600">{{ Number(summary.total_overtime_hours || 0).toFixed(1) }}</p>
          <p class="text-sm text-gray-500">OT Hours</p>
        </div>
      </div>

      <!-- Entries Table -->
      <div class="bg-white rounded-lg shadow overflow-hidden">
        <table class="min-w-full divide-y divide-gray-200">
          <thead class="bg-gray-50">
            <tr>
              <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Date</th>
              <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Schedule</th>
              <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Clock In</th>
              <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Clock Out</th>
              <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Hours</th>
              <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">OT</th>
              <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Status</th>
            </tr>
          </thead>
          <tbody class="bg-white divide-y divide-gray-200">
            <tr v-for="entry in entries" :key="entry.id" class="hover:bg-gray-50">
              <td class="px-6 py-4 text-sm font-medium text-gray-900">
                {{ formatDate(entry.date) }}
                <span v-if="entry.is_rest_day_work" class="ml-1 text-xs bg-orange-100 text-orange-700 px-1.5 py-0.5 rounded">Rest Day</span>
                <span v-if="entry.is_holiday_work" class="ml-1 text-xs bg-purple-100 text-purple-700 px-1.5 py-0.5 rounded">{{ entry.holiday_type === 'regular' ? 'Holiday' : 'Spl Holiday' }}</span>
              </td>
              <td class="px-6 py-4 text-xs text-gray-400">
                {{ entry.scheduled_start ? entry.scheduled_start.substring(0,5) : '—' }} - {{ entry.scheduled_end ? entry.scheduled_end.substring(0,5) : '—' }}
              </td>
              <td class="px-6 py-4 text-sm" :class="entry.is_late ? 'text-red-600 font-medium' : 'text-gray-700'">
                {{ formatTime(entry.clock_in) }}
                <span v-if="entry.is_late" class="text-xs ml-1">({{ entry.late_minutes }}m late)</span>
              </td>
              <td class="px-6 py-4 text-sm" :class="entry.is_undertime ? 'text-orange-600' : 'text-gray-700'">
                {{ formatTime(entry.clock_out) || '—' }}
                <span v-if="entry.is_undertime" class="text-xs ml-1">({{ entry.undertime_minutes }}m UT)</span>
              </td>
              <td class="px-6 py-4 text-sm text-gray-700">{{ entry.total_hours ? Number(entry.total_hours).toFixed(1) + 'h' : '—' }}</td>
              <td class="px-6 py-4 text-sm">
                <template v-if="entry.is_overtime_legacy">
                  <span class="text-gray-400">—</span>
                </template>
                <template v-else-if="entry.overtime_status === 'pending'">
                  <span class="inline-flex items-center gap-1 px-2 py-0.5 text-xs font-medium rounded-full bg-amber-100 text-amber-800">
                    {{ ((entry.detected_overtime_minutes ?? 0) / 60).toFixed(1) }}h pending
                  </span>
                </template>
                <template v-else-if="entry.overtime_status === 'approved'">
                  <span class="inline-flex items-center gap-1 px-2 py-0.5 text-xs font-medium rounded-full bg-green-100 text-green-800">
                    ✓ {{ Number(entry.approved_overtime_hours ?? entry.overtime_hours ?? 0).toFixed(1) }}h
                  </span>
                </template>
                <template v-else-if="entry.overtime_status === 'rejected'">
                  <span class="inline-flex items-center gap-1 px-2 py-0.5 text-xs font-medium rounded-full bg-gray-200 text-gray-600">Rejected</span>
                </template>
                <template v-else>
                  <span class="text-gray-400">—</span>
                </template>
              </td>
              <td class="px-6 py-4">
                <span :class="statusClass(entry.status)" class="px-2 py-1 text-xs font-medium rounded-full">
                  {{ formatStatus(entry.status) }}
                </span>
              </td>
            </tr>
            <tr v-if="entries.length === 0">
              <td colspan="7" class="px-6 py-12 text-center text-gray-500">No attendance records for this month</td>
            </tr>
          </tbody>
        </table>
      </div>
    </template>
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import hrService from '@/services/hr'

const loading = ref(true)
const entries = ref([])
const summary = ref(null)
const selectedMonth = ref('')
const scheduleName = ref('')

const formatDate = (d) => {
  if (!d) return '—'
  // Handle both "2026-03-09" and "2026-03-09T00:00:00.000000Z" formats
  const dateStr = d.includes('T') ? d.split('T')[0] : d
  const date = new Date(dateStr + 'T00:00')
  return isNaN(date) ? d : date.toLocaleDateString('en-PH', { weekday: 'short', month: 'short', day: 'numeric' })
}
const formatTime = (t) => t ? new Date(t).toLocaleTimeString('en-PH', { hour: '2-digit', minute: '2-digit' }) : ''
const formatStatus = (s) => s?.replace(/_/g, ' ').replace(/\b\w/g, l => l.toUpperCase()) || '—'

const statusClass = (s) => ({
  present: 'bg-green-100 text-green-800',
  late: 'bg-yellow-100 text-yellow-800',
  absent: 'bg-red-100 text-red-800',
  adjusted: 'bg-blue-100 text-blue-800',
  clocked_in: 'bg-green-100 text-green-800',
  clocked_out: 'bg-gray-100 text-gray-700',
}[s] || 'bg-gray-100 text-gray-800')

const loadData = async () => {
  loading.value = true
  try {
    // Get employee status first to know our employee ID
    const statusRes = await hrService.getMyAttendanceStatus()
    const employeeId = statusRes.data?.employee_id
    scheduleName.value = statusRes.data?.schedule?.name || ''

    if (!employeeId) {
      entries.value = []
      summary.value = null
      loading.value = false
      return
    }

    const [year, month] = selectedMonth.value.split('-')
    const startDate = `${year}-${month}-01`
    const lastDay = new Date(parseInt(year), parseInt(month), 0).getDate()
    const endDate = `${year}-${month}-${String(lastDay).padStart(2, '0')}`

    const res = await hrService.getAttendanceSummary(employeeId, { start_date: startDate, end_date: endDate })
    summary.value = res.data
    entries.value = res.data?.entries || []
  } catch (err) {
    console.error('Failed to load attendance:', err)
    // Fallback: load from general attendance endpoint
    try {
      const [year, month] = selectedMonth.value.split('-')
      const startDate = `${year}-${month}-01`
      const lastDay = new Date(parseInt(year), parseInt(month), 0).getDate()
      const endDate = `${year}-${month}-${String(lastDay).padStart(2, '0')}`
      const res = await hrService.getAttendance({ start_date: startDate, end_date: endDate, per_page: 50 })
      entries.value = res.data || []
    } catch (e) {
      console.error('Fallback also failed:', e)
    }
  } finally {
    loading.value = false
  }
}

onMounted(() => {
  const now = new Date()
  selectedMonth.value = `${now.getFullYear()}-${String(now.getMonth() + 1).padStart(2, '0')}`
  loadData()
})
</script>
