<template>
  <div class="max-w-6xl mx-auto">
    <!-- Header -->
    <div class="flex justify-between items-center mb-6">
      <div>
        <h1 class="text-2xl font-bold text-gray-800">Employee Detail</h1>
        <p class="text-gray-500 mt-1">View employee information and HR records</p>
      </div>
      <div class="flex space-x-3">
        <router-link v-if="canManage" :to="`/hr/employees/${route.params.id}/edit`"
          class="bg-blue-600 text-white px-4 py-2 rounded-lg hover:bg-blue-700 text-sm">
          Edit Employee
        </router-link>
        <router-link to="/hr/employees"
          class="px-4 py-2 text-gray-700 border border-gray-300 rounded-lg hover:bg-gray-50 text-sm">
          Back to List
        </router-link>
      </div>
    </div>

    <!-- Loading -->
    <div v-if="loading" class="flex justify-center py-12">
      <div class="animate-spin h-8 w-8 border-4 border-blue-500 rounded-full border-t-transparent"></div>
    </div>

    <template v-else-if="employee">
      <!-- Profile Card -->
      <div class="bg-white rounded-lg shadow p-6 mb-6">
        <div class="flex items-start space-x-6">
          <div class="h-20 w-20 rounded-full bg-blue-100 flex items-center justify-center text-blue-600 text-2xl font-bold flex-shrink-0">
            {{ getInitials(employee.user?.name) }}
          </div>
          <div class="flex-1 grid grid-cols-1 md:grid-cols-3 gap-4">
            <div>
              <p class="text-sm text-gray-500">Name</p>
              <p class="text-lg font-semibold text-gray-800">{{ employee.user?.name || '—' }}</p>
            </div>
            <div>
              <p class="text-sm text-gray-500">Email</p>
              <p class="text-gray-700">{{ employee.user?.email || '—' }}</p>
            </div>
            <div>
              <p class="text-sm text-gray-500">Clinic/Branch</p>
              <p class="text-gray-700">{{ employee.clinic?.name || 'Unassigned' }}</p>
            </div>
            <div>
              <p class="text-sm text-gray-500">Position</p>
              <p class="text-gray-700">{{ employee.position?.title || '—' }}</p>
            </div>
            <div>
              <p class="text-sm text-gray-500">Work Schedule</p>
              <div v-if="canManage" class="flex items-center gap-2">
                <select
                  v-model="selectedScheduleId"
                  @change="assignSchedule"
                  class="text-sm px-2 py-1 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent"
                >
                  <option value="">No schedule</option>
                  <option v-for="ws in workSchedules" :key="ws.id" :value="ws.id">{{ ws.name }}</option>
                </select>
                <span v-if="assigningSchedule" class="text-xs text-blue-500">Saving...</span>
              </div>
              <p v-else class="text-gray-700">{{ employee.work_schedule?.name || '—' }}</p>
            </div>
            <div>
              <p class="text-sm text-gray-500">Employment Type</p>
              <span :class="typeClass(employee.employment_type)" class="px-2 py-1 text-xs font-medium rounded-full">
                {{ formatStatus(employee.employment_type) }}
              </span>
            </div>
            <div>
              <p class="text-sm text-gray-500">Status</p>
              <span :class="statusClass(employee.employment_status)" class="px-2 py-1 text-xs font-medium rounded-full">
                {{ formatStatus(employee.employment_status) }}
              </span>
            </div>
            <div>
              <p class="text-sm text-gray-500">Date Hired</p>
              <p class="text-gray-700">{{ formatDate(employee.date_hired) }}</p>
            </div>
          </div>
        </div>
      </div>

      <!-- Tabs -->
      <div class="border-b border-gray-200 mb-6">
        <nav class="flex space-x-8">
          <button v-for="tab in tabs" :key="tab.key"
            @click="activeTab = tab.key"
            :class="[
              activeTab === tab.key
                ? 'border-blue-500 text-blue-600'
                : 'border-transparent text-gray-500 hover:text-gray-700 hover:border-gray-300',
              'whitespace-nowrap py-3 px-1 border-b-2 font-medium text-sm'
            ]">
            {{ tab.label }}
          </button>
        </nav>
      </div>

      <!-- Tab: Employment Info -->
      <div v-if="activeTab === 'info'" class="bg-white rounded-lg shadow p-6">
        <h3 class="text-lg font-semibold text-gray-800 mb-4">Employment & Salary Details</h3>
        <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
          <div>
            <p class="text-sm text-gray-500">Basic Salary</p>
            <p class="text-gray-800 font-medium">{{ formatCurrency(employee.basic_salary) }}</p>
          </div>
          <div>
            <p class="text-sm text-gray-500">Pay Frequency</p>
            <p class="text-gray-800">{{ formatStatus(employee.pay_frequency) }}</p>
          </div>
          <div>
            <p class="text-sm text-gray-500">Bank Name</p>
            <p class="text-gray-800">{{ employee.bank_name || '—' }}</p>
          </div>
          <div>
            <p class="text-sm text-gray-500">Bank Account</p>
            <p class="text-gray-800">{{ employee.bank_account_number || '—' }}</p>
          </div>
          <div>
            <p class="text-sm text-gray-500">Tax ID (TIN)</p>
            <p class="text-gray-800">{{ employee.tax_id || '—' }}</p>
          </div>
          <div>
            <p class="text-sm text-gray-500">SSS Number</p>
            <p class="text-gray-800">{{ employee.sss_number || '—' }}</p>
          </div>
          <div>
            <p class="text-sm text-gray-500">PhilHealth Number</p>
            <p class="text-gray-800">{{ employee.philhealth_number || '—' }}</p>
          </div>
          <div>
            <p class="text-sm text-gray-500">Pag-IBIG Number</p>
            <p class="text-gray-800">{{ employee.pagibig_number || '—' }}</p>
          </div>
          <div>
            <p class="text-sm text-gray-500">Date Regularized</p>
            <p class="text-gray-800">{{ employee.date_regularized || '—' }}</p>
          </div>
          <div>
            <p class="text-sm text-gray-500">Date Separated</p>
            <p class="text-gray-800">{{ employee.date_separated || '—' }}</p>
          </div>
        </div>
        <div v-if="employee.emergency_contact_name" class="mt-6 pt-6 border-t">
          <h4 class="text-md font-semibold text-gray-800 mb-3">Emergency Contact</h4>
          <div class="grid grid-cols-1 md:grid-cols-3 gap-4">
            <div>
              <p class="text-sm text-gray-500">Name</p>
              <p class="text-gray-800">{{ employee.emergency_contact_name }}</p>
            </div>
            <div>
              <p class="text-sm text-gray-500">Phone</p>
              <p class="text-gray-800">{{ employee.emergency_contact_phone || '—' }}</p>
            </div>
            <div>
              <p class="text-sm text-gray-500">Relationship</p>
              <p class="text-gray-800">{{ employee.emergency_contact_relationship || '—' }}</p>
            </div>
          </div>
        </div>
      </div>

      <!-- Tab: Attendance -->
      <div v-if="activeTab === 'attendance'" class="space-y-4">
        <div v-if="attendanceLoading" class="flex justify-center py-8">
          <div class="animate-spin h-6 w-6 border-4 border-blue-500 rounded-full border-t-transparent"></div>
        </div>
        <template v-else>
          <!-- Summary Cards -->
          <div v-if="attendanceSummary" class="grid grid-cols-2 md:grid-cols-4 gap-4 mb-4">
            <div class="bg-white rounded-lg shadow p-4 text-center">
              <p class="text-2xl font-bold text-blue-600">{{ attendanceSummary.total_entries }}</p>
              <p class="text-sm text-gray-500">Total Entries</p>
            </div>
            <div class="bg-white rounded-lg shadow p-4 text-center">
              <p class="text-2xl font-bold text-green-600">{{ Number(attendanceSummary.total_hours || 0).toFixed(1) }}</p>
              <p class="text-sm text-gray-500">Total Hours</p>
            </div>
            <div class="bg-white rounded-lg shadow p-4 text-center">
              <p class="text-2xl font-bold text-orange-600">{{ attendanceSummary.late_count || 0 }}</p>
              <p class="text-sm text-gray-500">Late Days</p>
            </div>
            <div class="bg-white rounded-lg shadow p-4 text-center">
              <p class="text-2xl font-bold text-purple-600">{{ Number(attendanceSummary.total_overtime_hours || 0).toFixed(1) }}</p>
              <p class="text-sm text-gray-500">OT Hours</p>
            </div>
          </div>
          <!-- Entries Table -->
          <div class="bg-white rounded-lg shadow overflow-hidden">
            <table class="min-w-full divide-y divide-gray-200">
              <thead class="bg-gray-50">
                <tr>
                  <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Date</th>
                  <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Clock In</th>
                  <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Clock Out</th>
                  <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Hours</th>
                  <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Status</th>
                </tr>
              </thead>
              <tbody class="bg-white divide-y divide-gray-200">
                <tr v-for="entry in attendanceEntries" :key="entry.id" class="hover:bg-gray-50">
                  <td class="px-6 py-4 text-sm text-gray-900">{{ formatDate(entry.date) }}</td>
                  <td class="px-6 py-4 text-sm text-gray-700">{{ formatTime(entry.clock_in) }}</td>
                  <td class="px-6 py-4 text-sm text-gray-700">{{ formatTime(entry.clock_out) || '—' }}</td>
                  <td class="px-6 py-4 text-sm text-gray-700">{{ entry.total_hours ? Number(entry.total_hours).toFixed(1) : '—' }}</td>
                  <td class="px-6 py-4">
                    <span :class="attendanceStatusClass(entry.status)" class="px-2 py-1 text-xs font-medium rounded-full">
                      {{ formatStatus(entry.status) }}
                    </span>
                  </td>
                </tr>
                <tr v-if="attendanceEntries.length === 0">
                  <td colspan="5" class="px-6 py-8 text-center text-gray-500">No attendance records found</td>
                </tr>
              </tbody>
            </table>
          </div>
        </template>
      </div>

      <!-- Tab: Leave -->
      <div v-if="activeTab === 'leave'" class="space-y-4">
        <div v-if="leaveLoading" class="flex justify-center py-8">
          <div class="animate-spin h-6 w-6 border-4 border-blue-500 rounded-full border-t-transparent"></div>
        </div>
        <template v-else>
          <!-- Leave Balances -->
          <div v-if="leaveBalances.length > 0" class="grid grid-cols-1 md:grid-cols-3 gap-4 mb-4">
            <div v-for="bal in leaveBalances" :key="bal.id" class="bg-white rounded-lg shadow p-4">
              <p class="text-sm font-medium text-gray-700">{{ bal.leave_type?.name || 'Leave' }}</p>
              <div class="mt-2 flex items-end space-x-2">
                <span class="text-2xl font-bold text-blue-600">{{ bal.total_days - bal.used_days - bal.pending_days }}</span>
                <span class="text-sm text-gray-500">/ {{ bal.total_days }} remaining</span>
              </div>
              <div class="mt-2 w-full bg-gray-200 rounded-full h-2">
                <div class="bg-blue-600 rounded-full h-2" :style="{ width: `${bal.total_days > 0 ? Math.min(100, ((bal.used_days + bal.pending_days) / bal.total_days) * 100) : 0}%` }"></div>
              </div>
              <p class="text-xs text-gray-500 mt-1">{{ bal.used_days }} used, {{ bal.pending_days }} pending</p>
            </div>
          </div>
          <!-- Leave Requests Table -->
          <div class="bg-white rounded-lg shadow overflow-hidden">
            <table class="min-w-full divide-y divide-gray-200">
              <thead class="bg-gray-50">
                <tr>
                  <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Type</th>
                  <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Period</th>
                  <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Days</th>
                  <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Status</th>
                </tr>
              </thead>
              <tbody class="bg-white divide-y divide-gray-200">
                <tr v-for="leave in leaveRequests" :key="leave.id" class="hover:bg-gray-50">
                  <td class="px-6 py-4 text-sm text-gray-900">{{ leave.leave_type?.name || '—' }}</td>
                  <td class="px-6 py-4 text-sm text-gray-700">{{ leave.start_date }} to {{ leave.end_date }}</td>
                  <td class="px-6 py-4 text-sm text-gray-700">{{ leave.total_days }}</td>
                  <td class="px-6 py-4">
                    <span :class="leaveStatusClass(leave.status)" class="px-2 py-1 text-xs font-medium rounded-full">
                      {{ formatStatus(leave.status) }}
                    </span>
                  </td>
                </tr>
                <tr v-if="leaveRequests.length === 0">
                  <td colspan="4" class="px-6 py-8 text-center text-gray-500">No leave requests found</td>
                </tr>
              </tbody>
            </table>
          </div>
        </template>
      </div>

      <!-- Tab: Payroll -->
      <div v-if="activeTab === 'payroll'" class="space-y-4">
        <div v-if="payrollLoading" class="flex justify-center py-8">
          <div class="animate-spin h-6 w-6 border-4 border-blue-500 rounded-full border-t-transparent"></div>
        </div>
        <template v-else>
          <div class="bg-white rounded-lg shadow overflow-hidden">
            <table class="min-w-full divide-y divide-gray-200">
              <thead class="bg-gray-50">
                <tr>
                  <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Period</th>
                  <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Gross Pay</th>
                  <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Deductions</th>
                  <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Net Pay</th>
                  <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Status</th>
                </tr>
              </thead>
              <tbody class="bg-white divide-y divide-gray-200">
                <tr v-for="slip in payslips" :key="slip.id" class="hover:bg-gray-50">
                  <td class="px-6 py-4 text-sm text-gray-900">{{ slip.payroll_run?.period_start }} - {{ slip.payroll_run?.period_end }}</td>
                  <td class="px-6 py-4 text-sm text-gray-700">{{ formatCurrency(slip.gross_pay || slip.payroll_item?.gross_pay) }}</td>
                  <td class="px-6 py-4 text-sm text-red-600">{{ formatCurrency(slip.total_deductions || slip.payroll_item?.total_deductions) }}</td>
                  <td class="px-6 py-4 text-sm font-medium text-green-700">{{ formatCurrency(slip.net_pay || slip.payroll_item?.net_pay) }}</td>
                  <td class="px-6 py-4">
                    <span class="px-2 py-1 text-xs font-medium rounded-full bg-green-100 text-green-800">Released</span>
                  </td>
                </tr>
                <tr v-if="payslips.length === 0">
                  <td colspan="5" class="px-6 py-8 text-center text-gray-500">No payslips found</td>
                </tr>
              </tbody>
            </table>
          </div>
        </template>
      </div>
    </template>

    <!-- Not Found -->
    <div v-else class="bg-white rounded-lg shadow p-12 text-center">
      <p class="text-gray-500">Employee not found.</p>
    </div>
  </div>
