<template>
  <div class="p-6">
    <!-- Header -->
    <div class="flex justify-between items-center mb-6">
      <div>
        <h1 class="text-2xl font-bold text-gray-800">Attendance</h1>
        <p class="text-gray-500 mt-1">Track employee time entries</p>
      </div>
    </div>

    <!-- Self-Service Clock In/Out Card -->
    <div class="bg-white rounded-lg shadow p-6 mb-6">
      <div class="flex items-center justify-between">
        <div>
          <h2 class="text-lg font-semibold text-gray-800">My Attendance</h2>
          <p class="text-sm text-gray-500 mt-1">
            <span v-if="myStatus">
              Status: <strong :class="myStatus.is_clocked_in ? 'text-green-600' : 'text-gray-600'">
                {{ myStatus.is_clocked_in ? 'Clocked In' : 'Not Clocked In' }}
              </strong>
              <span v-if="myStatus.clock_in"> | In: {{ formatTime(myStatus.clock_in) }}</span>
              <span v-if="myStatus.clock_out"> | Out: {{ formatTime(myStatus.clock_out) }}</span>
            </span>
            <span v-else class="text-gray-400">Loading status...</span>
          </p>
        </div>
        <div class="flex space-x-3">
          <button
            @click="clockIn"
            :disabled="clockLoading || myStatus?.is_clocked_in"
            class="px-4 py-2 bg-green-600 text-white rounded-lg hover:bg-green-700 disabled:opacity-50 transition-colors"
          >
            {{ clockLoading === 'in' ? 'Clocking In...' : 'Clock In' }}
          </button>
          <button
            @click="clockOut"
            :disabled="clockLoading || !myStatus?.is_clocked_in"
            class="px-4 py-2 bg-red-600 text-white rounded-lg hover:bg-red-700 disabled:opacity-50 transition-colors"
          >
            {{ clockLoading === 'out' ? 'Clocking Out...' : 'Clock Out' }}
          </button>
        </div>
      </div>
      <div v-if="clockError" class="text-red-600 text-sm mt-2">{{ clockError }}</div>
      <div v-if="clockSuccess" class="text-green-600 text-sm mt-2">{{ clockSuccess }}</div>
    </div>

    <!-- Filters (Admin) -->
    <div v-if="canManage" class="bg-white rounded-lg shadow p-4 mb-6">
      <div class="flex flex-wrap gap-4">
        <input
          v-model="filters.search"
          @input="debouncedSearch"
          type="text"
          placeholder="Search by employee..."
          class="flex-1 min-w-[200px] px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent"
        />
        <input
          v-model="filters.date"
          type="date"
          @change="loadData"
          class="px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500"
        />
        <select
          v-model="filters.clinic_id"
          @change="loadData"
          class="px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500"
        >
          <option value="">All Clinics</option>
          <option v-for="c in clinics" :key="c.id" :value="c.id">{{ c.name }}</option>
        </select>
        <select
          v-model="filters.status"
          @change="loadData"
          class="px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500"
        >
          <option value="">All Status</option>
          <option value="present">Present</option>
          <option value="late">Late</option>
          <option value="absent">Absent</option>
          <option value="half_day">Half Day</option>
          <option value="on_leave">On Leave</option>
        </select>
        <select
          v-model="filters.work_schedule_id"
          @change="loadData"
          class="px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500"
        >
          <option value="">All Schedules</option>
          <option v-for="schedule in schedules" :key="schedule.id" :value="schedule.id">
            {{ schedule.name }}
          </option>
        </select>
      </div>
    </div>

    <!-- Loading -->
    <div v-if="loading" class="flex justify-center py-12">
      <div class="animate-spin h-8 w-8 border-4 border-blue-500 rounded-full border-t-transparent"></div>
    </div>

    <!-- Empty State -->
    <div v-else-if="entries.length === 0" class="bg-white rounded-lg shadow p-12 text-center">
      <svg class="mx-auto h-12 w-12 text-gray-400" fill="none" viewBox="0 0 24 24" stroke="currentColor"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8v4l3 3m6-3a9 9 0 11-18 0 9 9 0 0118 0z" /></svg>
      <h3 class="mt-2 text-sm font-medium text-gray-900">No attendance records</h3>
      <p class="mt-1 text-sm text-gray-500">No time entries found for the selected criteria.</p>
    </div>

    <!-- Table -->
    <div v-else class="bg-white rounded-lg shadow overflow-hidden">
      <table class="min-w-full divide-y divide-gray-200">
        <thead class="bg-gray-50">
          <tr>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Employee</th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Schedule</th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Date</th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Clock In</th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Clock Out</th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Total Hours</th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Overtime</th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Status</th>
            <th v-if="canManage" class="px-6 py-3 text-right text-xs font-medium text-gray-500 uppercase tracking-wider">Actions</th>
          </tr>
        </thead>
        <tbody class="bg-white divide-y divide-gray-200">
          <tr v-for="entry in entries" :key="entry.id" class="hover:bg-gray-50">
            <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-900">
              {{ entry.employee?.user?.name || 'N/A' }}
            </td>
            <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-500">
              <span v-if="entry.employee?.work_schedule?.name">{{ entry.employee.work_schedule.name }}</span>
              <span v-else class="inline-flex items-center gap-1 text-amber-600" title="No schedule assigned">
                <svg class="w-4 h-4" fill="none" viewBox="0 0 24 24" stroke="currentColor"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 9v2m0 4h.01M21 12a9 9 0 11-18 0 9 9 0 0118 0z" /></svg>
                None
              </span>
            </td>
            <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-500">
              {{ formatDate(entry.date) }}
              <span v-if="entry.is_holiday_work" class="ml-1 px-1.5 py-0.5 text-xs font-medium rounded-full bg-orange-100 text-orange-800">Holiday</span>
              <span v-if="entry.is_rest_day_work" class="ml-1 px-1.5 py-0.5 text-xs font-medium rounded-full bg-purple-100 text-purple-800">Rest Day</span>
            </td>
            <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-500">{{ formatTime(entry.clock_in) || '—' }}</td>
            <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-500">{{ formatTime(entry.clock_out) || '—' }}</td>
            <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-500">{{ entry.total_hours ? `${Number(entry.total_hours).toFixed(2)}h` : '—' }}</td>
            <td class="px-6 py-4 whitespace-nowrap text-sm">
              <template v-if="entry.is_overtime_legacy">
                <span class="text-gray-400">—</span>
              </template>
              <template v-else-if="entry.overtime_status === 'pending'">
                <span class="inline-flex items-center gap-1 px-2 py-1 text-xs font-medium rounded-full bg-amber-100 text-amber-800">
                  <svg class="w-3 h-3" fill="none" viewBox="0 0 24 24" stroke="currentColor"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8v4l3 3m6-3a9 9 0 11-18 0 9 9 0 0118 0z" /></svg>
                  {{ formatDetectedHours(entry) }} pending
                </span>
              </template>
              <template v-else-if="entry.overtime_status === 'approved'">
                <span class="inline-flex items-center gap-1 px-2 py-1 text-xs font-medium rounded-full bg-green-100 text-green-800">
                  ✓ {{ Number(entry.approved_overtime_hours).toFixed(2) }}h approved
                </span>
                <div v-if="entry.detected_overtime_minutes && Number(entry.approved_overtime_hours) !== Number((entry.detected_overtime_minutes / 60).toFixed(2))" class="text-[10px] text-gray-500 mt-1">
                  detected {{ formatDetectedHours(entry) }}
                </div>
              </template>
              <template v-else-if="entry.overtime_status === 'rejected'">
                <span class="inline-flex items-center gap-1 px-2 py-1 text-xs font-medium rounded-full bg-gray-200 text-gray-700">✗ Rejected</span>
              </template>
              <template v-else>
                <span class="text-gray-400">—</span>
              </template>
            </td>
            <td class="px-6 py-4 whitespace-nowrap">
              <span :class="attendanceStatusClass(entry.status)" class="px-2 py-1 text-xs font-medium rounded-full">
                {{ formatStatus(entry.status) }}
              </span>
            </td>
            <td v-if="canManage" class="px-6 py-4 whitespace-nowrap text-right text-sm space-x-3">
              <button
                v-if="canApproveOt && !entry.is_overtime_legacy && entry.overtime_status === 'pending'"
                @click="openOvertimeModal(entry)"
                class="text-amber-600 hover:text-amber-800 font-medium"
              >Review OT</button>
              <button @click="openAdjustModal(entry)" class="text-blue-600 hover:text-blue-800">Adjust</button>
            </td>
          </tr>
        </tbody>
      </table>

      <!-- Pagination -->
      <div v-if="meta.last_page > 1" class="bg-white px-4 py-3 flex items-center justify-between border-t border-gray-200">
        <div class="text-sm text-gray-500">
          Showing {{ (meta.current_page - 1) * meta.per_page + 1 }} to {{ Math.min(meta.current_page * meta.per_page, meta.total) }} of {{ meta.total }}
        </div>
        <div class="flex space-x-2">
          <button @click="changePage(meta.current_page - 1)" :disabled="meta.current_page <= 1" class="px-3 py-1 border rounded text-sm disabled:opacity-50 hover:bg-gray-50">Previous</button>
          <button @click="changePage(meta.current_page + 1)" :disabled="meta.current_page >= meta.last_page" class="px-3 py-1 border rounded text-sm disabled:opacity-50 hover:bg-gray-50">Next</button>
        </div>
      </div>
    </div>

    <!-- Review Overtime Modal -->
    <div v-if="showOvertimeModal" class="fixed inset-0 z-50 flex items-center justify-center bg-black/50" @click.self="closeOvertimeModal">
      <div class="bg-white rounded-lg shadow-xl w-full max-w-lg mx-4">
        <div class="px-6 py-4 border-b border-gray-200">
          <h3 class="text-lg font-semibold text-gray-800">Review Overtime</h3>
          <p class="text-sm text-gray-500 mt-1" v-if="overtimeEntry">
            {{ overtimeEntry.employee?.user?.name }} — {{ formatDate(overtimeEntry.date) }}
          </p>
        </div>
        <form @submit.prevent="submitOvertimeApproval" class="p-6 space-y-4">
          <div class="grid grid-cols-2 gap-4">
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-1">Detected Hours</label>
              <input :value="overtimeDetectedHours" type="text" disabled class="w-full px-3 py-2 bg-gray-50 border border-gray-300 rounded-lg text-gray-700" />
            </div>
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-1">Approved Hours *</label>
              <input
                v-model.number="overtimeForm.approved_hours"
                type="number"
                step="0.01"
                min="0"
                :max="overtimeDetectedHours"
                required
                class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent"
              />
              <p class="text-xs text-gray-500 mt-1">Max allowed: {{ overtimeDetectedHours }}h</p>
            </div>
          </div>
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Overtime Type</label>
            <select v-model="overtimeForm.overtime_type" class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500">
              <option value="regular">Regular</option>
              <option value="rest_day">Rest Day</option>
              <option value="regular_holiday">Regular Holiday</option>
              <option value="special_holiday">Special Holiday</option>
            </select>
          </div>
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">
              Notes {{ overtimeNotesRequired ? '*' : '' }}
            </label>
            <textarea
              v-model="overtimeForm.notes"
              :required="overtimeNotesRequired"
              rows="2"
              :placeholder="overtimeNotesRequired ? 'Required when approved hours differ from detected' : 'Optional'"
              class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent"
            ></textarea>
          </div>
          <div v-if="overtimeError" class="text-red-600 text-sm">{{ overtimeError }}</div>
          <div class="flex justify-between pt-4 border-t">
            <button
              type="button"
              @click="submitOvertimeRejection"
              :disabled="overtimeSubmitting"
              class="px-4 py-2 text-red-600 border border-red-300 rounded-lg hover:bg-red-50 disabled:opacity-50"
            >
              {{ overtimeSubmitting === 'reject' ? 'Rejecting...' : 'Reject' }}
            </button>
            <div class="flex space-x-3">
              <button type="button" @click="closeOvertimeModal" class="px-4 py-2 text-gray-700 border border-gray-300 rounded-lg hover:bg-gray-50">Cancel</button>
              <button type="submit" :disabled="overtimeSubmitting" class="px-4 py-2 bg-green-600 text-white rounded-lg hover:bg-green-700 disabled:opacity-50">
                {{ overtimeSubmitting === 'approve' ? 'Approving...' : 'Approve' }}
              </button>
            </div>
          </div>
        </form>
      </div>
    </div>

    <!-- Adjust Modal -->
    <div v-if="showAdjustModal" class="fixed inset-0 z-50 flex items-center justify-center bg-black/50" @click.self="showAdjustModal = false">
      <div class="bg-white rounded-lg shadow-xl w-full max-w-lg mx-4">
        <div class="px-6 py-4 border-b border-gray-200">
          <h3 class="text-lg font-semibold text-gray-800">Adjust Time Entry</h3>
        </div>
        <form @submit.prevent="submitAdjustment" class="p-6 space-y-4">
          <div class="grid grid-cols-2 gap-4">
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-1">Adjusted Clock In</label>
              <input v-model="adjustForm.adjusted_clock_in" type="datetime-local" class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent" />
            </div>
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-1">Adjusted Clock Out</label>
              <input v-model="adjustForm.adjusted_clock_out" type="datetime-local" class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent" />
            </div>
          </div>
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Status</label>
            <select v-model="adjustForm.status" class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500">
              <option value="present">Present</option>
              <option value="late">Late</option>
              <option value="absent">Absent</option>
              <option value="half_day">Half Day</option>
              <option value="on_leave">On Leave</option>
            </select>
          </div>
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Adjustment Reason *</label>
            <textarea v-model="adjustForm.adjustment_reason" required rows="2" class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent"></textarea>
          </div>
          <div v-if="adjustError" class="text-red-600 text-sm">{{ adjustError }}</div>
          <div class="flex justify-end space-x-3 pt-4 border-t">
            <button type="button" @click="showAdjustModal = false" class="px-4 py-2 text-gray-700 border border-gray-300 rounded-lg hover:bg-gray-50">Cancel</button>
            <button type="submit" :disabled="adjusting" class="px-4 py-2 bg-blue-600 text-white rounded-lg hover:bg-blue-700 disabled:opacity-50">
              {{ adjusting ? 'Saving...' : 'Save Adjustment' }}
            </button>
          </div>
        </form>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, reactive, computed, onMounted } from 'vue'
