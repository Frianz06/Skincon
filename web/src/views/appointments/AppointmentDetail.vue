<template>
  <div>
    <!-- Back Button -->
    <div class="mb-6">
      <router-link to="/appointments" class="inline-flex items-center text-gray-600 hover:text-gray-900">
        <svg class="h-5 w-5 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 19l-7-7 7-7" />
        </svg>
        Back to Appointments
      </router-link>
    </div>

    <!-- Loading State -->
    <div v-if="loading" class="flex justify-center items-center py-12">
      <div class="animate-spin rounded-full h-8 w-8 border-b-2 border-blue-600"></div>
    </div>

    <!-- Error State -->
    <div v-else-if="error" class="bg-red-50 border border-red-200 rounded-xl p-6 text-center">
      <p class="text-red-600">{{ error }}</p>
    </div>

    <template v-else-if="appointment">
      <!-- Header -->
      <div class="bg-white border border-gray-200 rounded-xl shadow-sm p-6 mb-6">
        <div class="flex items-start justify-between">
          <div>
            <div class="flex items-center gap-3 mb-2">
              <h1 class="text-2xl font-bold text-gray-900">{{ appointment.appointment_number }}</h1>
              <span :class="getStatusClass(appointment.status)" class="inline-flex items-center px-3 py-1 rounded-full text-sm font-medium">
                {{ formatStatus(appointment.status) }}
              </span>
            </div>
            <p class="text-gray-500">Created {{ formatDateTime(appointment.created_at) }}</p>
          </div>
          <div class="flex gap-2">
            <button
              v-if="appointment.status === 'pending'"
              @click="confirmAppointment"
              :disabled="actionLoading"
              class="px-4 py-2 bg-green-600 text-white rounded-lg hover:bg-green-700 disabled:opacity-50"
            >
              Confirm
            </button>
            <button
              v-if="appointment.status === 'pending'"
              @click="showRejectModal = true"
              :disabled="actionLoading"
              class="px-4 py-2 bg-red-600 text-white rounded-lg hover:bg-red-700 disabled:opacity-50"
            >
              Reject
            </button>
            <button
              v-if="appointment.status === 'confirmed' || appointment.status === 'in_progress'"
              @click="requestConfirmAction(completeAppointment, 'Mark as completed?')"
              :disabled="actionLoading"
              class="px-4 py-2 bg-blue-600 text-white rounded-lg hover:bg-blue-700 disabled:opacity-50"
            >
              Complete
            </button>
            <button
              v-if="appointment.status === 'confirmed'"
              @click="requestConfirmAction(markNoShow, 'Mark as no-show?')"
              :disabled="actionLoading"
              class="px-4 py-2 bg-gray-600 text-white rounded-lg hover:bg-gray-700 disabled:opacity-50"
            >
              No Show
            </button>
          </div>
        </div>
      </div>

      <div class="grid grid-cols-1 lg:grid-cols-2 gap-6">
        <!-- Service & Schedule -->
        <div class="bg-white border border-gray-200 rounded-xl shadow-sm p-6">
          <h2 class="text-lg font-semibold text-gray-900 mb-4">Service Details</h2>
          <div class="space-y-4">
            <div class="flex items-start gap-4">
              <div class="w-16 h-16 bg-pink-100 rounded-xl flex items-center justify-center flex-shrink-0">
                <svg class="w-8 h-8 text-pink-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 11H5m14 0a2 2 0 012 2v6a2 2 0 01-2 2H5a2 2 0 01-2-2v-6a2 2 0 012-2m14 0V9a2 2 0 00-2-2M5 11V9a2 2 0 012-2m0 0V5a2 2 0 012-2h6a2 2 0 012 2v2M7 7h10" />
                </svg>
              </div>
              <div>
                <h3 class="font-medium text-gray-900">{{ appointment.service?.name }}</h3>
                <p class="text-sm text-gray-500">{{ appointment.service?.category }}</p>
                <p class="text-sm text-gray-500">Duration: {{ appointment.service?.duration_minutes }} minutes</p>
              </div>
            </div>
            
            <div class="border-t border-gray-200 pt-4">
              <div class="grid grid-cols-2 gap-4">
                <div>
                  <p class="text-sm text-gray-500">Date</p>
                  <p class="font-medium text-gray-900">{{ formatDate(appointment.appointment_date) }}</p>
                </div>
                <div>
                  <p class="text-sm text-gray-500">Time</p>
                  <p class="font-medium text-gray-900">{{ formatTime(appointment.appointment_time) }}</p>
                </div>
              </div>
            </div>

            <div class="border-t border-gray-200 pt-4">
              <div class="flex justify-between items-center">
                <span class="text-gray-500">Service Price</span>
                <span class="font-semibold text-gray-900">₱{{ parseFloat(appointment.service_price).toFixed(2) }}</span>
              </div>
              <div class="flex justify-between items-center mt-2">
                <span class="text-gray-500">Total Amount</span>
                <span class="font-bold text-lg text-green-600">₱{{ parseFloat(appointment.total_amount).toFixed(2) }}</span>
              </div>
            </div>
          </div>
        </div>

        <!-- Patient Info -->
        <div class="bg-white border border-gray-200 rounded-xl shadow-sm p-6">
          <h2 class="text-lg font-semibold text-gray-900 mb-4">Patient Information</h2>
          <div class="flex items-center gap-4 mb-4">
            <div class="w-14 h-14 bg-blue-100 rounded-full flex items-center justify-center">
              <span class="text-xl font-bold text-blue-600">{{ getInitials(appointment.patient?.name) }}</span>
            </div>
            <div>
              <h3 class="font-medium text-gray-900">{{ appointment.patient?.name }}</h3>
              <p class="text-sm text-gray-500">{{ appointment.patient?.email }}</p>
            </div>
          </div>

          <div v-if="appointment.patient_notes" class="mt-4 p-4 bg-gray-50 rounded-lg">
            <p class="text-sm font-medium text-gray-700 mb-1">Patient Notes</p>
            <p class="text-gray-600">{{ appointment.patient_notes }}</p>
          </div>
        </div>

        <!-- Assigned Dermatologist -->
        <div class="bg-white border border-gray-200 rounded-xl shadow-sm p-6">
          <div class="flex items-center justify-between mb-4">
            <h2 class="text-lg font-semibold text-gray-900">Assigned Dermatologist</h2>
            <button
              v-if="!['completed', 'cancelled'].includes(appointment.status)"
              @click="openAssignDoctorModal"
              class="text-sm text-blue-600 hover:text-blue-800 font-medium"
            >
              {{ appointment.dermatologist ? 'Change' : 'Assign' }}
            </button>
          </div>
          <div v-if="appointment.dermatologist" class="flex items-center gap-4">
            <div class="w-12 h-12 bg-purple-100 rounded-full flex items-center justify-center">
              <span class="text-lg font-bold text-purple-600">{{ getInitials(appointment.dermatologist.name) }}</span>
            </div>
            <div>
              <h3 class="font-medium text-gray-900">{{ appointment.dermatologist.name }}</h3>
              <p class="text-sm text-gray-500">{{ appointment.dermatologist.email }}</p>
            </div>
          </div>
          <p v-else class="text-gray-400 italic text-sm">No dermatologist assigned yet</p>
        </div>

        <!-- Clinic Info -->
        <div class="bg-white border border-gray-200 rounded-xl shadow-sm p-6">
          <h2 class="text-lg font-semibold text-gray-900 mb-4">Clinic</h2>
          <div class="flex items-center gap-4">
            <div class="w-12 h-12 bg-teal-100 rounded-lg flex items-center justify-center">
              <svg class="w-6 h-6 text-teal-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 21V5a2 2 0 00-2-2H7a2 2 0 00-2 2v16m14 0h2m-2 0h-5m-9 0H3m2 0h5M9 7h1m-1 4h1m4-4h1m-1 4h1m-5 10v-5a1 1 0 011-1h2a1 1 0 011 1v5m-4 0h4" />
              </svg>
            </div>
            <div>
              <h3 class="font-medium text-gray-900">{{ appointment.clinic?.name }}</h3>
              <p class="text-sm text-gray-500">{{ appointment.clinic?.address }}</p>
            </div>
          </div>
        </div>

        <!-- Payment Info -->
        <div class="bg-white border border-gray-200 rounded-xl shadow-sm p-6">
          <h2 class="text-lg font-semibold text-gray-900 mb-4">Payment Status</h2>
          <div class="space-y-3">
            <div class="flex justify-between">
              <span class="text-gray-500">Payment Status</span>
              <span :class="getPaymentStatusClass(appointment.payment_status)" class="inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-medium">
                {{ formatPaymentStatus(appointment.payment_status) }}
              </span>
            </div>
            <div v-if="appointment.payment_method" class="flex justify-between">
              <span class="text-gray-500">Payment Method</span>
              <span class="font-medium text-gray-900 capitalize">{{ appointment.payment_method }}</span>
            </div>
            <div v-if="appointment.paid_at" class="flex justify-between">
              <span class="text-gray-500">Paid At</span>
              <span class="font-medium text-gray-900">{{ formatDateTime(appointment.paid_at) }}</span>
            </div>
          </div>
        </div>

        <!-- Timeline -->
        <div class="bg-white border border-gray-200 rounded-xl shadow-sm p-6 lg:col-span-2">
          <h2 class="text-lg font-semibold text-gray-900 mb-4">Timeline</h2>
          <div class="space-y-4">
            <div class="flex items-start gap-3">
              <div class="w-8 h-8 bg-blue-100 rounded-full flex items-center justify-center flex-shrink-0">
                <svg class="w-4 h-4 text-blue-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 6v6m0 0v6m0-6h6m-6 0H6" />
                </svg>
              </div>
              <div>
                <p class="font-medium text-gray-900">Appointment Created</p>
                <p class="text-sm text-gray-500">{{ formatDateTime(appointment.created_at) }}</p>
              </div>
            </div>
            <div v-if="appointment.started_at" class="flex items-start gap-3">
              <div class="w-8 h-8 bg-purple-100 rounded-full flex items-center justify-center flex-shrink-0">
                <svg class="w-4 h-4 text-purple-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M14.752 11.168l-3.197-2.132A1 1 0 0010 9.87v4.263a1 1 0 001.555.832l3.197-2.132a1 1 0 000-1.664z" />
                </svg>
              </div>
              <div>
                <p class="font-medium text-gray-900">Appointment Started</p>
                <p class="text-sm text-gray-500">{{ formatDateTime(appointment.started_at) }}</p>
              </div>
            </div>
            <div v-if="appointment.completed_at" class="flex items-start gap-3">
              <div class="w-8 h-8 bg-green-100 rounded-full flex items-center justify-center flex-shrink-0">
                <svg class="w-4 h-4 text-green-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7" />
                </svg>
              </div>
              <div>
                <p class="font-medium text-gray-900">Appointment Completed</p>
                <p class="text-sm text-gray-500">{{ formatDateTime(appointment.completed_at) }}</p>
              </div>
            </div>
            <div v-if="appointment.cancelled_at" class="flex items-start gap-3">
              <div class="w-8 h-8 bg-red-100 rounded-full flex items-center justify-center flex-shrink-0">
                <svg class="w-4 h-4 text-red-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12" />
                </svg>
              </div>
              <div>
                <p class="font-medium text-gray-900">Appointment Cancelled</p>
                <p class="text-sm text-gray-500">{{ formatDateTime(appointment.cancelled_at) }}</p>
                <p v-if="appointment.cancellation_reason" class="text-sm text-red-600 mt-1">Reason: {{ appointment.cancellation_reason }}</p>
              </div>
            </div>
          </div>
        </div>
      </div>
    </template>

    <!-- Confirm Action Modal -->
    <div v-if="showConfirmAction" class="fixed inset-0 z-50 flex items-center justify-center" role="dialog" aria-modal="true" @keydown.esc="showConfirmAction = false">
      <div class="absolute inset-0 bg-black/50 backdrop-blur-sm" @click="showConfirmAction = false"></div>
      <div class="relative bg-white rounded-xl p-6 w-full max-w-sm shadow-xl">
        <p class="text-gray-800 mb-4">{{ pendingActionMessage }}</p>
        <div class="flex justify-end gap-3">
          <button @click="showConfirmAction = false" class="px-4 py-2 text-gray-700 hover:bg-gray-100 rounded-lg">Cancel</button>
          <button @click="executePendingAction" class="px-4 py-2 bg-blue-600 text-white rounded-lg hover:bg-blue-700">Confirm</button>
        </div>
      </div>
    </div>

    <!-- Reject Modal -->
    <div v-if="showRejectModal" class="fixed inset-0 z-50 flex items-center justify-center" role="dialog" aria-modal="true" @keydown.esc="showRejectModal = false">
      <div class="absolute inset-0 bg-black/50 backdrop-blur-sm" @click="showRejectModal = false"></div>
      <div class="relative bg-white rounded-xl shadow-xl max-w-md w-full mx-4 p-6">
        <h3 class="text-lg font-semibold text-gray-900 mb-4">Reject Appointment</h3>
        <div class="mb-4">
          <label class="block text-sm font-medium text-gray-700 mb-2">Reason *</label>
          <textarea
            v-model="rejectReason"
            rows="3"
            placeholder="Please provide a reason..."
            class="w-full px-4 py-2 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500"
          ></textarea>
        </div>
        <div class="flex justify-end gap-3">
          <button @click="showRejectModal = false" class="px-4 py-2 text-gray-700 hover:bg-gray-100 rounded-lg">
            Cancel
          </button>
          <button
            @click="rejectAppointment"
            :disabled="!rejectReason.trim()"
            class="px-4 py-2 bg-red-600 text-white rounded-lg hover:bg-red-700 disabled:opacity-50"
          >
            Reject
          </button>
        </div>
      </div>
    </div>

    <!-- Assign Dermatologist Modal -->
    <div v-if="showAssignDoctorModal" class="fixed inset-0 z-50 overflow-y-auto" role="dialog" aria-modal="true" @keydown.esc="showAssignDoctorModal = false">
      <div class="fixed inset-0 bg-black/50 backdrop-blur-sm" @click="showAssignDoctorModal = false"></div>
      <div class="relative min-h-screen flex items-center justify-center p-4">
        <div class="relative bg-white rounded-xl shadow-xl p-6 w-full max-w-sm">
          <h3 class="text-lg font-semibold text-gray-900 mb-4">Assign Dermatologist</h3>
          <div v-if="loadingDoctors" class="flex items-center justify-center py-4">
            <div class="animate-spin rounded-full h-6 w-6 border-b-2 border-blue-600"></div>
          </div>
          <div v-else-if="clinicDoctors.length === 0" class="text-center py-4">
            <p class="text-gray-500 text-sm">No dermatologists found in this clinic.</p>
          </div>
          <select v-else v-model="selectedDoctorId" class="w-full px-3 py-2 border border-gray-300 rounded-lg text-sm mb-4">
            <option value="">Select dermatologist</option>
            <option v-for="doc in clinicDoctors" :key="doc.id" :value="doc.id">
              {{ doc.name }} ({{ doc.email }})
            </option>
          </select>
          <div class="flex justify-end gap-3">
            <button @click="showAssignDoctorModal = false" class="px-4 py-2 text-gray-600 border border-gray-300 rounded-lg hover:bg-gray-50 text-sm">Cancel</button>
            <button @click="assignDoctor" :disabled="!selectedDoctorId || assigningDoctor" class="px-4 py-2 bg-blue-600 text-white rounded-lg hover:bg-blue-700 disabled:opacity-50 text-sm">
              {{ assigningDoctor ? 'Assigning...' : 'Assign' }}
            </button>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import { appointmentService } from '@/services/appointment'
