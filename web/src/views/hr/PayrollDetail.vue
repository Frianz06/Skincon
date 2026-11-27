<template>
  <div class="p-6">
    <!-- Back + Header -->
    <div class="mb-6">
      <router-link to="/hr/payroll" class="text-blue-600 hover:text-blue-800 text-sm mb-2 inline-flex items-center">
        <svg class="h-4 w-4 mr-1" fill="none" viewBox="0 0 24 24" stroke="currentColor"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 19l-7-7 7-7" /></svg>
        Back to Payroll
      </router-link>
    </div>

    <!-- Loading -->
    <div v-if="loading" class="flex justify-center py-12">
      <div class="animate-spin h-8 w-8 border-4 border-blue-500 rounded-full border-t-transparent"></div>
    </div>

    <!-- Error -->
    <div v-else-if="error" class="bg-red-50 text-red-600 p-4 rounded-lg">
      {{ error }}
      <button @click="loadData" class="underline ml-2">Retry</button>
    </div>

    <!-- Content -->
    <template v-else-if="payroll">
      <!-- Future Period Warning Banner -->
      <div v-if="hasFutureDays" class="flex items-start gap-3 p-4 mb-6 bg-amber-50 border border-amber-200 rounded-lg">
        <svg class="h-5 w-5 text-amber-500 flex-shrink-0 mt-0.5" fill="none" viewBox="0 0 24 24" stroke="currentColor">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 9v2m0 4h.01m-6.938 4h13.856c1.54 0 2.502-1.667 1.732-2.5L13.732 4c-.77-.833-1.964-.833-2.732 0L4.082 16.5c-.77.833.192 2.5 1.732 2.5z" />
        </svg>
        <div>
          <p class="text-sm font-medium text-amber-800">This payroll period includes future dates</p>
          <p class="text-xs text-amber-600 mt-1">
            The period ends on <strong>{{ formatDate(payroll.period_end) }}</strong>, which hasn't passed yet.
            Days without attendance records will count as absent with ₱0.00 pay.
            <span class="font-medium">Re-compute after the period ends for accurate results.</span>
          </p>
        </div>
      </div>

      <!-- Summary Card -->
      <div class="bg-white rounded-lg shadow p-6 mb-6">
        <div class="flex justify-between items-start">
          <div>
            <h1 class="text-2xl font-bold text-gray-800">{{ payroll.payroll_number }}</h1>
            <p v-if="payroll.notes" class="text-gray-500 mt-1">{{ payroll.notes }}</p>
          </div>
          <span :class="statusClass(payroll.status)" class="px-3 py-1 text-sm font-medium rounded-full">
            {{ formatStatus(payroll.status) }}
          </span>
        </div>

        <div class="grid grid-cols-2 md:grid-cols-4 gap-4 mt-6">
          <div>
            <label class="text-xs text-gray-500 uppercase">Period</label>
            <p class="text-sm font-medium text-gray-800">{{ formatDateRange(payroll.period_start, payroll.period_end) }}</p>
          </div>
          <div>
            <label class="text-xs text-gray-500 uppercase">Pay Date</label>
            <p class="text-sm font-medium text-gray-800">{{ formatDate(payroll.pay_date) }}</p>
          </div>
          <div>
            <label class="text-xs text-gray-500 uppercase">Total Employees</label>
            <p class="text-sm font-medium text-gray-800">{{ payroll.employee_count || 0 }}</p>
          </div>
        </div>

        <div class="grid grid-cols-3 gap-4 mt-4 pt-4 border-t">
          <div class="bg-green-50 rounded-lg p-3">
            <label class="text-xs text-green-600 uppercase">Total Gross</label>
            <p class="text-lg font-bold text-green-800">{{ formatCurrency(payroll.total_gross) }}</p>
          </div>
          <div class="bg-red-50 rounded-lg p-3">
            <label class="text-xs text-red-600 uppercase">Total Deductions</label>
            <p class="text-lg font-bold text-red-800">{{ formatCurrency(payroll.total_deductions) }}</p>
          </div>
          <div class="bg-blue-50 rounded-lg p-3">
            <label class="text-xs text-blue-600 uppercase">Total Net Pay</label>
            <p class="text-lg font-bold text-blue-800">{{ formatCurrency(payroll.total_net) }}</p>
          </div>
        </div>

        <!-- Action Buttons -->
        <div class="flex space-x-3 mt-6 pt-4 border-t">
          <!-- Draft status -->
          <button v-if="payroll.status === 'draft'" @click="computePayroll" :disabled="actionLoading" class="px-4 py-2 bg-green-600 text-white rounded-lg hover:bg-green-700 disabled:opacity-50">
            {{ actionLoading === 'compute' ? 'Computing...' : 'Compute Payroll' }}
          </button>
          <!-- Owner: Direct approve from draft -->
          <button v-if="payroll.status === 'draft' && isOwner && payroll.payroll_items?.length" @click="requestConfirmAction(approvePayroll, 'Approve this payroll?')" :disabled="actionLoading" class="px-4 py-2 bg-green-600 text-white rounded-lg hover:bg-green-700 disabled:opacity-50">
            {{ actionLoading === 'approve' ? 'Approving...' : 'Approve' }}
          </button>
          <!-- Owner: Direct approve & release from draft -->
          <button v-if="payroll.status === 'draft' && isOwner && payroll.payroll_items?.length" @click="requestConfirmAction(approveAndRelease, 'Approve and release this payroll? This will generate payslips immediately.')" :disabled="actionLoading" class="px-4 py-2 bg-purple-600 text-white rounded-lg hover:bg-purple-700 disabled:opacity-50">
            {{ actionLoading === 'approve-release' ? 'Processing...' : 'Approve & Release' }}
          </button>
          <!-- Non-owner: Submit for approval -->
          <button v-if="payroll.status === 'draft' && !isOwner" @click="requestConfirmAction(submitForApproval, 'Submit this payroll for approval?')" :disabled="actionLoading" class="px-4 py-2 bg-blue-600 text-white rounded-lg hover:bg-blue-700 disabled:opacity-50">
            {{ actionLoading === 'submit' ? 'Submitting...' : 'Submit for Approval' }}
          </button>
          <!-- Pending approval -->
          <button v-if="payroll.status === 'pending_approval' && canApprove" @click="requestConfirmAction(approvePayroll, 'Approve this payroll?')" :disabled="actionLoading" class="px-4 py-2 bg-green-600 text-white rounded-lg hover:bg-green-700 disabled:opacity-50">
            {{ actionLoading === 'approve' ? 'Approving...' : 'Approve' }}
          </button>
          <button v-if="payroll.status === 'pending_approval' && canApprove" @click="rejectPayroll" :disabled="actionLoading" class="px-4 py-2 bg-red-600 text-white rounded-lg hover:bg-red-700 disabled:opacity-50">
            Reject
          </button>
          <!-- Approved -->
          <button v-if="payroll.status === 'approved' && canRelease" @click="requestConfirmAction(releasePayroll, 'Release this payroll and generate payslips?')" :disabled="actionLoading" class="px-4 py-2 bg-purple-600 text-white rounded-lg hover:bg-purple-700 disabled:opacity-50">
            Release & Generate Payslips
          </button>
        </div>
      </div>

      <!-- Employee Selection (draft/rejected only) -->
      <div v-if="(payroll.status === 'draft' || payroll.status === 'rejected')" class="bg-white rounded-lg shadow overflow-hidden mb-6">
        <div class="px-6 py-4 border-b border-gray-200">
          <div class="flex items-center justify-between mb-3">
            <h2 class="text-lg font-semibold text-gray-800">Select Employees for Payroll</h2>
            <div class="flex items-center space-x-2">
              <button @click="selectAllFiltered" class="text-sm text-blue-600 hover:text-blue-800 font-medium">Select Visible</button>
              <button @click="selectAllEmployees" class="text-sm text-blue-600 hover:text-blue-800 font-medium">Select All</button>
              <button @click="selectedEmployeeIds = []" class="text-sm text-gray-600 hover:text-gray-800 font-medium">Clear</button>
            </div>
          </div>
          <!-- Filters Row -->
          <div class="flex flex-wrap gap-3">
            <input
              v-model="employeeSearch"
              type="text"
              placeholder="Search by name..."
              class="flex-1 min-w-[180px] px-3 py-1.5 border border-gray-300 rounded-lg text-sm focus:ring-2 focus:ring-blue-500 focus:border-transparent"
            />
            <select v-model="roleFilter" class="px-3 py-1.5 border border-gray-300 rounded-lg text-sm focus:ring-2 focus:ring-blue-500">
              <option value="">All Roles</option>
              <option v-for="role in availableRoles" :key="role" :value="role">{{ formatRoleName(role) }}</option>
            </select>
            <select v-model="typeFilter" class="px-3 py-1.5 border border-gray-300 rounded-lg text-sm focus:ring-2 focus:ring-blue-500">
              <option value="">All Types</option>
              <option value="full_time">Full Time</option>
              <option value="part_time">Part Time</option>
              <option value="contract">Contract</option>
              <option value="probationary">Probationary</option>
            </select>
            <select v-model="positionFilter" class="px-3 py-1.5 border border-gray-300 rounded-lg text-sm focus:ring-2 focus:ring-blue-500">
              <option value="">All Positions</option>
              <option v-for="pos in availablePositions" :key="pos" :value="pos">{{ pos }}</option>
            </select>
            <select v-model="departmentFilter" class="px-3 py-1.5 border border-gray-300 rounded-lg text-sm focus:ring-2 focus:ring-blue-500">
              <option value="">All Departments</option>
              <option v-for="dept in availableDepartments" :key="dept" :value="dept">{{ dept }}</option>
            </select>
          </div>
        </div>

        <div v-if="loadingEmployees" class="p-8 text-center">
          <div class="animate-spin h-6 w-6 border-4 border-blue-500 rounded-full border-t-transparent mx-auto"></div>
        </div>

        <div v-else-if="allEmployees.length === 0" class="p-8 text-center text-gray-500">
          No active employees found.
        </div>

        <div v-else>
          <!-- Quick filter chips for active filters -->
          <div v-if="hasActiveFilters" class="px-6 py-2 bg-blue-50 border-b flex items-center flex-wrap gap-2">
            <span class="text-xs text-blue-700 font-medium">Showing {{ filteredEmployees.length }} of {{ allEmployees.length }}:</span>
            <span v-if="roleFilter" class="inline-flex items-center px-2 py-0.5 text-xs bg-blue-100 text-blue-800 rounded-full">
              Role: {{ formatRoleName(roleFilter) }}
              <button @click="roleFilter = ''" class="ml-1 text-blue-600 hover:text-blue-800">&times;</button>
            </span>
            <span v-if="typeFilter" class="inline-flex items-center px-2 py-0.5 text-xs bg-purple-100 text-purple-800 rounded-full">
              Type: {{ formatStatus(typeFilter) }}
              <button @click="typeFilter = ''" class="ml-1 text-purple-600 hover:text-purple-800">&times;</button>
            </span>
            <span v-if="positionFilter" class="inline-flex items-center px-2 py-0.5 text-xs bg-green-100 text-green-800 rounded-full">
              Position: {{ positionFilter }}
              <button @click="positionFilter = ''" class="ml-1 text-green-600 hover:text-green-800">&times;</button>
            </span>
            <span v-if="departmentFilter" class="inline-flex items-center px-2 py-0.5 text-xs bg-orange-100 text-orange-800 rounded-full">
              Dept: {{ departmentFilter }}
              <button @click="departmentFilter = ''" class="ml-1 text-orange-600 hover:text-orange-800">&times;</button>
            </span>
            <button @click="clearAllFilters" class="text-xs text-gray-500 hover:text-gray-700 underline ml-2">Clear all</button>
          </div>

          <div class="max-h-96 overflow-y-auto">
            <table class="min-w-full divide-y divide-gray-200">
              <thead class="bg-gray-50 sticky top-0">
                <tr>
                  <th class="px-6 py-2 text-left w-10">
                    <input type="checkbox" :checked="isAllSelected" @change="toggleSelectAll" class="h-4 w-4 text-blue-600 rounded border-gray-300" />
                  </th>
                  <th class="px-6 py-2 text-left text-xs font-medium text-gray-500 uppercase">Employee</th>
                  <th class="px-6 py-2 text-left text-xs font-medium text-gray-500 uppercase">Role</th>
                  <th class="px-6 py-2 text-left text-xs font-medium text-gray-500 uppercase">Position</th>
                  <th class="px-6 py-2 text-left text-xs font-medium text-gray-500 uppercase">Type</th>
                  <th class="px-6 py-2 text-right text-xs font-medium text-gray-500 uppercase">Basic Salary</th>
                </tr>
              </thead>
              <tbody class="bg-white divide-y divide-gray-200">
                <tr v-for="emp in filteredEmployees" :key="emp.id" class="hover:bg-blue-50 cursor-pointer" @click="toggleEmployee(emp.id)">
                  <td class="px-6 py-3">
                    <input type="checkbox" :checked="selectedEmployeeIds.includes(emp.id)" @click.stop="toggleEmployee(emp.id)" class="h-4 w-4 text-blue-600 rounded border-gray-300" />
                  </td>
                  <td class="px-6 py-3">
                    <div class="text-sm font-medium text-gray-900">{{ emp.user?.name || emp.full_name || 'N/A' }}</div>
                    <div class="text-xs text-gray-400">{{ emp.department?.name || '' }}</div>
                  </td>
                  <td class="px-6 py-3">
                    <span v-for="role in (emp.user?.roles || [])" :key="role.id"
                      :class="roleBadgeClass(role.name)"
                      class="px-1.5 py-0.5 text-xs font-medium rounded mr-1">
                      {{ formatRoleName(role.name) }}
                    </span>
                    <span v-if="!emp.user?.roles?.length" class="text-xs text-gray-400">—</span>
                  </td>
                  <td class="px-6 py-3 text-sm text-gray-500">{{ emp.position?.title || '—' }}</td>
                  <td class="px-6 py-3">
                    <span :class="typeBadgeClass(emp.employment_type)" class="px-1.5 py-0.5 text-xs font-medium rounded">
                      {{ formatStatus(emp.employment_type) }}
                    </span>
                  </td>
                  <td class="px-6 py-3 text-sm text-gray-900 text-right font-medium">{{ formatCurrency(emp.basic_salary) }}</td>
                </tr>
                <tr v-if="filteredEmployees.length === 0">
                  <td colspan="6" class="px-6 py-8 text-center text-gray-500 text-sm">No employees match the current filters</td>
                </tr>
              </tbody>
            </table>
          </div>
        </div>

        <div class="px-6 py-3 bg-gray-50 border-t flex items-center justify-between">
          <div class="flex items-center space-x-4">
            <span class="text-sm text-gray-600">{{ selectedEmployeeIds.length }} of {{ allEmployees.length }} employees selected</span>
            <span v-if="selectedTotalSalary > 0" class="text-sm text-gray-500">
              Est. basic: <span class="font-medium text-gray-800">{{ formatCurrency(selectedTotalSalary) }}</span>
            </span>
          </div>
          <button
            @click="computePayrollWithSelection"
            :disabled="actionLoading || selectedEmployeeIds.length === 0"
            class="px-4 py-2 bg-green-600 text-white rounded-lg hover:bg-green-700 disabled:opacity-50 text-sm font-medium"
          >
            {{ actionLoading === 'compute' ? 'Computing...' : `Compute Payroll (${selectedEmployeeIds.length} employees)` }}
          </button>
        </div>
      </div>

      <!-- Payroll Items Table -->
      <div class="bg-white rounded-lg shadow overflow-hidden">
        <div class="px-6 py-4 border-b border-gray-200">
          <h2 class="text-lg font-semibold text-gray-800">Employee Payroll Items</h2>
        </div>

        <div v-if="!payroll.payroll_items?.length" class="p-12 text-center text-gray-500">
          No payroll items yet. Select employees above and click "Compute Payroll" to generate.
        </div>

        <div v-else class="overflow-x-auto">
          <table class="min-w-full divide-y divide-gray-200">
            <thead class="bg-gray-50">
              <tr>
                <th class="px-4 py-3 text-left text-xs font-medium text-gray-500 uppercase">Employee</th>
                <th class="px-4 py-3 text-right text-xs font-medium text-gray-500 uppercase">Basic</th>
                <th class="px-4 py-3 text-center text-xs font-medium text-gray-500 uppercase">Days</th>
                <th class="px-4 py-3 text-right text-xs font-medium text-gray-500 uppercase">OT Pay</th>
                <th class="px-4 py-3 text-right text-xs font-medium text-gray-500 uppercase">Holiday</th>
                <th class="px-4 py-3 text-right text-xs font-medium text-gray-500 uppercase">Gross</th>
                <th class="px-4 py-3 text-right text-xs font-medium text-gray-500 uppercase">Late/UT/Abs</th>
                <th class="px-4 py-3 text-right text-xs font-medium text-gray-500 uppercase">Deductions</th>
                <th class="px-4 py-3 text-right text-xs font-medium text-gray-500 uppercase">Net Pay</th>
              </tr>
            </thead>
            <tbody class="bg-white divide-y divide-gray-200">
              <tr v-for="item in payroll.payroll_items" :key="item.id" class="hover:bg-gray-50">
                <td class="px-4 py-3">
                  <div class="text-sm font-medium text-gray-900">{{ item.employee?.user?.name || 'N/A' }}</div>
                  <div class="text-xs text-gray-400">
                    {{ item.employee?.work_schedule?.name || 'No schedule' }}
                  </div>
                </td>
                <td class="px-4 py-3 text-sm text-gray-500 text-right">{{ formatCurrency(item.basic_salary) }}</td>
                <td class="px-4 py-3 text-center">
                  <div class="text-sm text-gray-700">{{ item.days_worked }}/{{ item.scheduled_days || '—' }}</div>
                  <div class="text-xs text-gray-400">
                    <span v-if="item.absent_days" class="text-red-500">{{ item.absent_days }} abs</span>
                    <span v-if="item.leave_days_paid" class="text-blue-500 ml-1">{{ item.leave_days_paid }} lv</span>
                  </div>
                </td>
                <td class="px-4 py-3 text-sm text-right">
                  <span v-if="parseFloat(item.overtime_pay)" class="text-orange-600">{{ formatCurrency(item.overtime_pay) }}</span>
                  <span v-else class="text-gray-300">—</span>
                </td>
                <td class="px-4 py-3 text-sm text-right">
                  <span v-if="parseFloat(item.holiday_pay)" class="text-purple-600">{{ formatCurrency(item.holiday_pay) }}</span>
                  <span v-else class="text-gray-300">—</span>
                </td>
                <td class="px-4 py-3 text-sm text-green-600 text-right font-medium">{{ formatCurrency(item.gross_pay) }}</td>
                <td class="px-4 py-3 text-right">
                  <div v-if="parseFloat(item.late_deduction_amount)" class="text-xs text-red-500">Late: {{ formatCurrency(item.late_deduction_amount) }}</div>
                  <div v-if="parseFloat(item.undertime_deduction_amount)" class="text-xs text-red-500">UT: {{ formatCurrency(item.undertime_deduction_amount) }}</div>
                  <div v-if="parseFloat(item.absence_deduction_amount)" class="text-xs text-red-500">Abs: {{ formatCurrency(item.absence_deduction_amount) }}</div>
                  <span v-if="!parseFloat(item.late_deduction_amount) && !parseFloat(item.undertime_deduction_amount) && !parseFloat(item.absence_deduction_amount)" class="text-gray-300 text-sm">—</span>
                </td>
                <td class="px-4 py-3 text-sm text-red-600 text-right font-medium">{{ formatCurrency(item.total_deductions) }}</td>
                <td class="px-4 py-3 text-sm text-blue-600 text-right font-bold">{{ formatCurrency(item.net_pay) }}</td>
              </tr>
            </tbody>
          </table>
        </div>
      </div>

      <!-- Approval History -->
      <div v-if="payroll.approvals?.length" class="bg-white rounded-lg shadow p-6 mt-6">
        <h2 class="text-lg font-semibold text-gray-800 mb-4">Approval History</h2>
        <div class="space-y-3">
          <div v-for="approval in payroll.approvals" :key="approval.id" class="flex items-center justify-between border-b pb-3 last:border-0">
            <div>
              <span class="text-sm font-medium text-gray-800">{{ approval.approver?.name || 'N/A' }}</span>
              <span :class="approval.status === 'approved' ? 'text-green-600' : 'text-red-600'" class="text-sm ml-2">
                {{ approval.status === 'approved' ? 'Approved' : 'Rejected' }}
              </span>
              <p v-if="approval.comments" class="text-xs text-gray-500 mt-1">{{ approval.comments }}</p>
            </div>
            <span class="text-xs text-gray-400">{{ formatDateTime(approval.created_at) }}</span>
          </div>
        </div>
      </div>
    </template>

    <!-- Confirm Action Modal -->
    <div v-if="showConfirmAction" class="fixed inset-0 z-50 flex items-center justify-center">
      <div class="absolute inset-0 bg-black/50" @click="showConfirmAction = false"></div>
      <div class="relative bg-white rounded-xl p-6 w-full max-w-sm shadow-xl">
        <p class="text-gray-800 mb-4">{{ pendingActionMessage }}</p>
        <div class="flex justify-end gap-3">
          <button @click="showConfirmAction = false" class="px-4 py-2 text-gray-700 hover:bg-gray-100 rounded-lg">Cancel</button>
          <button @click="executePendingAction" class="px-4 py-2 bg-blue-600 text-white rounded-lg hover:bg-blue-700">Confirm</button>
        </div>
      </div>
    </div>

    <!-- Reject Modal -->
    <div v-if="showRejectModal" class="fixed inset-0 z-50 flex items-center justify-center">
      <div class="absolute inset-0 bg-black/50" @click="showRejectModal = false"></div>
      <div class="relative bg-white rounded-xl p-6 w-full max-w-md shadow-xl">
        <h3 class="text-lg font-semibold text-gray-800 mb-3">Reject Payroll</h3>
        <p class="text-sm text-gray-500 mb-4">Please provide a reason for rejecting this payroll run.</p>
        <textarea
          v-model="rejectionReason"
          rows="3"
          class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-red-500 focus:border-transparent resize-none"
          placeholder="Enter rejection reason..."
        ></textarea>
        <div class="flex justify-end gap-3 mt-4">
          <button @click="showRejectModal = false" class="px-4 py-2 text-gray-700 hover:bg-gray-100 rounded-lg">Cancel</button>
          <button @click="submitRejection" :disabled="!rejectionReason.trim() || actionLoading === 'reject'" class="px-4 py-2 bg-red-600 text-white rounded-lg hover:bg-red-700 disabled:opacity-50">
            {{ actionLoading === 'reject' ? 'Rejecting...' : 'Reject' }}
          </button>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, computed, onMounted } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import { useAuthStore } from '@/stores/auth'