import { useAuthStore } from '@/stores/auth'
import hrService from '@/services/hr'
import clinicService from '@/services/clinics'
import { formatDate, formatTime } from '@/utils/formatters'

const auth = useAuthStore()

const loading = ref(true)
const entries = ref([])
const meta = ref({})
const schedules = ref([])
const filters = reactive({ search: '', date: '', status: '', clinic_id: '', work_schedule_id: '', page: 1 })
const clinics = ref([])

const myStatus = ref(null)
const clockLoading = ref(false)
const clockError = ref('')
const clockSuccess = ref('')

const showAdjustModal = ref(false)
const adjustingEntry = ref(null)
const adjusting = ref(false)
const adjustError = ref('')
const adjustForm = reactive({ adjusted_clock_in: '', adjusted_clock_out: '', status: '', adjustment_reason: '' })

const showOvertimeModal = ref(false)
const overtimeEntry = ref(null)
const overtimeSubmitting = ref(false)
const overtimeError = ref('')
const overtimeForm = reactive({ approved_hours: 0, overtime_type: 'regular', notes: '' })

const overtimeDetectedHours = computed(() => {
  if (!overtimeEntry.value?.detected_overtime_minutes) return 0
  return Number((overtimeEntry.value.detected_overtime_minutes / 60).toFixed(2))
})

