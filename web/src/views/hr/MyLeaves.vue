<template>
  <div class="max-w-5xl mx-auto">
    <div class="flex justify-between items-center mb-6">
      <div>
        <h1 class="text-2xl font-bold text-gray-800">My Leaves</h1>
        <p class="text-gray-500 mt-1">Your leave balances and request history</p>
      </div>
      <router-link to="/hr/leave/request"
        class="bg-blue-600 text-white px-4 py-2 rounded-lg hover:bg-blue-700 text-sm">
        + Request Leave
      </router-link>
    </div>

    <div v-if="loading" class="flex justify-center py-12">
      <div class="animate-spin h-8 w-8 border-4 border-blue-500 rounded-full border-t-transparent"></div>
    </div>

    <template v-else>
      <!-- Leave Balances -->
      <div v-if="balances.length > 0" class="grid grid-cols-1 md:grid-cols-3 lg:grid-cols-4 gap-4 mb-6">
        <div v-for="bal in balances" :key="bal.id" class="bg-white rounded-lg shadow p-4">
          <div class="flex justify-between items-start">
            <p class="text-sm font-medium text-gray-700">{{ bal.leave_type?.name || 'Leave' }}</p>
            <span class="text-xs text-gray-400">{{ bal.year }}</span>
          </div>
          <div class="mt-2">
            <div class="flex items-end space-x-1">
              <span class="text-3xl font-bold text-blue-600">{{ remaining(bal) }}</span>
              <span class="text-sm text-gray-500 pb-1">/ {{ bal.total_days }}</span>
            </div>
            <p class="text-xs text-gray-500 mt-1">remaining days</p>
          </div>
          <div class="mt-3 w-full bg-gray-200 rounded-full h-2">
            <div class="bg-blue-600 rounded-full h-2 transition-all" :style="{ width: `${usedPercent(bal)}%` }"></div>
          </div>
          <div class="flex justify-between text-xs text-gray-500 mt-1">
            <span>{{ bal.used_days }} used</span>
            <span>{{ bal.pending_days }} pending</span>
          </div>
        </div>
      </div>

      <div v-else class="bg-yellow-50 border border-yellow-200 rounded-lg p-4 mb-6 text-sm text-yellow-700">
        No leave balances found. Your HR admin may need to initialize your leave balances.
      </div>

      <!-- Filter -->
      <div class="bg-white rounded-lg shadow p-4 mb-6">
        <div class="flex flex-wrap gap-4">
          <select v-model="statusFilter" @change="loadRequests"
            class="px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 text-sm">
            <option value="">All Status</option>
            <option value="pending">Pending</option>
            <option value="approved">Approved</option>
            <option value="rejected">Rejected</option>
            <option value="cancelled">Cancelled</option>
          </select>
        </div>
      </div>

      <!-- Requests Table -->
      <div class="bg-white rounded-lg shadow overflow-hidden">
        <table class="min-w-full divide-y divide-gray-200">
          <thead class="bg-gray-50">
            <tr>
              <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Leave Type</th>
              <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Period</th>
              <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Days</th>
              <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Status</th>
              <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Reviewed By</th>
              <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Actions</th>
            </tr>
          </thead>
          <tbody class="bg-white divide-y divide-gray-200">
            <tr v-for="req in requests" :key="req.id" class="hover:bg-gray-50">
              <td class="px-6 py-4 text-sm text-gray-900">{{ req.leave_type?.name || '—' }}</td>
              <td class="px-6 py-4 text-sm text-gray-700">
                {{ req.start_date }} to {{ req.end_date }}
                <span v-if="req.is_half_day" class="text-xs text-gray-400 ml-1">({{ req.half_day_period?.toUpperCase() }} half)</span>
              </td>
              <td class="px-6 py-4 text-sm text-gray-700">{{ req.total_days }}</td>
              <td class="px-6 py-4">
                <span :class="statusClass(req.status)" class="px-2 py-1 text-xs font-medium rounded-full">
                  {{ formatStatus(req.status) }}
                </span>
              </td>
              <td class="px-6 py-4 text-sm text-gray-700">{{ req.reviewer?.name || '—' }}</td>
              <td class="px-6 py-4">
                <button v-if="req.status === 'pending'" @click="confirmCancelRequest(req)"
                  :disabled="actionLoading === req.id"
                  class="text-red-600 hover:text-red-800 text-sm font-medium disabled:opacity-50">
                  {{ actionLoading === req.id ? 'Cancelling...' : 'Cancel' }}
                </button>
              </td>
            </tr>
            <tr v-if="requests.length === 0">
              <td colspan="6" class="px-6 py-12 text-center text-gray-500">
                No leave requests found.
                <router-link to="/hr/leave/request" class="text-blue-600 hover:underline ml-1">Submit your first request</router-link>
              </td>
            </tr>
          </tbody>
        </table>
      </div>
    </template>

    <!-- Cancel Confirmation Modal -->
    <div v-if="showCancelConfirm" class="fixed inset-0 z-50 flex items-center justify-center">
      <div class="absolute inset-0 bg-black/50" @click="showCancelConfirm = false"></div>
      <div class="relative bg-white rounded-xl p-6 w-full max-w-sm shadow-xl">
        <p class="text-gray-800 mb-4">Are you sure you want to cancel this leave request?</p>
        <div class="flex justify-end gap-3">
          <button @click="showCancelConfirm = false" class="px-4 py-2 text-gray-700 hover:bg-gray-100 rounded-lg">No</button>
          <button @click="cancelRequest" class="px-4 py-2 bg-red-600 text-white rounded-lg hover:bg-red-700">Cancel Request</button>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import hrService from '@/services/hr'
