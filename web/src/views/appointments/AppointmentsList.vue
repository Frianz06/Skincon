<template>
  <div>
    <div class="mb-8">
      <div class="flex items-center justify-between">
        <div>
          <h1 class="text-3xl font-bold text-gray-900">Service Appointments</h1>
          <p class="mt-2 text-sm text-gray-600">Manage patient service bookings</p>
        </div>
      </div>
    </div>

    <!-- Statistics Cards -->
    <div class="grid grid-cols-1 md:grid-cols-4 gap-4 mb-6">
      <div class="bg-yellow-50 border border-yellow-200 rounded-xl p-4">
        <div class="flex items-center gap-3">
          <div class="w-10 h-10 bg-yellow-100 rounded-lg flex items-center justify-center">
            <svg class="w-5 h-5 text-yellow-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8v4l3 3m6-3a9 9 0 11-18 0 9 9 0 0118 0z" />
            </svg>
          </div>
          <div>
            <p class="text-2xl font-bold text-yellow-700">{{ stats.pending }}</p>
            <p class="text-sm text-yellow-600">Pending</p>
          </div>
        </div>
      </div>
      <div class="bg-blue-50 border border-blue-200 rounded-xl p-4">
        <div class="flex items-center gap-3">
          <div class="w-10 h-10 bg-blue-100 rounded-lg flex items-center justify-center">
            <svg class="w-5 h-5 text-blue-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z" />
            </svg>
          </div>
          <div>
            <p class="text-2xl font-bold text-blue-700">{{ stats.confirmed }}</p>
            <p class="text-sm text-blue-600">Confirmed</p>
          </div>
        </div>
      </div>
      <div class="bg-green-50 border border-green-200 rounded-xl p-4">
        <div class="flex items-center gap-3">
          <div class="w-10 h-10 bg-green-100 rounded-lg flex items-center justify-center">
            <svg class="w-5 h-5 text-green-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M8 7V3m8 4V3m-9 8h10M5 21h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v12a2 2 0 002 2z" />
            </svg>
          </div>
          <div>
            <p class="text-2xl font-bold text-green-700">{{ stats.today }}</p>
            <p class="text-sm text-green-600">Today</p>
          </div>
        </div>
      </div>
      <div class="bg-purple-50 border border-purple-200 rounded-xl p-4">
        <div class="flex items-center gap-3">
          <div class="w-10 h-10 bg-purple-100 rounded-lg flex items-center justify-center">
            <svg class="w-5 h-5 text-purple-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7" />
            </svg>
          </div>
          <div>
            <p class="text-2xl font-bold text-purple-700">{{ stats.completed_this_week }}</p>
            <p class="text-sm text-purple-600">This Week</p>
          </div>
        </div>
      </div>
    </div>

    <!-- Filters -->
    <div class="bg-white border border-gray-200 rounded-xl p-4 mb-6">
      <div class="flex flex-wrap gap-4">
        <div class="flex-1 min-w-[200px]">
          <input
            v-model="filters.search"
            @input="debouncedSearch"
            type="text"
            placeholder="Search by patient name or appointment #..."
            class="w-full px-4 py-2.5 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500"
          />
        </div>
        <select
          v-model="filters.status"
          @change="fetchAppointments"
          class="px-4 py-2.5 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500"
        >
          <option value="all">All Statuses</option>
          <option value="pending">Pending</option>
          <option value="confirmed">Confirmed</option>
          <option value="in_progress">In Progress</option>
          <option value="completed">Completed</option>
          <option value="cancelled">Cancelled</option>
          <option value="no_show">No Show</option>
        </select>
        <input
          v-model="filters.date_from"
          @change="fetchAppointments"
          type="date"
          class="px-4 py-2.5 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500"
        />
        <input
          v-model="filters.date_to"
          @change="fetchAppointments"
          type="date"
          class="px-4 py-2.5 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500"
        />
      </div>
    </div>

    <!-- Appointments Table -->
    <div class="bg-white border border-gray-200 rounded-xl shadow-sm overflow-hidden">
      <div v-if="loading" class="flex justify-center items-center py-12">
        <div class="animate-spin rounded-full h-8 w-8 border-b-2 border-blue-600"></div>
      </div>

      <div v-else-if="appointments.length === 0" class="text-center py-12">
        <svg class="mx-auto h-12 w-12 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M8 7V3m8 4V3m-9 8h10M5 21h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v12a2 2 0 002 2z" />
        </svg>
        <h3 class="mt-2 text-sm font-semibold text-gray-900">No appointments</h3>
        <p class="mt-1 text-sm text-gray-500">No appointments found matching your filters.</p>
      </div>

      <table v-else class="min-w-full divide-y divide-gray-200">
        <thead class="bg-gray-50">
          <tr>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Appointment</th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Patient</th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Service</th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Date & Time</th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Status</th>
            <th class="px-6 py-3 text-right text-xs font-medium text-gray-500 uppercase tracking-wider">Actions</th>
          </tr>
        </thead>
        <tbody class="bg-white divide-y divide-gray-200">
          <tr v-for="appointment in appointments" :key="appointment.id" class="hover:bg-gray-50">
            <td class="px-6 py-4 whitespace-nowrap">
              <div class="text-sm font-medium text-gray-900">{{ appointment.appointment_number }}</div>
              <div class="text-xs text-gray-500">₱{{ parseFloat(appointment.total_amount).toFixed(2) }}</div>
            </td>
            <td class="px-6 py-4 whitespace-nowrap">
              <div class="flex items-center">
                <div class="flex-shrink-0 h-10 w-10 bg-gray-100 rounded-full flex items-center justify-center">
                  <span class="text-sm font-medium text-gray-600">{{ getInitials(appointment.patient?.name) }}</span>
                </div>
                <div class="ml-4">
                  <div class="text-sm font-medium text-gray-900">{{ appointment.patient?.name }}</div>
                  <div class="text-sm text-gray-500">{{ appointment.patient?.email }}</div>
                </div>
              </div>
            </td>
            <td class="px-6 py-4 whitespace-nowrap">
              <div class="text-sm text-gray-900">{{ appointment.service?.name }}</div>
              <div class="text-xs text-gray-500">{{ appointment.service?.duration_minutes }} mins</div>
            </td>
            <td class="px-6 py-4 whitespace-nowrap">
              <div class="text-sm text-gray-900">{{ formatDate(appointment.appointment_date) }}</div>
              <div class="text-sm text-gray-500">{{ formatTime(appointment.appointment_time) }}</div>
            </td>
            <td class="px-6 py-4 whitespace-nowrap">
              <span :class="getStatusClass(appointment.status)" class="inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-medium">
                {{ formatStatus(appointment.status) }}
              </span>
            </td>
            <td class="px-6 py-4 whitespace-nowrap text-right text-sm font-medium">
              <div class="flex items-center justify-end gap-2">
                <!-- Confirm Button -->
                <button
                  v-if="appointment.status === 'pending'"
                  @click="requestConfirmAction(() => confirmAppointment(appointment), 'Confirm this appointment?')"
                  class="text-green-600 hover:text-green-900 p-1"
                  title="Confirm"
                >
                  <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7" />
                  </svg>
                </button>
                <!-- Reject Button -->
                <button
                  v-if="appointment.status === 'pending'"
                  @click="openRejectModal(appointment)"
                  class="text-red-600 hover:text-red-900 p-1"
                  title="Reject"
                >
                  <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12" />
                  </svg>
                </button>
                <!-- Complete Button -->
                <button
                  v-if="appointment.status === 'confirmed' || appointment.status === 'in_progress'"
                  @click="requestConfirmAction(() => completeAppointment(appointment), 'Mark this appointment as completed?')"
                  class="text-blue-600 hover:text-blue-900 p-1"
                  title="Complete"
                >
                  <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z" />
                  </svg>
                </button>
                <!-- No Show Button -->
                <button
                  v-if="appointment.status === 'confirmed'"
                  @click="requestConfirmAction(() => markNoShow(appointment), 'Mark this appointment as no-show?')"
                  class="text-gray-600 hover:text-gray-900 p-1"
                  title="No Show"
                >
                  <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M18.364 18.364A9 9 0 005.636 5.636m12.728 12.728A9 9 0 015.636 5.636m12.728 12.728L5.636 5.636" />
                  </svg>
                </button>
                <!-- View Details -->
                <router-link
                  :to="`/appointments/${appointment.id}`"
                  class="text-gray-600 hover:text-gray-900 p-1"
                  title="View Details"
                >
                  <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 12a3 3 0 11-6 0 3 3 0 016 0z" />
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M2.458 12C3.732 7.943 7.523 5 12 5c4.478 0 8.268 2.943 9.542 7-1.274 4.057-5.064 7-9.542 7-4.477 0-8.268-2.943-9.542-7z" />
                  </svg>
                </router-link>
              </div>
            </td>
          </tr>
        </tbody>
      </table>

      <!-- Pagination -->
      <div v-if="meta.total > 0" class="px-6 py-4 border-t border-gray-200 flex items-center justify-between">
        <div class="text-sm text-gray-700">
          Showing {{ meta.from }} to {{ meta.to }} of {{ meta.total }} appointments
        </div>
        <div class="flex gap-2">
          <button
            @click="changePage(meta.current_page - 1)"
            :disabled="meta.current_page === 1"
            class="px-4 py-2 border border-gray-300 rounded-lg text-sm font-medium text-gray-700 bg-white hover:bg-gray-50 disabled:opacity-50 disabled:cursor-not-allowed"
          >
            Previous
          </button>
          <button
            @click="changePage(meta.current_page + 1)"
            :disabled="meta.current_page === meta.last_page"
            class="px-4 py-2 border border-gray-300 rounded-lg text-sm font-medium text-gray-700 bg-white hover:bg-gray-50 disabled:opacity-50 disabled:cursor-not-allowed"
          >
            Next
          </button>
        </div>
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
      <div class="relative bg-white rounded-xl shadow-xl max-w-md w-full mx-4 p-6">
        <h3 class="text-lg font-semibold text-gray-900 mb-4">Reject Appointment</h3>
        <p class="text-sm text-gray-600 mb-4">
          Are you sure you want to reject this appointment? The patient will be notified.
        </p>
        <div class="mb-4">
          <label class="block text-sm font-medium text-gray-700 mb-2">Reason *</label>
          <div class="space-y-2 mb-3">
            <label
              v-for="option in rejectReasonOptions"
              :key="option"
              class="flex items-start gap-2 p-2 rounded-lg border cursor-pointer transition"
              :class="selectedRejectReason === option ? 'border-red-400 bg-red-50' : 'border-gray-200 hover:bg-gray-50'"
            >
              <input type="radio" :value="option" v-model="selectedRejectReason" class="mt-0.5 text-red-600 focus:ring-red-500" />
              <span class="text-sm text-gray-700">{{ option }}</span>
            </label>
          </div>
          <textarea
            v-if="selectedRejectReason === 'Other (specify below)'"
            v-model="rejectReason"
            rows="3"
            placeholder="Please provide a reason for rejection..."
            class="w-full px-4 py-2 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500"
          ></textarea>
        </div>
        <div class="flex justify-end gap-3">
          <button
            @click="showRejectModal = false"
            class="px-4 py-2 text-gray-700 hover:bg-gray-100 rounded-lg"
          >
            Cancel
          </button>
          <button
            @click="rejectAppointment"
            :disabled="!finalRejectReason"
            class="px-4 py-2 bg-red-600 text-white rounded-lg hover:bg-red-700 disabled:opacity-50"
          >
            Reject
          </button>
        </div>
      </div>
    </div>

  </div>