</template>

<script setup>
import { ref, computed, onMounted, watch } from 'vue'
import { useRoute } from 'vue-router'
import { useAuthStore } from '@/stores/auth'
import hrService from '@/services/hr'
import { useToast } from '@/composables/useToast'

const route = useRoute()
const auth = useAuthStore()
const toast = useToast()

const loading = ref(true)
const employee = ref(null)
const activeTab = ref('info')
const workSchedules = ref([])
const selectedScheduleId = ref('')
const assigningSchedule = ref(false)

const attendanceLoading = ref(false)
const attendanceEntries = ref([])
const attendanceSummary = ref(null)

const leaveLoading = ref(false)
const leaveBalances = ref([])
const leaveRequests = ref([])

const payrollLoading = ref(false)
const payslips = ref([])

const canManage = computed(() => auth.bypassesRbac || auth.hasPermission('manage_hr_employees'))

const tabs = [
  { key: 'info', label: 'Employment Info' },
  { key: 'attendance', label: 'Attendance' },
  { key: 'leave', label: 'Leave' },
  { key: 'payroll', label: 'Payroll' },
]

const getInitials = (name) => {
  if (!name) return '?'
  return name.split(' ').map(n => n[0]).join('').substring(0, 2).toUpperCase()
}

const formatStatus = (s) => s?.replace(/_/g, ' ').replace(/\b\w/g, l => l.toUpperCase()) || '—'