import hrService from '@/services/hr'
import { formatDate, formatDateRange, formatDateTime } from '@/utils/formatters'
import { useToast } from '@/composables/useToast'

const route = useRoute()
const router = useRouter()
const auth = useAuthStore()
const toast = useToast()

const loading = ref(true)
const error = ref(null)
const payroll = ref(null)
const actionLoading = ref(false)
const showConfirmAction = ref(false)
const pendingAction = ref(null)
const pendingActionMessage = ref('')
const showRejectModal = ref(false)
const rejectionReason = ref('')

function requestConfirmAction(action, message) {
  pendingAction.value = action
  pendingActionMessage.value = message
  showConfirmAction.value = true
}

async function executePendingAction() {
  showConfirmAction.value = false
  if (pendingAction.value) await pendingAction.value()
  pendingAction.value = null
}

// Employee selection
const allEmployees = ref([])
const selectedEmployeeIds = ref([])
const loadingEmployees = ref(false)
const employeeSearch = ref('')
const roleFilter = ref('')
const typeFilter = ref('')
const positionFilter = ref('')
const departmentFilter = ref('')

const hasFutureDays = computed(() => {
  if (!payroll.value?.period_end) return false
  // Compare as date strings to avoid UTC vs local timezone mismatch
  const today = new Date()
  const todayStr = `${today.getFullYear()}-${String(today.getMonth() + 1).padStart(2, '0')}-${String(today.getDate()).padStart(2, '0')}`
  const periodEnd = payroll.value.period_end.substring(0, 10) // handle "YYYY-MM-DDT..." format
  return periodEnd > todayStr
})