const overtimeNotesRequired = computed(() => {
  return Number(overtimeForm.approved_hours) !== overtimeDetectedHours.value
})

const formatDetectedHours = (entry) => {
  const h = (entry?.detected_overtime_minutes ?? 0) / 60
  return `${h.toFixed(2)}h`
}

let searchTimeout = null

const canManage = computed(() => auth.bypassesRbac || auth.hasPermission('manage_hr_attendance'))
const canApproveOt = computed(() => auth.bypassesRbac || auth.hasPermission('approve_hr_overtime'))

const debouncedSearch = () => {
  clearTimeout(searchTimeout)
  searchTimeout = setTimeout(() => {
    filters.page = 1
    loadData()
  }, 300)
}

const loadMyStatus = async () => {
  try {
    const response = await hrService.getMyAttendanceStatus()
    myStatus.value = response.data || response
  } catch (err) {
    console.error('Failed to load my status:', err)
  }
}

const loadSchedules = async () => {
  try {
    const response = await hrService.getWorkSchedules({ per_page: 100 })
    schedules.value = response.data || []
  } catch (err) {
    console.error('Failed to load schedules:', err)
  }
}

const loadData = async () => {
  loading.value = true
  try {
    const params = { page: filters.page, per_page: 15 }
    if (filters.search) params.search = filters.search
    if (filters.date) params.date = filters.date
    if (filters.clinic_id) params.clinic_id = filters.clinic_id
    if (filters.status) params.status = filters.status
    if (filters.work_schedule_id) params.work_schedule_id = filters.work_schedule_id
    const response = await hrService.getAttendance(params)
    entries.value = response.data || []
    meta.value = response.meta || {}
  } catch (err) {
    console.error('Failed to load attendance:', err)
  } finally {
    loading.value = false
  }
}