const formatCurrency = (v) => {
  if (!v && v !== 0) return '—'
  return new Intl.NumberFormat('en-PH', { style: 'currency', currency: 'PHP' }).format(v)
}

const formatDate = (d) => d ? new Date(d).toLocaleDateString('en-PH', { month: 'short', day: 'numeric', year: 'numeric' }) : '—'
const formatTime = (t) => t ? new Date(t).toLocaleTimeString('en-PH', { hour: '2-digit', minute: '2-digit' }) : ''

const statusClass = (s) => ({
  active: 'bg-green-100 text-green-800',
  on_leave: 'bg-yellow-100 text-yellow-800',
  suspended: 'bg-red-100 text-red-800',
  terminated: 'bg-gray-100 text-gray-800',
  resigned: 'bg-gray-100 text-gray-800',
}[s] || 'bg-gray-100 text-gray-800')

const typeClass = (t) => ({
  full_time: 'bg-blue-100 text-blue-800',
  part_time: 'bg-purple-100 text-purple-800',
  contract: 'bg-orange-100 text-orange-800',
  probationary: 'bg-yellow-100 text-yellow-800',
}[t] || 'bg-gray-100 text-gray-800')

const attendanceStatusClass = (s) => ({
  present: 'bg-green-100 text-green-800',
  late: 'bg-yellow-100 text-yellow-800',
  absent: 'bg-red-100 text-red-800',
  adjusted: 'bg-blue-100 text-blue-800',
  clocked_in: 'bg-green-100 text-green-800',
}[s] || 'bg-gray-100 text-gray-800')