</template>

<script setup>
import { ref, computed, onMounted } from 'vue'
import { appointmentService } from '@/services/appointment'
import { useToast } from '@/composables/useToast'

const toast = useToast()
const { success: showSuccessToast } = toast

// State
const loading = ref(true)
const appointments = ref([])
const meta = ref({})
const stats = ref({
  pending: 0,
  confirmed: 0,
  today: 0,
  completed_this_week: 0
})

const filters = ref({
  search: '',
  status: 'all',
  date_from: '',
  date_to: ''
})
const showConfirmAction = ref(false)
const pendingAction = ref(null)
const pendingActionMessage = ref('')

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

const showRejectModal = ref(false)
const selectedAppointment = ref(null)
const rejectReason = ref('')
const selectedRejectReason = ref('')
const rejectReasonOptions = [
  'Fully booked at the selected time',
  'Dermatologist unavailable on this date',
  'Service temporarily unavailable',
  'Duplicate booking',
  'Payment not received',
  'Other (specify below)',
]
const finalRejectReason = computed(() => {
  if (selectedRejectReason.value === 'Other (specify below)') return rejectReason.value.trim()
  return selectedRejectReason.value
})

let searchTimeout = null

// Fetch appointments
async function fetchAppointments(page = 1) {
  loading.value = true
  try {
    const params = {
      page,
      per_page: 15,
      ...filters.value
    }
    
    const response = await appointmentService.getAppointments(params)
    if (response.data.success) {
      appointments.value = response.data.data
      meta.value = response.data.meta
    }
  } catch (error) {
    console.error('Failed to fetch appointments:', error)
  } finally {
    loading.value = false
  }
}