const canApprove = computed(() => auth.bypassesRbac || auth.hasPermission('approve_hr_payroll'))
const canRelease = computed(() => auth.bypassesRbac || auth.hasPermission('release_hr_payroll'))
const isOwner = computed(() => auth.bypassesRbac || auth.hasRole('owner'))

const availableRoles = computed(() => {
  const roles = new Set()
  allEmployees.value.forEach(e => {
    e.user?.roles?.forEach(r => roles.add(r.name))
  })
  return [...roles].sort()
})

const availablePositions = computed(() => {
  const positions = new Set()
  allEmployees.value.forEach(e => {
    if (e.position?.title) positions.add(e.position.title)
  })
  return [...positions].sort()
})

const availableDepartments = computed(() => {
  const depts = new Set()
  allEmployees.value.forEach(e => {
    if (e.department?.name) depts.add(e.department.name)
  })
  return [...depts].sort()
})

const hasActiveFilters = computed(() => !!(roleFilter.value || typeFilter.value || positionFilter.value || departmentFilter.value || employeeSearch.value))

const filteredEmployees = computed(() => {
  return allEmployees.value.filter(e => {
    if (employeeSearch.value) {
      const q = employeeSearch.value.toLowerCase()
      const nameMatch = (e.user?.name || e.full_name || '').toLowerCase().includes(q)
      const posMatch = (e.position?.title || '').toLowerCase().includes(q)
      if (!nameMatch && !posMatch) return false
    }
    if (roleFilter.value) {
      const hasRole = e.user?.roles?.some(r => r.name === roleFilter.value)
      if (!hasRole) return false
    }
    if (typeFilter.value && e.employment_type !== typeFilter.value) return false
    if (positionFilter.value && e.position?.title !== positionFilter.value) return false
    if (departmentFilter.value && e.department?.name !== departmentFilter.value) return false
    return true
  })
})

