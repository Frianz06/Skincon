<template>
  <div>
    <!-- Header -->
    <div class="flex items-center justify-between mb-6">
      <div>
        <h1 class="text-2xl font-bold text-gray-900">Referrals</h1>
        <p class="text-gray-500 mt-1">Manage patient referrals to other dermatologists</p>
      </div>
      <button @click="showCreateModal = true" class="px-4 py-2 bg-blue-600 text-white text-sm font-medium rounded-lg hover:bg-blue-700">
        New Referral
      </button>
    </div>

    <!-- Filters -->
    <div class="flex gap-2 mb-6">
      <button v-for="s in ['all', 'pending', 'accepted', 'declined', 'completed']" :key="s"
        @click="statusFilter = s; loadReferrals()"
        :class="statusFilter === s ? 'bg-blue-600 text-white' : 'bg-white text-gray-700 border border-gray-300 hover:bg-gray-50'"
        class="px-3 py-1.5 rounded-lg text-sm font-medium capitalize"
      >
        {{ s }}
      </button>
    </div>

    <!-- Loading -->
    <div v-if="loading" class="flex items-center justify-center py-16">
      <div class="animate-spin rounded-full h-8 w-8 border-b-2 border-blue-600"></div>
    </div>

    <!-- Empty -->
    <div v-else-if="referrals.length === 0" class="bg-white border border-gray-200 rounded-xl p-12 text-center">
      <p class="text-gray-500">No referrals found.</p>
    </div>

    <!-- List -->
    <div v-else class="space-y-4">
      <div v-for="referral in referrals" :key="referral.id" class="bg-white border border-gray-200 rounded-xl p-6">
        <div class="flex items-start justify-between mb-3">
          <div>
            <h3 class="font-semibold text-gray-900">{{ referral.referral_number }}</h3>
            <p class="text-sm text-gray-500">{{ formatDate(referral.created_at) }}</p>
          </div>
          <div class="flex items-center gap-2">
            <span :class="urgencyClass(referral.urgency)" class="px-2 py-0.5 rounded text-xs font-medium capitalize">{{ referral.urgency }}</span>
            <span :class="statusClass(referral.status)" class="px-2.5 py-1 rounded-full text-xs font-medium capitalize">{{ referral.status }}</span>
          </div>
        </div>

        <div class="grid grid-cols-1 sm:grid-cols-3 gap-4 mb-3">
          <div>
            <p class="text-xs text-gray-500">Patient</p>
            <p class="text-sm font-medium text-gray-900">{{ referral.patient?.name }}</p>
          </div>
          <div>
            <p class="text-xs text-gray-500">From</p>
            <p class="text-sm font-medium text-gray-900">{{ referral.referring_dermatologist?.name }}</p>
          </div>
          <div>
            <p class="text-xs text-gray-500">To</p>
            <p class="text-sm font-medium text-gray-900">{{ referral.referred_dermatologist?.name }}</p>
          </div>
        </div>

        <p class="text-sm text-gray-600 mb-3">{{ referral.reason }}</p>

        <!-- Actions for received pending referrals -->
        <div v-if="referral.status === 'pending' && referral.referred_dermatologist_id === currentUserId" class="flex gap-2 pt-3 border-t border-gray-100">
          <button @click="acceptReferral(referral.id)" :disabled="actionLoading" class="px-4 py-2 bg-green-600 text-white text-sm rounded-lg hover:bg-green-700 disabled:opacity-50">Accept</button>
          <button @click="openDeclineModal(referral)" :disabled="actionLoading" class="px-4 py-2 border border-red-300 text-red-600 text-sm rounded-lg hover:bg-red-50 disabled:opacity-50">Decline</button>
        </div>
      </div>
    </div>

    <!-- Create Referral Modal -->
    <div v-if="showCreateModal" class="fixed inset-0 z-50 overflow-y-auto" role="dialog" aria-modal="true" @keydown.esc="showCreateModal = false">
      <div class="fixed inset-0 bg-black/50 backdrop-blur-sm" @click="showCreateModal = false"></div>
      <div class="relative min-h-screen flex items-center justify-center p-4">
        <div class="relative bg-white rounded-xl shadow-xl p-6 w-full max-w-lg">
          <h3 class="text-lg font-semibold text-gray-900 mb-4">Create Referral</h3>

          <div class="space-y-4">
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-1">Patient ID *</label>
              <input v-model="createForm.patient_id" type="number" class="w-full px-3 py-2 border border-gray-300 rounded-lg text-sm" placeholder="Enter patient user ID" />
            </div>
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-1">Refer to Dermatologist *</label>
              <div v-if="loadingDerms" class="flex items-center justify-center py-3">
                <div class="animate-spin rounded-full h-5 w-5 border-b-2 border-blue-600"></div>
              </div>
              <select v-else v-model="createForm.referred_dermatologist_id" class="w-full px-3 py-2 border border-gray-300 rounded-lg text-sm">
                <option value="">Select dermatologist</option>
                <option v-for="d in availableDerms" :key="d.id" :value="d.id">{{ d.name }} ({{ d.email }})</option>
              </select>
            </div>
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-1">Reason *</label>
              <textarea v-model="createForm.reason" rows="3" class="w-full px-3 py-2 border border-gray-300 rounded-lg text-sm" placeholder="Reason for referral..."></textarea>
            </div>
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-1">Clinical Notes</label>
              <textarea v-model="createForm.clinical_notes" rows="2" class="w-full px-3 py-2 border border-gray-300 rounded-lg text-sm" placeholder="Optional clinical notes..."></textarea>
            </div>
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-1">Urgency</label>
              <select v-model="createForm.urgency" class="w-full px-3 py-2 border border-gray-300 rounded-lg text-sm">
                <option value="routine">Routine</option>
                <option value="soon">Soon</option>
                <option value="urgent">Urgent</option>
              </select>
            </div>
          </div>

          <div class="flex justify-end gap-3 mt-6">
            <button @click="showCreateModal = false" class="px-4 py-2 text-gray-600 border border-gray-300 rounded-lg hover:bg-gray-50 text-sm">Cancel</button>
            <button @click="createReferral" :disabled="creating || !createForm.patient_id || !createForm.referred_dermatologist_id || !createForm.reason" class="px-4 py-2 bg-blue-600 text-white rounded-lg hover:bg-blue-700 disabled:opacity-50 text-sm">
              {{ creating ? 'Creating...' : 'Create Referral' }}
            </button>
          </div>
        </div>
      </div>
    </div>

    <!-- Decline Modal -->
    <div v-if="showDeclineModal" class="fixed inset-0 z-50 overflow-y-auto" role="dialog" aria-modal="true" @keydown.esc="showDeclineModal = false">
      <div class="fixed inset-0 bg-black/50 backdrop-blur-sm" @click="showDeclineModal = false"></div>
      <div class="relative min-h-screen flex items-center justify-center p-4">
        <div class="relative bg-white rounded-xl shadow-xl p-6 w-full max-w-sm">
          <h3 class="text-lg font-semibold text-gray-900 mb-4">Decline Referral</h3>
          <textarea v-model="declineReason" rows="3" class="w-full px-3 py-2 border border-gray-300 rounded-lg text-sm mb-4" placeholder="Reason for declining..."></textarea>
          <div class="flex justify-end gap-3">
            <button @click="showDeclineModal = false" class="px-4 py-2 text-gray-600 border border-gray-300 rounded-lg hover:bg-gray-50 text-sm">Cancel</button>
            <button @click="declineReferral" :disabled="!declineReason || actionLoading" class="px-4 py-2 bg-red-600 text-white rounded-lg hover:bg-red-700 disabled:opacity-50 text-sm">Decline</button>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import api from '@/services/api'
