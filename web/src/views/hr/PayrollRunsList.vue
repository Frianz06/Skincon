<template>
  <div class="p-6">
    <!-- Header -->
    <div class="flex justify-between items-center mb-6">
      <div>
        <h1 class="text-2xl font-bold text-gray-800">Payroll Runs</h1>
        <p class="text-gray-500 mt-1">Manage payroll computation and approval</p>
      </div>
      <button
        v-if="canManage"
        @click="openCreateModal"
        class="bg-blue-600 text-white px-4 py-2 rounded-lg hover:bg-blue-700 transition-colors"
      >
        + Create Payroll Run
      </button>
    </div>

    <!-- Filters -->
    <div class="bg-white rounded-lg shadow p-4 mb-6">
      <div class="flex flex-wrap gap-4">
        <select v-model="filters.clinic_id" @change="filters.page = 1; loadData()" class="px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500">
          <option value="">All Clinics</option>
          <option v-for="c in clinics" :key="c.id" :value="c.id">{{ c.name }}</option>
        </select>
        <select v-model="filters.status" @change="filters.page = 1; loadData()" class="px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500">
          <option value="">All Status</option>
          <option value="draft">Draft</option>
          <option value="pending_approval">Pending Approval</option>
          <option value="approved">Approved</option>
          <option value="rejected">Rejected</option>
          <option value="released">Released</option>
        </select>
      </div>
    </div>

    <!-- Loading -->
    <div v-if="loading" class="flex justify-center py-12">
      <div class="animate-spin h-8 w-8 border-4 border-blue-500 rounded-full border-t-transparent"></div>
    </div>

    <!-- Empty State -->
    <div v-else-if="payrollRuns.length === 0" class="bg-white rounded-lg shadow p-12 text-center">
      <h3 class="text-sm font-medium text-gray-900">No payroll runs found</h3>
      <p class="mt-1 text-sm text-gray-500">Create a payroll run to start processing payroll.</p>
    </div>

    <!-- Table -->
    <div v-else class="bg-white rounded-lg shadow overflow-hidden">
      <table class="min-w-full divide-y divide-gray-200">
        <thead class="bg-gray-50">
          <tr>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Payroll #</th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Branch</th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Period</th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Pay Date</th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Employees</th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Total Net</th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Status</th>
            <th class="px-6 py-3 text-right text-xs font-medium text-gray-500 uppercase tracking-wider">Actions</th>
          </tr>
        </thead>
        <tbody class="bg-white divide-y divide-gray-200">
          <tr v-for="run in payrollRuns" :key="run.id" class="hover:bg-gray-50">
            <td class="px-6 py-4 whitespace-nowrap text-sm font-medium text-gray-900">{{ run.payroll_number }}</td>
            <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-500">{{ run.clinic?.name || 'All Branches' }}</td>
            <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-500">{{ formatDateRange(run.period_start, run.period_end) }}</td>
            <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-500">{{ formatDate(run.pay_date) }}</td>
            <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-500">{{ run.employee_count || 0 }}</td>
            <td class="px-6 py-4 whitespace-nowrap text-sm font-medium text-gray-900">{{ formatCurrency(run.total_net) }}</td>
            <td class="px-6 py-4 whitespace-nowrap">
              <span :class="payrollStatusClass(run.status)" class="px-2 py-1 text-xs font-medium rounded-full">
                {{ formatStatus(run.status) }}
              </span>
            </td>
            <td class="px-6 py-4 whitespace-nowrap text-right text-sm space-x-2">
              <router-link :to="`/hr/payroll/${run.id}`" class="text-blue-600 hover:text-blue-800">View</router-link>
              <router-link v-if="run.status === 'draft'" :to="`/hr/payroll/${run.id}`" class="text-green-600 hover:text-green-800">Compute</router-link>
              <button v-if="run.status === 'draft' && isOwner && run.employee_count > 0" @click="requestConfirmAction(() => approvePayroll(run), 'Approve this payroll run?')" :disabled="actionLoading === run.id" class="text-green-600 hover:text-green-800">Approve</button>
              <button v-if="run.status === 'draft' && !isOwner" @click="requestConfirmAction(() => submitForApproval(run), 'Submit this payroll for approval?')" :disabled="actionLoading === run.id" class="text-blue-600 hover:text-blue-800">Submit</button>
              <button v-if="run.status === 'pending_approval' && canApprove" @click="requestConfirmAction(() => approvePayroll(run), 'Approve this payroll run?')" :disabled="actionLoading === run.id" class="text-green-600 hover:text-green-800">Approve</button>
              <button v-if="run.status === 'pending_approval' && canApprove" @click="rejectPayroll(run)" :disabled="actionLoading === run.id" class="text-red-600 hover:text-red-800">Reject</button>
              <button v-if="run.status === 'approved' && canRelease" @click="requestConfirmAction(() => releasePayroll(run), 'Release this payroll? This will generate payslips.')" :disabled="actionLoading === run.id" class="text-purple-600 hover:text-purple-800">Release</button>
              <button v-if="run.status === 'draft'" @click="requestConfirmAction(() => deletePayroll(run), 'Delete this draft payroll run?')" :disabled="actionLoading === run.id" class="text-red-600 hover:text-red-800">Delete</button>
            </td>
          </tr>
        </tbody>
      </table>

      <!-- Pagination -->
      <div v-if="meta.last_page > 1" class="bg-white px-4 py-3 flex items-center justify-between border-t border-gray-200">
        <div class="text-sm text-gray-500">Page {{ meta.current_page }} of {{ meta.last_page }}</div>
        <div class="flex space-x-2">
          <button @click="changePage(meta.current_page - 1)" :disabled="meta.current_page <= 1" class="px-3 py-1 border rounded text-sm disabled:opacity-50 hover:bg-gray-50">Previous</button>
          <button @click="changePage(meta.current_page + 1)" :disabled="meta.current_page >= meta.last_page" class="px-3 py-1 border rounded text-sm disabled:opacity-50 hover:bg-gray-50">Next</button>
        </div>
      </div>
    </div>

    <!-- Create Payroll Run Modal -->
    <div v-if="showCreateModal" class="fixed inset-0 z-50 flex items-center justify-center bg-black/50" @click.self="showCreateModal = false">
      <div class="bg-white rounded-lg shadow-xl w-full max-w-lg mx-4">
        <div class="px-6 py-4 border-b border-gray-200">
          <h3 class="text-lg font-semibold text-gray-800">Create Payroll Run</h3>
        </div>
        <form @submit.prevent="createPayrollRun" class="p-6 space-y-4">
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Notes</label>
            <input v-model="createForm.notes" type="text" class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent" placeholder="e.g. January 2026 - 1st Half" />
          </div>
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Clinic/Branch</label>
            <select v-model="createForm.clinic_id" class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500">
              <option value="">All Branches</option>
              <option v-for="c in clinics" :key="c.id" :value="c.id">{{ c.name }}</option>
            </select>
          </div>
          <div class="grid grid-cols-2 gap-4">
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-1">Period Start *</label>
              <input v-model="createForm.period_start" type="date" required class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent" />
            </div>
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-1">Period End *</label>
              <input v-model="createForm.period_end" type="date" required class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent" />
            </div>
          </div>
          <div class="grid grid-cols-2 gap-4">
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-1">Pay Date *</label>
              <input v-model="createForm.pay_date" type="date" required class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent" />
            </div>
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-1">Pay Frequency *</label>
              <select v-model="createForm.pay_frequency" required class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500">
                <option value="semi_monthly">Semi-Monthly</option>
                <option value="monthly">Monthly</option>
                <option value="weekly">Weekly</option>
              </select>
            </div>
            <div v-if="createForm.pay_frequency === 'semi_monthly'">
              <label class="block text-sm font-medium text-gray-700 mb-1">Cutoff *</label>
              <select v-model.number="createForm.cutoff_number" required class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500">
                <option :value="1">1st Cutoff</option>
                <option :value="2">2nd Cutoff</option>
              </select>
              <p class="text-xs text-gray-400 mt-1">Gov't deductions (SSS, PhilHealth, Pag-IBIG) apply on 2nd cutoff only.</p>
            </div>
          </div>
          <!-- Future period warning -->
          <div v-if="createForm.period_end && isFutureDate(createForm.period_end)" class="flex items-start gap-2 p-3 bg-amber-50 border border-amber-200 rounded-lg">
            <svg class="h-5 w-5 text-amber-500 flex-shrink-0 mt-0.5" fill="none" viewBox="0 0 24 24" stroke="currentColor">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 9v2m0 4h.01m-6.938 4h13.856c1.54 0 2.502-1.667 1.732-2.5L13.732 4c-.77-.833-1.964-.833-2.732 0L4.082 16.5c-.77.833.192 2.5 1.732 2.5z" />
            </svg>
            <div>
              <p class="text-sm font-medium text-amber-800">Period includes future dates</p>
              <p class="text-xs text-amber-600 mt-0.5">
                Employees without attendance records for future dates will show ₱0.00 pay since payroll is based on actual attendance.
                You can still create this run, but compute after the period ends for accurate results.
              </p>
            </div>
          </div>

          <div v-if="createError" class="text-red-600 text-sm">{{ createError }}</div>
          <div class="flex justify-end space-x-3 pt-4 border-t">
            <button type="button" @click="showCreateModal = false" class="px-4 py-2 text-gray-700 border border-gray-300 rounded-lg hover:bg-gray-50">Cancel</button>
            <button type="submit" :disabled="creating" class="px-4 py-2 bg-blue-600 text-white rounded-lg hover:bg-blue-700 disabled:opacity-50">
              {{ creating ? 'Creating...' : 'Create' }}
            </button>
          </div>
        </form>
      </div>
    </div>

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
          <button @click="submitRejection" :disabled="!rejectionReason.trim() || rejectLoading" class="px-4 py-2 bg-red-600 text-white rounded-lg hover:bg-red-700 disabled:opacity-50">
            {{ rejectLoading ? 'Rejecting...' : 'Reject' }}
          </button>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, reactive, computed, onMounted } from 'vue'