const selectedTotalSalary = computed(() => {
  return allEmployees.value
    .filter(e => selectedEmployeeIds.value.includes(e.id))
    .reduce((sum, e) => sum + (Number(e.basic_salary) || 0), 0)
})

const isAllSelected = computed(() => {
  return filteredEmployees.value.length > 0 && filteredEmployees.value.every(e => selectedEmployeeIds.value.includes(e.id))
})

const loadData = async () => {
  loading.value = true
  error.value = null
  try {
    const response = await hrService.getPayrollRun(route.params.id)
    payroll.value = response.data
  } catch (err) {
    error.value = err.response?.data?.message || 'Failed to load payroll run'
  } finally {
    loading.value = false
  }
}

const loadEmployees = async () => {
  loadingEmployees.value = true
  try {
    const params = { employment_status: 'active', per_page: 500 }
    if (payroll.value?.clinic_id) params.clinic_id = payroll.value.clinic_id
    const response = await hrService.getEmployees(params)
    allEmployees.value = response.data || []
    // Pre-select employees that already have payroll items
    if (payroll.value?.payroll_items?.length) {
      selectedEmployeeIds.value = payroll.value.payroll_items.map(item => item.employee_id)
    } else {
      // Default: select all
      selectedEmployeeIds.value = allEmployees.value.map(e => e.id)
    }
  } catch (err) {
    console.error('Failed to load employees:', err)
  } finally {
    loadingEmployees.value = false
  }
}

