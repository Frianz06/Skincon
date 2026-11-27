<template>
  <div class="p-6">
    <!-- Header -->
    <div class="flex justify-between items-center mb-6">
      <div>
        <h1 class="text-2xl font-bold text-gray-800">Leave Requests</h1>
        <p class="text-gray-500 mt-1">Manage employee leave requests</p>
      </div>
      <button
        @click="openCreateModal"
        class="bg-blue-600 text-white px-4 py-2 rounded-lg hover:bg-blue-700 transition-colors"
      >
        + Request Leave
      </button>
    </div>

    <!-- Filters -->
    <div class="bg-white rounded-lg shadow p-4 mb-6">
      <div class="flex flex-wrap gap-4">
        <input
          v-model="filters.search"
          @input="debouncedSearch"
          type="text"
          placeholder="Search..."
          class="flex-1 min-w-[200px] px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent"
        />
        <select v-model="filters.clinic_id" @change="loadData" class="px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500">
          <option value="">All Clinics</option>
          <option v-for="c in clinics" :key="c.id" :value="c.id">{{ c.name }}</option>
        </select>
        <select v-model="filters.status" @change="loadData" class="px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500">
          <option value="">All Status</option>
          <option value="pending">Pending</option>
          <option value="approved">Approved</option>
          <option value="rejected">Rejected</option>
          <option value="cancelled">Cancelled</option>
        </select>
        <select v-model="filters.leave_type_id" @change="loadData" class="px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500">
          <option value="">All Types</option>
          <option v-for="lt in leaveTypes" :key="lt.id" :value="lt.id">{{ lt.name }}</option>
        </select>
      </div>
    </div>

    <!-- Loading -->
    <div v-if="loading" class="flex justify-center py-12">
      <div class="animate-spin h-8 w-8 border-4 border-blue-500 rounded-full border-t-transparent"></div>
    </div>

    <!-- Empty State -->
    <div v-else-if="requests.length === 0" class="bg-white rounded-lg shadow p-12 text-center">
      <h3 class="text-sm font-medium text-gray-900">No leave requests found</h3>
    </div>

    <!-- Table -->
    <div v-else class="bg-white rounded-lg shadow overflow-hidden">
      <table class="min-w-full divide-y divide-gray-200">
        <thead class="bg-gray-50">
          <tr>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Employee</th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Leave Type</th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Period</th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Days</th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Status</th>
            <th class="px-6 py-3 text-right text-xs font-medium text-gray-500 uppercase tracking-wider">Actions</th>
          </tr>
        </thead>
        <tbody class="bg-white divide-y divide-gray-200">
          <tr v-for="req in requests" :key="req.id" class="hover:bg-gray-50">
            <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-900">{{ req.employee?.user?.name || 'N/A' }}</td>
            <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-500">{{ req.leave_type?.name || '—' }}</td>
            <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-500">{{ formatDateRange(req.start_date, req.end_date) }}</td>
            <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-500">{{ req.total_days }}</td>
            <td class="px-6 py-4 whitespace-nowrap">
              <span :class="leaveStatusClass(req.status)" class="px-2 py-1 text-xs font-medium rounded-full">
                {{ formatStatus(req.status) }}
              </span>
            </td>
            <td class="px-6 py-4 whitespace-nowrap text-right text-sm space-x-2">
              <button v-if="canManage && req.status === 'pending'" @click="approveRequest(req)" :disabled="actionLoading === req.id" class="text-green-600 hover:text-green-800">Approve</button>
              <button v-if="canManage && req.status === 'pending'" @click="rejectRequest(req)" :disabled="actionLoading === req.id" class="text-red-600 hover:text-red-800">Reject</button>
              <button v-if="req.status === 'pending' || req.status === 'approved'" @click="confirmCancelRequest(req)" :disabled="actionLoading === req.id" class="text-gray-600 hover:text-gray-800">Cancel</button>
            </td>
          </tr>
        </tbody>
      </table>

      <!-- Pagination -->
      <div v-if="meta.last_page > 1" class="bg-white px-4 py-3 flex items-center justify-between border-t border-gray-200">
        <div class="text-sm text-gray-500">Page {{ meta.current_page }} of {{ meta.last_page }} ({{ meta.total }} total)</div>
        <div class="flex space-x-2">
          <button @click="changePage(meta.current_page - 1)" :disabled="meta.current_page <= 1" class="px-3 py-1 border rounded text-sm disabled:opacity-50 hover:bg-gray-50">Previous</button>
          <button @click="changePage(meta.current_page + 1)" :disabled="meta.current_page >= meta.last_page" class="px-3 py-1 border rounded text-sm disabled:opacity-50 hover:bg-gray-50">Next</button>
        </div>
      </div>
    </div>

    <!-- Create Leave Request Modal -->
    <div v-if="showCreateModal" class="fixed inset-0 z-50 flex items-center justify-center bg-black/50" @click.self="showCreateModal = false">
      <div class="bg-white rounded-lg shadow-xl w-full max-w-lg mx-4">
        <div class="px-6 py-4 border-b border-gray-200">
          <h3 class="text-lg font-semibold text-gray-800">Request Leave</h3>
        </div>
        <form @submit.prevent="submitLeaveRequest" class="p-6 space-y-4">
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Leave Type *</label>
            <select v-model="createForm.leave_type_id" required class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500">
              <option value="">Select Type</option>
              <option v-for="lt in activeLeaveTypes" :key="lt.id" :value="lt.id">{{ lt.name }} ({{ lt.default_days }} days)</option>
            </select>
          </div>
          <div class="grid grid-cols-2 gap-4">
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-1">Start Date *</label>
              <input v-model="createForm.start_date" type="date" required class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent" />
            </div>
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-1">End Date *</label>
              <input v-model="createForm.end_date" type="date" required class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent" />
            </div>
          </div>
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Reason *</label>
            <textarea v-model="createForm.reason" required rows="3" class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent"></textarea>
          </div>
          <div v-if="createError" class="text-red-600 text-sm">{{ createError }}</div>
          <div class="flex justify-end space-x-3 pt-4 border-t">
            <button type="button" @click="showCreateModal = false" class="px-4 py-2 text-gray-700 border border-gray-300 rounded-lg hover:bg-gray-50">Cancel</button>
            <button type="submit" :disabled="creating" class="px-4 py-2 bg-blue-600 text-white rounded-lg hover:bg-blue-700 disabled:opacity-50">
              {{ creating ? 'Submitting...' : 'Submit Request' }}
            </button>
          </div>
        </form>
      </div>
    </div>

    <!-- Cancel Confirmation Modal -->
    <div v-if="showCancelConfirm" class="fixed inset-0 z-50 flex items-center justify-center">
      <div class="absolute inset-0 bg-black/50" @click="showCancelConfirm = false"></div>
      <div class="relative bg-white rounded-xl p-6 w-full max-w-sm shadow-xl">
        <p class="text-gray-800 mb-4">Cancel this leave request?</p>
        <div class="flex justify-end gap-3">
          <button @click="showCancelConfirm = false" class="px-4 py-2 text-gray-700 hover:bg-gray-100 rounded-lg">No</button>
          <button @click="cancelRequest" class="px-4 py-2 bg-red-600 text-white rounded-lg hover:bg-red-700">Cancel Request</button>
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
import { formatDateRange } from '@/utils/formatters'
import { useToast } from '@/composables/useToast'