import { useToast } from '@/composables/useToast'
import api from '@/services/api'

const toast = useToast()

const route = useRoute()
const router = useRouter()

const loading = ref(true)
const error = ref('')
const appointment = ref(null)
const actionLoading = ref(false)
const showRejectModal = ref(false)
const rejectReason = ref('')
const showConfirmAction = ref(false)
const pendingAction = ref(null)
const pendingActionMessage = ref('')
const showAssignDoctorModal = ref(false)
const clinicDoctors = ref([])
const loadingDoctors = ref(false)
const selectedDoctorId = ref('')
const assigningDoctor = ref(false)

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

async function fetchAppointment() {
  loading.value = true
  error.value = ''
  try {
    const response = await appointmentService.getAppointment(route.params.id)
    if (response.data.success) {
      appointment.value = response.data.data
    }
  } catch (e) {
    error.value = e.response?.data?.message || 'Failed to load appointment'
  } finally {
    loading.value = false
  }
}

async function confirmAppointment() {
  actionLoading.value = true
  try {
    await appointmentService.confirm(appointment.value.id)
    toast.success('Appointment confirmed')
    await fetchAppointment()
  } catch (e) {
    console.error('Confirm error:', e)
  } finally {
    actionLoading.value = false
  }
}

async function rejectAppointment() {
  if (!rejectReason.value.trim()) return
  actionLoading.value = true
  try {
    await appointmentService.reject(appointment.value.id, rejectReason.value)
    showRejectModal.value = false
    toast.success('Appointment rejected')
    await fetchAppointment()
  } catch (e) {
    console.error('Reject error:', e)
  } finally {
    actionLoading.value = false
  }
}