const toggleEmployee = (id) => {
  const idx = selectedEmployeeIds.value.indexOf(id)
  if (idx >= 0) {
    selectedEmployeeIds.value.splice(idx, 1)
  } else {
    selectedEmployeeIds.value.push(id)
  }
}

const selectAllEmployees = () => {
  selectedEmployeeIds.value = allEmployees.value.map(e => e.id)
}

const toggleSelectAll = () => {
  if (isAllSelected.value) {
    // Deselect filtered employees
    const ids = filteredEmployees.value.map(e => e.id)
    selectedEmployeeIds.value = selectedEmployeeIds.value.filter(id => !ids.includes(id))
  } else {
    // Select filtered employees
    const ids = filteredEmployees.value.map(e => e.id)
    const newIds = ids.filter(id => !selectedEmployeeIds.value.includes(id))
    selectedEmployeeIds.value.push(...newIds)
  }
}

const computePayrollWithSelection = async () => {
  actionLoading.value = 'compute'
  try {
    const res = await hrService.computePayroll(route.params.id, selectedEmployeeIds.value)
    if (res.warnings && res.warnings.length > 0) {
      const scheduleWarnings = res.warnings.filter(w => !w.type)
      const futureWarning = res.warnings.find(w => w.type === 'future_period')
      if (scheduleWarnings.length > 0) {
        const names = scheduleWarnings.map(w => w.name).join(', ')
        toast.warning(`Warning: The following employees have no work schedule assigned and used weekday defaults: ${names}`)
      }
      if (futureWarning) {
        toast.warning(futureWarning.message)
      }
    }
    await loadData()
  } catch (err) {
    toast.error(err.response?.data?.message || 'Computation failed')
  } finally {
    actionLoading.value = false
  }
}