const changePage = (page) => {
  filters.page = page
  loadData()
}

const clockIn = async () => {
  clockLoading.value = 'in'
  clockError.value = ''
  clockSuccess.value = ''
  try {
    await hrService.clockIn()
    clockSuccess.value = 'Clocked in successfully!'
    loadMyStatus()
    loadData()
  } catch (err) {
    clockError.value = err.response?.data?.message || 'Failed to clock in'
  } finally {
    clockLoading.value = false
  }
}

const clockOut = async () => {
  clockLoading.value = 'out'
  clockError.value = ''
  clockSuccess.value = ''
  try {
    await hrService.clockOut()
    clockSuccess.value = 'Clocked out successfully!'
    loadMyStatus()
    loadData()
  } catch (err) {
    clockError.value = err.response?.data?.message || 'Failed to clock out'
  } finally {
    clockLoading.value = false
  }
}

const openAdjustModal = (entry) => {
  adjustingEntry.value = entry
  Object.assign(adjustForm, {
    adjusted_clock_in: entry.adjusted_clock_in || entry.clock_in || '',
    adjusted_clock_out: entry.adjusted_clock_out || entry.clock_out || '',
    status: entry.status || 'present',
    adjustment_reason: '',
  })
  adjustError.value = ''
  showAdjustModal.value = true
}

