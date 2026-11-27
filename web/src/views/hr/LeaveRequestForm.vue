<template>
  <div class="max-w-2xl mx-auto">
    <div class="mb-6">
      <h1 class="text-2xl font-bold text-gray-800">Request Leave</h1>
      <p class="text-gray-500 mt-1">Submit a new leave request</p>
    </div>

    <div v-if="loading" class="flex justify-center py-12">
      <div class="animate-spin h-8 w-8 border-4 border-blue-500 rounded-full border-t-transparent"></div>
    </div>

    <template v-else>
      <!-- Leave Balances -->
      <div v-if="balances.length > 0" class="grid grid-cols-1 md:grid-cols-3 gap-4 mb-6">
        <div v-for="bal in balances" :key="bal.id" class="bg-white rounded-lg shadow p-4">
          <p class="text-sm font-medium text-gray-700">{{ bal.leave_type?.name || 'Leave' }}</p>
          <div class="flex items-end space-x-2 mt-1">
            <span class="text-xl font-bold text-blue-600">{{ bal.total_days - bal.used_days - bal.pending_days }}</span>
            <span class="text-sm text-gray-500">/ {{ bal.total_days }}</span>
          </div>
          <div class="mt-2 w-full bg-gray-200 rounded-full h-1.5">
            <div class="bg-blue-600 rounded-full h-1.5" :style="{ width: `${Math.min(100, ((bal.used_days + bal.pending_days) / bal.total_days) * 100)}%` }"></div>
          </div>
        </div>
      </div>

      <!-- Success Message -->
      <div v-if="submitted" class="bg-green-50 border border-green-200 rounded-lg p-6 text-center">
        <svg class="mx-auto h-12 w-12 text-green-500 mb-3" fill="none" viewBox="0 0 24 24" stroke="currentColor">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z" />
        </svg>
        <h3 class="text-lg font-semibold text-green-800">Leave Request Submitted</h3>
        <p class="text-green-600 mt-1">Your leave request has been submitted for approval.</p>
        <div class="flex justify-center space-x-3 mt-4">
          <button @click="resetForm" class="px-4 py-2 bg-green-600 text-white rounded-lg hover:bg-green-700 text-sm">
            Submit Another
          </button>
          <router-link to="/hr/leave/my" class="px-4 py-2 border border-gray-300 text-gray-700 rounded-lg hover:bg-gray-50 text-sm">
            View My Leaves
          </router-link>
        </div>
      </div>

      <!-- Form -->
      <form v-else @submit.prevent="submitRequest" class="bg-white rounded-lg shadow p-6 space-y-5">
        <!-- Leave Type -->
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-1">Leave Type <span class="text-red-500">*</span></label>
          <select v-model="form.leave_type_id" required
            class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-blue-500">
            <option value="">Select leave type</option>
            <option v-for="lt in leaveTypes" :key="lt.id" :value="lt.id">
              {{ lt.name }} ({{ getBalanceForType(lt.id) }} days remaining)
            </option>
          </select>
        </div>

        <!-- Date Range -->
        <div class="grid grid-cols-2 gap-4">
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Start Date <span class="text-red-500">*</span></label>
            <input v-model="form.start_date" type="date" required :min="todayStr"
              class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-blue-500" />
          </div>
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">End Date <span class="text-red-500">*</span></label>
            <input v-model="form.end_date" type="date" required :min="form.start_date || todayStr"
              class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-blue-500" />
          </div>
        </div>

        <!-- Half Day -->
        <div class="flex items-center space-x-4">
          <label class="flex items-center space-x-2">
            <input v-model="form.is_half_day" type="checkbox" class="rounded border-gray-300 text-blue-600 focus:ring-blue-500" />
            <span class="text-sm text-gray-700">Half day</span>
          </label>
          <select v-if="form.is_half_day" v-model="form.half_day_period"
            class="px-3 py-1.5 text-sm border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500">
            <option value="am">Morning (AM)</option>
            <option value="pm">Afternoon (PM)</option>
          </select>
        </div>

        <!-- Reason -->
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-1">Reason <span class="text-red-500">*</span></label>
          <textarea v-model="form.reason" required rows="3" maxlength="1000" placeholder="Please provide a reason for your leave..."
            class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-blue-500"></textarea>
          <p class="text-xs text-gray-400 mt-1">{{ form.reason.length }}/1000</p>
        </div>

        <!-- Error -->
        <div v-if="formError" class="bg-red-50 border border-red-200 rounded-lg p-3">
          <p class="text-red-600 text-sm">{{ formError }}</p>
        </div>

        <!-- Actions -->
        <div class="flex justify-end space-x-3 pt-4 border-t">
          <router-link to="/hr/leave/my"
            class="px-4 py-2 text-gray-700 border border-gray-300 rounded-lg hover:bg-gray-50">
            Cancel
          </router-link>
          <button type="submit" :disabled="saving"
            class="px-6 py-2 bg-blue-600 text-white rounded-lg hover:bg-blue-700 disabled:opacity-50">
            {{ saving ? 'Submitting...' : 'Submit Request' }}
          </button>
        </div>
      </form>
    </template>
  </div>
</template>

<script setup>
import { ref, reactive, onMounted } from 'vue'
import hrService from '@/services/hr'

const loading = ref(true)
const saving = ref(false)
const submitted = ref(false)
const formError = ref('')
const leaveTypes = ref([])
const balances = ref([])
const employeeId = ref(null)

const todayStr = new Date().toISOString().split('T')[0]

const form = reactive({
  leave_type_id: '',
  start_date: '',
  end_date: '',
  is_half_day: false,
  half_day_period: 'am',
  reason: '',
})

const getBalanceForType = (typeId) => {
  const bal = balances.value.find(b => b.leave_type_id === typeId)
  if (!bal) return '?'
  return bal.total_days - bal.used_days - bal.pending_days
}

const loadData = async () => {
  loading.value = true
  try {
    // Get employee status to find our employee ID
    const statusRes = await hrService.getMyAttendanceStatus()
    employeeId.value = statusRes.data?.employee_id

    // Load leave types
    const typesRes = await hrService.getLeaveTypes({ per_page: 100, is_active: true })
    leaveTypes.value = typesRes.data || []

    // Load balances if we have employee ID (backend auto-initializes if empty)
    if (employeeId.value) {
      const balRes = await hrService.getLeaveBalances(employeeId.value)
      balances.value = balRes.data || []
    }
  } catch (err) {
    console.error('Failed to load data:', err)
  } finally {
    loading.value = false
  }
}

const submitRequest = async () => {
  saving.value = true
  formError.value = ''
  try {
    const data = {
      employee_id: employeeId.value,
      leave_type_id: form.leave_type_id,
      start_date: form.start_date,
      end_date: form.end_date,
      is_half_day: form.is_half_day,
      reason: form.reason,
    }
    if (form.is_half_day) {
      data.half_day_period = form.half_day_period
    }
    await hrService.createLeaveRequest(data)
    submitted.value = true
  } catch (err) {
    formError.value = err.response?.data?.message || Object.values(err.response?.data?.errors || {}).flat().join(', ') || 'Failed to submit request'
  } finally {
    saving.value = false
  }
}

const resetForm = () => {
  submitted.value = false
  form.leave_type_id = ''
  form.start_date = ''
  form.end_date = ''
  form.is_half_day = false
  form.half_day_period = 'am'
  form.reason = ''
  loadData()
}

onMounted(loadData)
</script>