const leaveStatusClass = (s) => ({
  pending: 'bg-yellow-100 text-yellow-800',
  approved: 'bg-green-100 text-green-800',
  rejected: 'bg-red-100 text-red-800',
  cancelled: 'bg-gray-100 text-gray-800',
}[s] || 'bg-gray-100 text-gray-800')

const loadEmployee = async () => {
  loading.value = true
  try {
    const res = await hrService.getEmployee(route.params.id)
    employee.value = res.data
  } catch (err) {
    console.error('Failed to load employee:', err)
  } finally {
    loading.value = false
  }
}

const loadAttendance = async () => {
  if (!employee.value) return
  attendanceLoading.value = true
  try {
    const now = new Date()
    const startDate = new Date(now.getFullYear(), now.getMonth(), 1).toISOString().split('T')[0]
    const endDate = now.toISOString().split('T')[0]
    const res = await hrService.getAttendanceSummary(employee.value.id, { start_date: startDate, end_date: endDate })
    attendanceSummary.value = res.data
    attendanceEntries.value = res.data?.entries || []
  } catch (err) {
    console.error('Failed to load attendance:', err)
  } finally {
    attendanceLoading.value = false
  }
}

const loadLeave = async () => {
  if (!employee.value) return
  leaveLoading.value = true
  try {
    const [balRes, reqRes] = await Promise.all([
      hrService.getLeaveBalances(employee.value.id),
      hrService.getLeaveRequests({ employee_id: employee.value.id, per_page: 50 }),
    ])
    leaveBalances.value = balRes.data || []
    leaveRequests.value = reqRes.data || []
  } catch (err) {
    console.error('Failed to load leave data:', err)
  } finally {
    leaveLoading.value = false
  }
}