// Fetch statistics
async function fetchStatistics() {
  try {
    const response = await appointmentService.getStatistics()
    if (response.data.success) {
      stats.value = response.data.data
    }
  } catch (error) {
    console.error('Failed to fetch statistics:', error)
  }
}

// Debounced search
function debouncedSearch() {
  clearTimeout(searchTimeout)
  searchTimeout = setTimeout(() => {
    fetchAppointments()
  }, 300)
}

// Change page
function changePage(page) {
  fetchAppointments(page)
}

// Confirm appointment
async function confirmAppointment(appointment) {
  try {
    await appointmentService.confirm(appointment.id)
    showSuccessToast('Appointment confirmed')
    fetchAppointments(meta.value.current_page)
    fetchStatistics()
  } catch (error) {
    console.error('Failed to confirm:', error)
  }
}

// Open reject modal
function openRejectModal(appointment) {
  selectedAppointment.value = appointment
  rejectReason.value = ''
  selectedRejectReason.value = ''
  showRejectModal.value = true
}

// Reject appointment
async function rejectAppointment() {
  if (!finalRejectReason.value) return

  try {
    await appointmentService.reject(selectedAppointment.value.id, finalRejectReason.value)
    showRejectModal.value = false
    showSuccessToast('Appointment rejected')
    fetchAppointments(meta.value.current_page)
    fetchStatistics()
  } catch (error) {
    console.error('Failed to reject:', error)
  }
}