import { useAuthStore } from '@/stores/auth'
import hrService from '@/services/hr'
import clinicService from '@/services/clinics'
import { formatDate, formatDateRange } from '@/utils/formatters'
import { useToast } from '@/composables/useToast'

const auth = useAuthStore()
const toast = useToast()

const loading = ref(true)
const payrollRuns = ref([])
const clinics = ref([])
const meta = ref({})
const filters = reactive({ status: '', clinic_id: '', page: 1 })
const actionLoading = ref(null)
const showConfirmAction = ref(false)
const pendingAction = ref(null)
const pendingActionMessage = ref('')
const showRejectModal = ref(false)
const rejectionReason = ref('')
const rejectLoading = ref(false)
const rejectingRun = ref(null)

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

const showCreateModal = ref(false)
const creating = ref(false)
const createError = ref('')
const createForm = reactive({ notes: '', period_start: '', period_end: '', pay_date: '', pay_frequency: 'semi_monthly', cutoff_number: 1, clinic_id: '' })

const isFutureDate = (dateStr) => {
  if (!dateStr) return false
  // Compare as date strings to avoid UTC vs local timezone mismatch
  const today = new Date()
  const todayStr = `${today.getFullYear()}-${String(today.getMonth() + 1).padStart(2, '0')}-${String(today.getDate()).padStart(2, '0')}`
  return dateStr > todayStr
}