const auth = useAuthStore()
const toast = useToast()

const loading = ref(true)
const showCancelConfirm = ref(false)
const requestToCancel = ref(null)
const requests = ref([])
const leaveTypes = ref([])
const clinics = ref([])
const meta = ref({})
const filters = reactive({ search: '', status: '', clinic_id: '', leave_type_id: '', page: 1 })
const actionLoading = ref(null)

const showCreateModal = ref(false)
const creating = ref(false)
const createError = ref('')
const createForm = reactive({ leave_type_id: '', start_date: '', end_date: '', reason: '' })

let searchTimeout = null

const canManage = computed(() => auth.bypassesRbac || auth.hasPermission('manage_hr_leaves'))
const activeLeaveTypes = computed(() => leaveTypes.value.filter(lt => lt.is_active))

const debouncedSearch = () => {
  clearTimeout(searchTimeout)
  searchTimeout = setTimeout(() => { filters.page = 1; loadData() }, 300)
}

const loadLeaveTypes = async () => {
  try {
    const response = await hrService.getLeaveTypes({ per_page: 100 })
    leaveTypes.value = response.data || []
  } catch (err) {
    console.error('Failed to load leave types:', err)
  }
}

const loadData = async () => {
  loading.value = true
  try {
    const params = { page: filters.page, per_page: 15 }
    if (filters.search) params.search = filters.search
    if (filters.clinic_id) params.clinic_id = filters.clinic_id
    if (filters.status) params.status = filters.status
    if (filters.leave_type_id) params.leave_type_id = filters.leave_type_id
    const response = await hrService.getLeaveRequests(params)
    requests.value = response.data || []
    meta.value = response.meta || {}
  } catch (err) {
    console.error('Failed to load leave requests:', err)
  } finally {
    loading.value = false
  }
}