import { useToast } from '@/composables/useToast'
import { useAuthStore } from '@/stores/auth'

const toast = useToast()
const auth = useAuthStore()
const currentUserId = auth.user?.id

const referrals = ref([])
const loading = ref(true)
const statusFilter = ref('all')
const actionLoading = ref(false)

const showCreateModal = ref(false)
const showDeclineModal = ref(false)
const decliningReferral = ref(null)
const declineReason = ref('')
const creating = ref(false)
const availableDerms = ref([])
const loadingDerms = ref(false)

const createForm = ref({
  patient_id: '',
  referred_dermatologist_id: '',
  reason: '',
  clinical_notes: '',
  urgency: 'routine'
})

function formatDate(d) {
  return new Date(d).toLocaleDateString('en-PH', { month: 'short', day: 'numeric', year: 'numeric' })
}

function statusClass(s) {
  const c = { pending: 'bg-yellow-100 text-yellow-800', accepted: 'bg-green-100 text-green-800', declined: 'bg-red-100 text-red-800', completed: 'bg-blue-100 text-blue-800', cancelled: 'bg-gray-100 text-gray-800' }
  return c[s] || 'bg-gray-100 text-gray-800'
}

function urgencyClass(u) {
  const c = { routine: 'bg-gray-100 text-gray-600', soon: 'bg-yellow-100 text-yellow-700', urgent: 'bg-red-100 text-red-700' }
  return c[u] || 'bg-gray-100 text-gray-600'
}

async function loadReferrals() {
  try {
    loading.value = true
    const params = {}
    if (statusFilter.value !== 'all') params.status = statusFilter.value
    const response = await api.get('/referrals', { params })
    if (response.data.success) {
      referrals.value = response.data.data.data || response.data.data
    }
  } catch (err) {
    toast.error('Failed to load referrals')
  } finally {
    loading.value = false
  }
}

async function loadAvailableDerms() {
  try {
    loadingDerms.value = true
    const response = await api.get('/referrals/available-dermatologists')
    if (response.data.success) {
      availableDerms.value = response.data.data
    }
  } catch (err) {
    console.error('Failed to load dermatologists:', err)
  } finally {
    loadingDerms.value = false
  }
}

async function createReferral() {
  try {
    creating.value = true
    const response = await api.post('/referrals', createForm.value)
    if (response.data.success) {
      toast.success('Referral created successfully.')
      showCreateModal.value = false
      createForm.value = { patient_id: '', referred_dermatologist_id: '', reason: '', clinical_notes: '', urgency: 'routine' }
      await loadReferrals()
    }
  } catch (err) {
    toast.error(err.response?.data?.message || 'Failed to create referral')
  } finally {
    creating.value = false
  }
}

async function acceptReferral(id) {
  try {
    actionLoading.value = true
    const response = await api.post(`/referrals/${id}/accept`)
    if (response.data.success) {
      toast.success('Referral accepted.')
      await loadReferrals()
    }
  } catch (err) {
    toast.error(err.response?.data?.message || 'Failed to accept referral')
  } finally {
    actionLoading.value = false
  }
}

function openDeclineModal(referral) {
  decliningReferral.value = referral
  declineReason.value = ''
  showDeclineModal.value = true
}

async function declineReferral() {
  if (!decliningReferral.value) return
  try {
    actionLoading.value = true
    const response = await api.post(`/referrals/${decliningReferral.value.id}/decline`, { decline_reason: declineReason.value })
    if (response.data.success) {
      toast.success('Referral declined.')
      showDeclineModal.value = false
      await loadReferrals()
    }
  } catch (err) {
    toast.error(err.response?.data?.message || 'Failed to decline referral')
  } finally {
    actionLoading.value = false
  }
}

onMounted(() => {
  loadReferrals()
  loadAvailableDerms()
})
</script>