const canManage = computed(() => auth.bypassesRbac || auth.hasPermission('manage_hr_payroll'))
const canApprove = computed(() => auth.bypassesRbac || auth.hasPermission('approve_hr_payroll'))
const canRelease = computed(() => auth.bypassesRbac || auth.hasPermission('release_hr_payroll'))
const isOwner = computed(() => auth.bypassesRbac || auth.hasRole('owner'))

const loadData = async () => {
  loading.value = true
  try {
    const params = { page: filters.page, per_page: 15 }
    if (filters.status) params.status = filters.status
    if (filters.clinic_id) params.clinic_id = filters.clinic_id
    const response = await hrService.getPayrollRuns(params)
    payrollRuns.value = response.data || []
    meta.value = response.meta || {}
  } catch (err) {
    console.error('Failed to load payroll runs:', err)
  } finally {
    loading.value = false
  }
}

const changePage = (page) => { filters.page = page; loadData() }

const openCreateModal = () => {
  Object.assign(createForm, { notes: '', period_start: '', period_end: '', pay_date: '', pay_frequency: 'semi_monthly', cutoff_number: 1, clinic_id: '' })
  createError.value = ''
  showCreateModal.value = true
}

const createPayrollRun = async () => {
  creating.value = true
  createError.value = ''

  // Client-side date validation
  if (createForm.period_start && createForm.period_end && createForm.period_start > createForm.period_end) {
    createError.value = 'Period end must be on or after period start.'
    creating.value = false
    return
  }
  if (createForm.pay_date && createForm.period_end && createForm.pay_date < createForm.period_end) {
    createError.value = 'Pay date must be on or after the period end date.'
    creating.value = false
    return
  }

  try {
    await hrService.createPayrollRun({ ...createForm })
    showCreateModal.value = false
    await loadData()
  } catch (err) {
    createError.value = err.response?.data?.message || 'Failed to create payroll run'
  } finally {
    creating.value = false
  }
}