async function completeAppointment() {
  actionLoading.value = true
  try {
    await appointmentService.complete(appointment.value.id)
    toast.success('Appointment completed')
    await fetchAppointment()
  } catch (e) {
    console.error('Complete error:', e)
  } finally {
    actionLoading.value = false
  }
}

async function markNoShow() {
  actionLoading.value = true
  try {
    await appointmentService.noShow(appointment.value.id)
    toast.success('Marked as no-show')
    await fetchAppointment()
  } catch (e) {
    console.error('No show error:', e)
  } finally {
    actionLoading.value = false
  }
}

function getInitials(name) {
  if (!name) return '?'
  return name.split(' ').map(n => n[0]).join('').toUpperCase().substring(0, 2)
}

function formatDate(dateStr) {
  return new Date(dateStr).toLocaleDateString('en-US', {
    weekday: 'long',
    year: 'numeric',
    month: 'long',
    day: 'numeric'
  })
}

function formatTime(timeStr) {
  if (!timeStr) return ''
  const [hours, minutes] = timeStr.split(':')
  const date = new Date()
  date.setHours(parseInt(hours), parseInt(minutes))
  return date.toLocaleTimeString('en-US', { hour: 'numeric', minute: '2-digit' })
}

function formatDateTime(dateStr) {
  if (!dateStr) return ''
  return new Date(dateStr).toLocaleString('en-US', {
    month: 'short',
    day: 'numeric',
    year: 'numeric',
    hour: 'numeric',
    minute: '2-digit'
  })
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

function formatPaymentStatus(status) {
  const map = {
    unpaid: 'Unpaid',
    paid: 'Paid',
    refunded: 'Refunded'
  }
  return map[status] || status
}

function getPaymentStatusClass(status) {
  const classes = {
    unpaid: 'bg-yellow-100 text-yellow-800',
    paid: 'bg-green-100 text-green-800',
    refunded: 'bg-red-100 text-red-800'
  }
  return classes[status] || 'bg-gray-100 text-gray-800'
}


async function openAssignDoctorModal() {
  showAssignDoctorModal.value = true
  selectedDoctorId.value = appointment.value?.dermatologist_id || ''
  if (clinicDoctors.value.length === 0) {
    try {
      loadingDoctors.value = true
      const response = await api.get('/admin/appointments/clinic-dermatologists')
      if (response.data.success) {
        clinicDoctors.value = response.data.data
      }
    } catch (err) {
      toast.error('Failed to load dermatologists')
    } finally {
      loadingDoctors.value = false
    }
  }
}

async function assignDoctor() {
  if (!selectedDoctorId.value) return
  try {
    assigningDoctor.value = true
    const response = await api.post(`/admin/appointments/${appointment.value.id}/assign-dermatologist`, {
      dermatologist_id: selectedDoctorId.value
    })
    if (response.data.success) {
      appointment.value = response.data.data
      showAssignDoctorModal.value = false
      toast.success('Dermatologist assigned successfully.')
    }
  } catch (err) {
    toast.error(err.response?.data?.message || 'Failed to assign dermatologist')
  } finally {
    assigningDoctor.value = false
  }
}

onMounted(() => {
  fetchAppointment()
})
</script>