const computePayroll = async () => {
  actionLoading.value = 'compute'
  try {
    const res = await hrService.computePayroll(route.params.id)
    if (res.warnings && res.warnings.length > 0) {
      const scheduleWarnings = res.warnings.filter(w => !w.type)
      const futureWarning = res.warnings.find(w => w.type === 'future_period')
      if (scheduleWarnings.length > 0) {
        const names = scheduleWarnings.map(w => w.name).join(', ')
        toast.warning(`Warning: The following employees have no work schedule assigned and used weekday defaults: ${names}`)
      }
      if (futureWarning) {
        toast.warning(futureWarning.message)
      }
    }
    await loadData()
  } catch (err) {
    toast.error(err.response?.data?.message || 'Computation failed')
  } finally {
    actionLoading.value = false
  }
}

const submitForApproval = async () => {
  actionLoading.value = 'submit'
  try {
    await hrService.submitPayrollForApproval(route.params.id)
    await loadData()
  } catch (err) {
    toast.error(err.response?.data?.message || 'Failed to submit')
  } finally {
    actionLoading.value = false
  }
}

const approvePayroll = async () => {
  actionLoading.value = 'approve'
  try {
    await hrService.approvePayroll(route.params.id)
    await loadData()
  } catch (err) {
    toast.error(err.response?.data?.message || 'Failed to approve')
  } finally {
    actionLoading.value = false
  }
}