import { useToast } from '@/composables/useToast'

const toast = useToast()
const loading = ref(true)
const balances = ref([])
const requests = ref([])
const statusFilter = ref('')
const actionLoading = ref(null)
const showCancelConfirm = ref(false)
const requestToCancel = ref(null)

const remaining = (bal) => bal.total_days - bal.used_days - bal.pending_days
const usedPercent = (bal) => Math.min(100, ((bal.used_days + bal.pending_days) / bal.total_days) * 100)
const formatStatus = (s) => s?.replace(/_/g, ' ').replace(/\b\w/g, l => l.toUpperCase()) || '—'

const statusClass = (s) => ({
  pending: 'bg-yellow-100 text-yellow-800',
  approved: 'bg-green-100 text-green-800',
  rejected: 'bg-red-100 text-red-800',
  cancelled: 'bg-gray-100 text-gray-800',
}[s] || 'bg-gray-100 text-gray-800')

const loadRequests = async () => {
  try {
    const params = {}
    if (statusFilter.value) params.status = statusFilter.value
    const res = await hrService.getMyLeaves(params)
    // The API returns data grouped or as a flat list
    if (Array.isArray(res.data)) {
      requests.value = res.data
    } else {
      // If grouped by status, flatten
      const all = []
      for (const group of Object.values(res.data || {})) {
        if (Array.isArray(group)) all.push(...group)
      }
      requests.value = all.sort((a, b) => new Date(b.created_at) - new Date(a.created_at))
    }
  } catch (err) {
    console.error('Failed to load leave requests:', err)
  }
}

const loadBalances = async () => {
  try {
    // Get employee ID via attendance status
    const statusRes = await hrService.getMyAttendanceStatus()
    const empId = statusRes.data?.employee_id
    if (empId) {
      const res = await hrService.getLeaveBalances(empId)
      balances.value = res.data || []
    }
  } catch (err) {
    console.error('Failed to load balances:', err)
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
    await Promise.all([loadRequests(), loadBalances()])
  } catch (err) {
    toast.error(err.response?.data?.message || 'Failed to cancel request')
  } finally {
    actionLoading.value = null
  }
}

onMounted(async () => {
  await Promise.all([loadBalances(), loadRequests()])
  loading.value = false
})
</script>