// Complete appointment
async function completeAppointment(appointment) {
  try {
    await appointmentService.complete(appointment.id)
    showSuccessToast('Appointment completed')
    fetchAppointments(meta.value.current_page)
    fetchStatistics()
  } catch (error) {
    console.error('Failed to complete:', error)
  }
}

// Mark as no-show
async function markNoShow(appointment) {
  try {
    await appointmentService.noShow(appointment.id)
    showSuccessToast('Marked as no-show')
    fetchAppointments(meta.value.current_page)
    fetchStatistics()
  } catch (error) {
    console.error('Failed to mark no-show:', error)
  }
}

// Helpers
function getInitials(name) {
  if (!name) return '?'
  return name.split(' ').map(n => n[0]).join('').toUpperCase().substring(0, 2)
}

function formatDate(dateStr) {
  return new Date(dateStr).toLocaleDateString('en-US', {
    month: 'short',
    day: 'numeric',
    year: 'numeric'
  })
}

function formatTime(timeStr) {
  if (!timeStr) return ''
  const [hours, minutes] = timeStr.split(':')
  const date = new Date()
  date.setHours(parseInt(hours), parseInt(minutes))
  return date.toLocaleTimeString('en-US', { hour: 'numeric', minute: '2-digit' })
}

function formatStatus(status) {
  const map = {
    pending: 'Pending',
    confirmed: 'Confirmed',
    in_progress: 'In Progress',
    completed: 'Completed',
    cancelled: 'Cancelled',
    no_show: 'No Show'
  }
  return map[status] || status
}

function getStatusClass(status) {
  const classes = {
    pending: 'bg-yellow-100 text-yellow-800',
    confirmed: 'bg-blue-100 text-blue-800',
    in_progress: 'bg-purple-100 text-purple-800',
    completed: 'bg-green-100 text-green-800',
    cancelled: 'bg-red-100 text-red-800',
    no_show: 'bg-gray-100 text-gray-800'
  }
  return classes[status] || 'bg-gray-100 text-gray-800'
}


onMounted(() => {
  fetchAppointments()
  fetchStatistics()
})
</script>