const rejectPayroll = () => {
  rejectionReason.value = ''
  showRejectModal.value = true
}

const submitRejection = async () => {
  if (!rejectionReason.value.trim()) return
  actionLoading.value = 'reject'
  try {
    await hrService.rejectPayroll(route.params.id, { rejection_reason: rejectionReason.value.trim() })
    showRejectModal.value = false
    await loadData()
  } catch (err) {
    toast.error(err.response?.data?.message || 'Failed to reject')
  } finally {
    actionLoading.value = false
  }
}

const approveAndRelease = async () => {
  actionLoading.value = 'approve-release'
  try {
    await hrService.approveAndReleasePayroll(route.params.id)
    await loadData()
  } catch (err) {
    toast.error(err.response?.data?.message || 'Failed to approve and release')
  } finally {
    actionLoading.value = false
  }
}

const releasePayroll = async () => {
  actionLoading.value = 'release'
  try {
    await hrService.releasePayroll(route.params.id)
    await loadData()
  } catch (err) {
    toast.error(err.response?.data?.message || 'Failed to release')
  } finally {
    actionLoading.value = false
  }
}

const selectAllFiltered = () => {
  const ids = filteredEmployees.value.map(e => e.id)
  const newIds = ids.filter(id => !selectedEmployeeIds.value.includes(id))
  selectedEmployeeIds.value.push(...newIds)
}