const openOvertimeModal = (entry) => {
  overtimeEntry.value = entry
  const detected = Number(((entry.detected_overtime_minutes ?? 0) / 60).toFixed(2))
  overtimeForm.approved_hours = detected
  overtimeForm.overtime_type = entry.overtime_type || 'regular'
  overtimeForm.notes = ''
  overtimeError.value = ''
  showOvertimeModal.value = true
}

const closeOvertimeModal = () => {
  showOvertimeModal.value = false
  overtimeEntry.value = null
}

const submitOvertimeApproval = async () => {
  if (!overtimeEntry.value) return
  if (overtimeNotesRequired.value && !overtimeForm.notes?.trim()) {
    overtimeError.value = 'A note is required when approved hours differ from detected.'
    return
  }
  overtimeSubmitting.value = 'approve'
  overtimeError.value = ''
  try {
    await hrService.approveOvertime(overtimeEntry.value.id, {
      approved_hours: Number(overtimeForm.approved_hours),
      overtime_type: overtimeForm.overtime_type,
      notes: overtimeForm.notes || null,
    })
    closeOvertimeModal()
    loadData()
  } catch (err) {
    overtimeError.value = err.response?.data?.message || 'Failed to approve overtime'
  } finally {
    overtimeSubmitting.value = false
  }
}

const submitOvertimeRejection = async () => {
  if (!overtimeEntry.value) return
  if (!confirm('Reject detected overtime for this entry? It will not count toward payroll.')) return
  overtimeSubmitting.value = 'reject'
  overtimeError.value = ''
  try {
    await hrService.rejectOvertime(overtimeEntry.value.id, { notes: overtimeForm.notes || null })
    closeOvertimeModal()
    loadData()
  } catch (err) {
    overtimeError.value = err.response?.data?.message || 'Failed to reject overtime'
  } finally {
    overtimeSubmitting.value = false
  }
}

const submitAdjustment = async () => {
  adjusting.value = true
  adjustError.value = ''
  try {
    await hrService.adjustAttendance(adjustingEntry.value.id, adjustForm)
    showAdjustModal.value = false
    loadData()
  } catch (err) {
    adjustError.value = err.response?.data?.message || 'Failed to adjust entry'
  } finally {
    adjusting.value = false
  }
}



const formatStatus = (status) => {
  return status ? status.replace(/_/g, ' ').replace(/\b\w/g, l => l.toUpperCase()) : '—'
}

const attendanceStatusClass = (status) => {
  const classes = {
    present: 'bg-green-100 text-green-800',
    late: 'bg-yellow-100 text-yellow-800',
    absent: 'bg-red-100 text-red-800',
    half_day: 'bg-orange-100 text-orange-800',
    on_leave: 'bg-blue-100 text-blue-800',
  }
  return classes[status] || 'bg-gray-100 text-gray-800'
}

onMounted(async () => {
  loadMyStatus()
  loadSchedules()
  loadData()
  try {
    const res = await clinicService.getClinics({ per_page: 100 })
    clinics.value = res.data?.data || res.data || []
  } catch { /* optional */ }
})
</script>