const submitForApproval = async (run) => {
  actionLoading.value = run.id
  try {
    await hrService.submitPayrollForApproval(run.id)
    await loadData()
  } catch (err) {
    toast.error(err.response?.data?.message || 'Failed to submit')
  } finally {
    actionLoading.value = null
  }
}

const approvePayroll = async (run) => {
  actionLoading.value = run.id
  try {
    await hrService.approvePayroll(run.id)
    await loadData()
  } catch (err) {
    toast.error(err.response?.data?.message || 'Failed to approve')
  } finally {
    actionLoading.value = null
  }
}

const rejectPayroll = (run) => {
  rejectingRun.value = run
  rejectionReason.value = ''
  showRejectModal.value = true
}

const submitRejection = async () => {
  if (!rejectionReason.value.trim() || !rejectingRun.value) return
  rejectLoading.value = true
  actionLoading.value = rejectingRun.value.id
  try {
    await hrService.rejectPayroll(rejectingRun.value.id, { rejection_reason: rejectionReason.value.trim() })
    showRejectModal.value = false
    await loadData()
  } catch (err) {
    toast.error(err.response?.data?.message || 'Failed to reject')
  } finally {
    actionLoading.value = null
    rejectLoading.value = false
    rejectingRun.value = null
  }
}

const releasePayroll = async (run) => {
  actionLoading.value = run.id
  try {
    await hrService.releasePayroll(run.id)
    await loadData()
  } catch (err) {
    toast.error(err.response?.data?.message || 'Failed to release')
  } finally {
    actionLoading.value = null
  }
}

const deletePayroll = async (run) => {
  actionLoading.value = run.id
  try {
    await hrService.deletePayrollRun(run.id)
    await loadData()
  } catch (err) {
    toast.error(err.response?.data?.message || 'Failed to delete')
  } finally {
    actionLoading.value = null
  }
}

const formatCurrency = (amount) => amount ? `₱${Number(amount).toLocaleString('en-PH', { minimumFractionDigits: 2 })}` : '₱0.00'
const formatStatus = (status) => status?.replace(/_/g, ' ').replace(/\b\w/g, l => l.toUpperCase()) || '—'
const payrollStatusClass = (status) => {
  const c = {
    draft: 'bg-gray-100 text-gray-800',
    pending_approval: 'bg-yellow-100 text-yellow-800',
    approved: 'bg-green-100 text-green-800',
    rejected: 'bg-red-100 text-red-800',
    released: 'bg-blue-100 text-blue-800',
  }
  return c[status] || 'bg-gray-100 text-gray-800'
}

onMounted(async () => {
  loadData()
  try {
    const res = await clinicService.getClinics({ per_page: 100 })
    clinics.value = res.data?.data || res.data || []
  } catch { /* optional */ }
})
</script>