const clearAllFilters = () => {
  employeeSearch.value = ''
  roleFilter.value = ''
  typeFilter.value = ''
  positionFilter.value = ''
  departmentFilter.value = ''
}

const formatRoleName = (name) => name?.replace(/_/g, ' ').replace(/\b\w/g, l => l.toUpperCase()) || '—'

const roleBadgeClass = (role) => {
  const classes = {
    owner: 'bg-purple-100 text-purple-800',
    platform_admin: 'bg-purple-100 text-purple-800',
    branch_manager: 'bg-blue-100 text-blue-800',
    clinic_admin: 'bg-blue-100 text-blue-800',
    dermatologist: 'bg-green-100 text-green-800',
  }
  return classes[role] || 'bg-gray-100 text-gray-700'
}

const typeBadgeClass = (type) => {
  const classes = {
    full_time: 'bg-green-100 text-green-800',
    part_time: 'bg-yellow-100 text-yellow-800',
    contract: 'bg-orange-100 text-orange-800',
    probationary: 'bg-blue-100 text-blue-800',
  }
  return classes[type] || 'bg-gray-100 text-gray-700'
}

const formatCurrency = (amount) => amount ? `₱${Number(amount).toLocaleString('en-PH', { minimumFractionDigits: 2 })}` : '₱0.00'
const formatStatus = (status) => status?.replace(/_/g, ' ').replace(/\b\w/g, l => l.toUpperCase()) || '—'
const statusClass = (status) => {
  const c = {
    draft: 'bg-gray-100 text-gray-800', pending_approval: 'bg-yellow-100 text-yellow-800',
    approved: 'bg-green-100 text-green-800', rejected: 'bg-red-100 text-red-800', released: 'bg-blue-100 text-blue-800',
  }
  return c[status] || 'bg-gray-100 text-gray-800'
}

onMounted(async () => {
  await loadData()
  if (payroll.value?.status === 'draft' || payroll.value?.status === 'rejected') {
    loadEmployees()
  }
})
</script>