const loadPayroll = async () => {
  if (!employee.value) return
  payrollLoading.value = true
  try {
    const res = await hrService.getPayslips({ employee_id: employee.value.id })
    payslips.value = res.data || []
  } catch (err) {
    console.error('Failed to load payslips:', err)
  } finally {
    payrollLoading.value = false
  }
}

watch(activeTab, (tab) => {
  if (tab === 'attendance' && attendanceEntries.value.length === 0 && !attendanceSummary.value) loadAttendance()
  if (tab === 'leave' && leaveBalances.value.length === 0 && leaveRequests.value.length === 0) loadLeave()
  if (tab === 'payroll' && payslips.value.length === 0) loadPayroll()
})

const loadWorkSchedules = async () => {
  try {
    const response = await hrService.getWorkSchedules()
    workSchedules.value = response.data || []
  } catch (err) {
    console.error('Failed to load work schedules:', err)
  }
}

const assignSchedule = async () => {
  if (!employee.value) return
  assigningSchedule.value = true
  try {
    await hrService.assignEmployeeSchedule(employee.value.id, {
      work_schedule_id: selectedScheduleId.value || null
    })
    await loadEmployee()
    selectedScheduleId.value = employee.value?.work_schedule_id || ''
  } catch (err) {
    toast.error(err.response?.data?.message || 'Failed to assign schedule')
    // Revert dropdown to actual value
    selectedScheduleId.value = employee.value?.work_schedule_id || ''
  } finally {
    assigningSchedule.value = false
  }
}

onMounted(async () => {
  await loadEmployee()
  selectedScheduleId.value = employee.value?.work_schedule_id || ''
  loadWorkSchedules()
})
</script>