const changePage = (page) => { filters.page = page; loadData() }

const openCreateModal = () => {
  Object.assign(createForm, { leave_type_id: '', start_date: '', end_date: '', reason: '' })
  createError.value = ''
  showCreateModal.value = true
}

const submitLeaveRequest = async () => {
  creating.value = true
  createError.value = ''
  try {
    await hrService.createLeaveRequest(createForm)
    showCreateModal.value = false
    loadData()
  } catch (err) {
    createError.value = err.response?.data?.message || 'Failed to submit request'
  } finally {
    creating.value = false
  }
}

const approveRequest = async (req) => {
  actionLoading.value = req.id
  try {
    await hrService.approveLeave(req.id)
    loadData()
  } catch (err) {
    toast.error(err.response?.data?.message || 'Failed to approve')
  } finally {
    actionLoading.value = null
  }
}

const rejectRequest = async (req) => {
  const reason = prompt('Rejection reason:')
  if (!reason) return
  actionLoading.value = req.id
  try {
    await hrService.rejectLeave(req.id, { reviewer_notes: reason })
    loadData()
  } catch (err) {
    toast.error(err.response?.data?.message || 'Failed to reject')
  } finally {
    actionLoading.value = null
  }
}

const confirmCancelRequest = (req) => {
  requestToCancel.value = req
  showCancelConfirm.value = true
}

const cancelRequest = async () => {
  const req = requestToCancel.value
  showCancelConfirm.value = false
  actionLoading.value = req.id
  try {
    await hrService.cancelLeave(req.id)
    loadData()
  } catch (err) {
    toast.error(err.response?.data?.message || 'Failed to cancel')
  } finally {
    actionLoading.value = null
  }
}

const formatStatus = (status) => status?.replace(/_/g, ' ').replace(/\b\w/g, l => l.toUpperCase()) || '—'
const leaveStatusClass = (status) => {
  const c = { pending: 'bg-yellow-100 text-yellow-800', approved: 'bg-green-100 text-green-800', rejected: 'bg-red-100 text-red-800', cancelled: 'bg-gray-100 text-gray-800' }
  return c[status] || 'bg-gray-100 text-gray-800'
}

onMounted(async () => {
  loadLeaveTypes()
  loadData()
  try {
    const res = await clinicService.getClinics({ per_page: 100 })
    clinics.value = res.data?.data || res.data || []
  } catch { /* optional */ }
})
</script>
