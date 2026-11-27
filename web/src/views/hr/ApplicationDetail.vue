<template>
  <div class="p-6">
    <!-- Header -->
    <div class="mb-6">
      <button @click="goBack" class="text-blue-600 hover:text-blue-800 text-sm mb-2 inline-flex items-center">
        <svg class="h-4 w-4 mr-1" fill="none" viewBox="0 0 24 24" stroke="currentColor"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 19l-7-7 7-7" /></svg>
        Back
      </button>
      <h1 class="text-2xl font-bold text-gray-800">Application Detail</h1>
    </div>

    <!-- Loading -->
    <div v-if="loading" class="flex justify-center py-12">
      <div class="animate-spin h-8 w-8 border-4 border-blue-500 rounded-full border-t-transparent"></div>
    </div>

    <template v-else-if="application">
      <!-- Applicant Info -->
      <div class="bg-white rounded-lg shadow p-6 mb-6">
        <h2 class="text-lg font-semibold text-gray-800 mb-4">Applicant Information</h2>
        <div class="grid grid-cols-1 md:grid-cols-3 gap-6">
          <div>
            <p class="text-sm text-gray-500">Name</p>
            <p class="text-sm font-medium text-gray-900">{{ application.applicant_name }}</p>
          </div>
          <div>
            <p class="text-sm text-gray-500">Email</p>
            <p class="text-sm font-medium text-gray-900">{{ application.applicant_email }}</p>
          </div>
          <div>
            <p class="text-sm text-gray-500">Phone</p>
            <p class="text-sm font-medium text-gray-900">{{ application.applicant_phone || '-' }}</p>
          </div>
          <div>
            <p class="text-sm text-gray-500">Job Posting</p>
            <router-link v-if="application.job_posting" :to="`/hr/recruitment/${application.job_posting.id}`" class="text-sm font-medium text-blue-600 hover:text-blue-800">
              {{ application.job_posting.title }}
            </router-link>
            <p v-else class="text-sm font-medium text-gray-900">-</p>
          </div>
          <div>
            <p class="text-sm text-gray-500">Status</p>
            <span :class="statusBadge(application.status)" class="px-2 py-1 text-xs font-medium rounded-full">
              {{ formatStatus(application.status) }}
            </span>
          </div>
          <div>
            <p class="text-sm text-gray-500">Applied Date</p>
            <p class="text-sm font-medium text-gray-900">{{ formatDate(application.created_at) }}</p>
          </div>
        </div>
      </div>

      <!-- Cover Letter & Resume -->
      <div class="grid grid-cols-1 md:grid-cols-2 gap-6 mb-6">
        <div class="bg-white rounded-lg shadow p-6">
          <h2 class="text-lg font-semibold text-gray-800 mb-3">Cover Letter</h2>
          <p class="text-sm text-gray-700 whitespace-pre-wrap">{{ application.cover_letter || 'No cover letter provided.' }}</p>
        </div>
        <div class="bg-white rounded-lg shadow p-6">
          <h2 class="text-lg font-semibold text-gray-800 mb-3">Resume</h2>
          <button v-if="application.resume_path" @click="downloadResume" class="inline-flex items-center px-4 py-2 bg-blue-600 text-white rounded-lg hover:bg-blue-700">
            <svg class="h-4 w-4 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 10v6m0 0l-3-3m3 3l3-3m2 8H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z" />
            </svg>
            Download Resume
          </button>
          <p v-else class="text-sm text-gray-500">No resume uploaded.</p>
        </div>
      </div>

      <!-- Reviewer Notes -->
      <div v-if="application.reviewer_notes" class="bg-white rounded-lg shadow p-6 mb-6">
        <h2 class="text-lg font-semibold text-gray-800 mb-3">Reviewer Notes</h2>
        <p class="text-sm text-gray-700 whitespace-pre-wrap">{{ application.reviewer_notes }}</p>
      </div>

      <!-- Action Buttons -->
      <div v-if="canManage" class="bg-white rounded-lg shadow p-6 mb-6">
        <h2 class="text-lg font-semibold text-gray-800 mb-4">Actions</h2>
        <div class="flex flex-wrap gap-3">
          <template v-if="application.status === 'submitted'">
            <button @click="updateStatus('under_review')" :disabled="actionLoading" class="px-4 py-2 bg-yellow-500 text-white rounded-lg hover:bg-yellow-600 disabled:opacity-50">
              Mark Under Review
            </button>
            <button @click="shortlist" :disabled="actionLoading" class="px-4 py-2 bg-purple-600 text-white rounded-lg hover:bg-purple-700 disabled:opacity-50">
              Shortlist
            </button>
            <button @click="showRejectModal = true" class="px-4 py-2 bg-red-600 text-white rounded-lg hover:bg-red-700">
              Reject
            </button>
          </template>
          <template v-if="application.status === 'under_review'">
            <button @click="shortlist" :disabled="actionLoading" class="px-4 py-2 bg-purple-600 text-white rounded-lg hover:bg-purple-700 disabled:opacity-50">
              Shortlist
            </button>
            <button @click="showRejectModal = true" class="px-4 py-2 bg-red-600 text-white rounded-lg hover:bg-red-700">
              Reject
            </button>
          </template>
          <template v-if="application.status === 'shortlisted'">
            <button @click="showInterviewModal = true" class="px-4 py-2 bg-blue-600 text-white rounded-lg hover:bg-blue-700">
              Schedule Interview
            </button>
            <button @click="hire" :disabled="actionLoading" class="px-4 py-2 bg-green-600 text-white rounded-lg hover:bg-green-700 disabled:opacity-50">
              Hire
            </button>
            <button @click="showRejectModal = true" class="px-4 py-2 bg-red-600 text-white rounded-lg hover:bg-red-700">
              Reject
            </button>
          </template>
        </div>
        <div v-if="actionError" class="mt-3 text-red-600 text-sm">{{ actionError }}</div>
      </div>

      <!-- Interviews Section -->
      <div class="bg-white rounded-lg shadow overflow-hidden">
        <div class="px-6 py-4 border-b border-gray-200">
          <h2 class="text-lg font-semibold text-gray-800">Interviews</h2>
        </div>

        <div v-if="interviews.length === 0" class="p-8 text-center text-gray-500">
          No interviews scheduled yet.
        </div>

        <div v-else class="divide-y divide-gray-200">
          <div v-for="interview in interviews" :key="interview.id" class="p-6">
            <div class="flex justify-between items-start">
              <div class="grid grid-cols-1 md:grid-cols-4 gap-4 flex-1">
                <div>
                  <p class="text-sm text-gray-500">Scheduled At</p>
                  <p class="text-sm font-medium text-gray-900">{{ formatDateTime(interview.scheduled_at) }}</p>
                </div>
                <div>
                  <p class="text-sm text-gray-500">Type</p>
                  <span :class="interviewTypeBadge(interview.type)" class="px-2 py-1 text-xs font-medium rounded-full">
                    {{ formatInterviewType(interview.type) }}
                  </span>
                </div>
                <div>
                  <p class="text-sm text-gray-500">Status</p>
                  <span :class="interviewStatusBadge(interview.status)" class="px-2 py-1 text-xs font-medium rounded-full">
                    {{ interview.status }}
                  </span>
                </div>
                <div>
                  <p class="text-sm text-gray-500">Outcome</p>
                  <p class="text-sm font-medium text-gray-900">{{ interview.outcome || '-' }}</p>
                </div>
              </div>
              <button
                v-if="canManage && interview.status === 'scheduled'"
                @click="openCompleteModal(interview)"
                class="ml-4 px-3 py-1 bg-green-600 text-white text-sm rounded-lg hover:bg-green-700"
              >
                Complete
              </button>
              <button
                v-if="canManage && interview.status === 'completed' && interview.outcome === 'pending'"
                @click="openCompleteModal(interview)"
                class="ml-4 px-3 py-1 bg-amber-600 text-white text-sm rounded-lg hover:bg-amber-700"
              >
                Set Outcome
              </button>
            </div>
          </div>
        </div>
      </div>
    </template>

    <!-- Reject Modal -->
    <div v-if="showRejectModal" class="fixed inset-0 z-50 flex items-center justify-center bg-black/50 backdrop-blur-sm" @click.self="showRejectModal = false">
      <div class="bg-white rounded-lg shadow-xl w-full max-w-lg mx-4">
        <div class="px-6 py-4 border-b border-gray-200">
          <h3 class="text-lg font-semibold text-gray-800">Reject Application</h3>
        </div>
        <div class="p-6 space-y-4">
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Notes (optional)</label>
            <textarea v-model="rejectNotes" rows="3" class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent" placeholder="Reason for rejection..."></textarea>
          </div>
          <div class="flex justify-end space-x-3">
            <button @click="showRejectModal = false" class="px-4 py-2 text-gray-700 border border-gray-300 rounded-lg hover:bg-gray-50">Cancel</button>
            <button @click="reject" :disabled="actionLoading" class="px-4 py-2 bg-red-600 text-white rounded-lg hover:bg-red-700 disabled:opacity-50">
              {{ actionLoading ? 'Rejecting...' : 'Reject' }}
            </button>
          </div>
        </div>
      </div>
    </div>

    <!-- Schedule Interview Modal -->
    <div v-if="showInterviewModal" class="fixed inset-0 z-50 flex items-center justify-center bg-black/50 backdrop-blur-sm" @click.self="showInterviewModal = false">
      <div class="bg-white rounded-lg shadow-xl w-full max-w-lg mx-4">
        <div class="px-6 py-4 border-b border-gray-200">
          <h3 class="text-lg font-semibold text-gray-800">Schedule Interview</h3>
        </div>
        <form @submit.prevent="scheduleInterview" class="p-6 space-y-4">
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Scheduled At *</label>
            <input v-model="interviewForm.scheduled_at" type="datetime-local" required class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent" />
          </div>
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Duration (minutes)</label>
            <input v-model.number="interviewForm.duration_minutes" type="number" min="15" step="15" class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent" />
          </div>
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Type *</label>
            <select v-model="interviewForm.type" required class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500">
              <option value="in_person">In Person</option>
              <option value="video">Video Call</option>
              <option value="phone">Phone</option>
            </select>
          </div>
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Location / Meeting Link</label>
            <input v-model="interviewForm.location" type="text" class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent" placeholder="e.g. Office Room 3 or https://meet.google.com/..." />
          </div>
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Interviewer</label>
            <select v-model="interviewForm.interviewer_id" class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500">
              <option value="">Select Interviewer</option>
              <option v-for="member in teamMembers" :key="member.id" :value="member.id">{{ member.name }}</option>
            </select>
          </div>
          <div v-if="interviewError" class="text-red-600 text-sm">{{ interviewError }}</div>
          <div class="flex justify-end space-x-3 pt-4 border-t">
            <button type="button" @click="showInterviewModal = false" class="px-4 py-2 text-gray-700 border border-gray-300 rounded-lg hover:bg-gray-50">Cancel</button>
            <button type="submit" :disabled="actionLoading" class="px-4 py-2 bg-blue-600 text-white rounded-lg hover:bg-blue-700 disabled:opacity-50">
              {{ actionLoading ? 'Scheduling...' : 'Schedule' }}
            </button>
          </div>
        </form>
      </div>
    </div>

    <!-- Complete Interview Modal -->
    <div v-if="showCompleteModal" class="fixed inset-0 z-50 flex items-center justify-center bg-black/50 backdrop-blur-sm" @click.self="showCompleteModal = false">
      <div class="bg-white rounded-lg shadow-xl w-full max-w-md mx-4">
        <div class="px-6 py-4 border-b border-gray-200">
          <h3 class="text-lg font-semibold text-gray-800">Complete Interview</h3>
        </div>
        <div class="p-6 space-y-4">
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Outcome *</label>
            <select v-model="completeOutcome" required class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500">
              <option value="">Select Outcome</option>
              <option value="passed">Passed</option>
              <option value="failed">Failed</option>
              <option value="pending">Pending Decision</option>
            </select>
          </div>
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Notes</label>
            <textarea v-model="completeNotes" rows="3" class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent" placeholder="Interview notes..."></textarea>
          </div>
          <div class="flex justify-end space-x-3">
            <button @click="showCompleteModal = false" class="px-4 py-2 text-gray-700 border border-gray-300 rounded-lg hover:bg-gray-50">Cancel</button>
            <button @click="completeInterview" :disabled="actionLoading || !completeOutcome" class="px-4 py-2 bg-green-600 text-white rounded-lg hover:bg-green-700 disabled:opacity-50">
              {{ actionLoading ? 'Completing...' : 'Complete' }}
            </button>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, reactive, computed, onMounted } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import { useAuthStore } from '@/stores/auth'
import api from '@/services/api'
import { useToast } from '@/composables/useToast'

const route = useRoute()
const router = useRouter()
const auth = useAuthStore()
const toast = useToast()

const loading = ref(true)
const actionLoading = ref(false)
const actionError = ref('')
const application = ref(null)
const interviews = ref([])
const teamMembers = ref([])

const showRejectModal = ref(false)
const rejectNotes = ref('')

const showInterviewModal = ref(false)
const interviewError = ref('')
const interviewForm = reactive({
  scheduled_at: '',
  duration_minutes: 60,
  type: 'in_person',
  location: '',
  interviewer_id: ''
})

const showCompleteModal = ref(false)
const completingInterview = ref(null)
const completeOutcome = ref('')
const completeNotes = ref('')

const canManage = computed(() => auth.bypassesRbac || auth.hasPermission('manage_hr_applications'))

const resumeUrl = computed(() => {
  if (!application.value?.resume_path) return ''
  const baseUrl = import.meta.env.VITE_API_BASE_URL || 'http://127.0.0.1:8000/api'
  return `${baseUrl}/hr/applications/${application.value.id}/resume`
})

const statusBadge = (status) => {
  const map = {
    submitted: 'bg-blue-100 text-blue-800',
    under_review: 'bg-yellow-100 text-yellow-800',
    shortlisted: 'bg-purple-100 text-purple-800',
    rejected: 'bg-red-100 text-red-800',
    hired: 'bg-green-100 text-green-800'
  }
  return map[status] || 'bg-gray-100 text-gray-800'
}

const formatStatus = (status) => {
  const map = {
    submitted: 'Submitted',
    under_review: 'Under Review',
    shortlisted: 'Shortlisted',
    rejected: 'Rejected',
    hired: 'Hired'
  }
  return map[status] || status
}

const interviewTypeBadge = (type) => {
  const map = {
    in_person: 'bg-blue-100 text-blue-800',
    video: 'bg-purple-100 text-purple-800',
    phone: 'bg-green-100 text-green-800'
  }
  return map[type] || 'bg-gray-100 text-gray-800'
}

const formatInterviewType = (type) => {
  const map = { in_person: 'In Person', video: 'Video', phone: 'Phone' }
  return map[type] || type
}

const interviewStatusBadge = (status) => {
  const map = {
    scheduled: 'bg-blue-100 text-blue-800',
    completed: 'bg-green-100 text-green-800',
    cancelled: 'bg-red-100 text-red-800'
  }
  return map[status] || 'bg-gray-100 text-gray-800'
}

const formatDate = (dateStr) => {
  if (!dateStr) return '-'
  return new Date(dateStr).toLocaleDateString()
}

const formatDateTime = (dateStr) => {
  if (!dateStr) return '-'
  return new Date(dateStr).toLocaleString()
}

const downloadResume = async () => {
  try {
    const res = await api.get(`/hr/applications/${application.value.id}/resume`, { responseType: 'blob' })
    const url = window.URL.createObjectURL(new Blob([res.data]))
    const link = document.createElement('a')
    link.href = url
    const filename = application.value.resume_path.split('/').pop() || 'resume'
    link.setAttribute('download', filename)
    document.body.appendChild(link)
    link.click()
    link.remove()
    window.URL.revokeObjectURL(url)
  } catch (err) {
    actionError.value = 'Failed to download resume'
  }
}

const goBack = () => {
  router.back()
}

const loadData = async () => {
  loading.value = true
  try {
    const res = await api.get(`/hr/applications/${route.params.id}`)
    application.value = res.data?.data
    interviews.value = application.value?.interviews || []

    // Load team members for interview scheduling
    try {
      const tmRes = await api.get('/team')
      const data = tmRes.data?.data || {}
      const members = data.members || []
      if (data.owner) members.unshift(data.owner)
      teamMembers.value = members
    } catch {
      teamMembers.value = []
    }
  } catch (err) {
    console.error('Failed to load application:', err)
  } finally {
    loading.value = false
  }
}

const updateStatus = async (status) => {
  actionLoading.value = true
  actionError.value = ''
  try {
    await api.put(`/hr/applications/${application.value.id}`, { status })
    await loadData()
    toast.success('Application status updated.')
  } catch (err) {
    actionError.value = err.response?.data?.message || 'Failed to update status'
    toast.error(actionError.value)
  } finally {
    actionLoading.value = false
  }
}

const shortlist = async () => {
  actionLoading.value = true
  actionError.value = ''
  try {
    await api.post(`/hr/applications/${application.value.id}/shortlist`)
    await loadData()
    toast.success('Application shortlisted.')
  } catch (err) {
    actionError.value = err.response?.data?.message || 'Failed to shortlist'
    toast.error(actionError.value)
  } finally {
    actionLoading.value = false
  }
}

const reject = async () => {
  actionLoading.value = true
  actionError.value = ''
  try {
    await api.post(`/hr/applications/${application.value.id}/reject`, { notes: rejectNotes.value })
    showRejectModal.value = false
    rejectNotes.value = ''
    await loadData()
    toast.success('Application rejected.')
  } catch (err) {
    actionError.value = err.response?.data?.message || 'Failed to reject'
    toast.error(actionError.value)
  } finally {
    actionLoading.value = false
  }
}

const hire = async () => {
  actionLoading.value = true
  actionError.value = ''
  try {
    await api.post(`/hr/applications/${application.value.id}/hire`)
    await loadData()
    toast.success('Applicant hired successfully!')
  } catch (err) {
    actionError.value = err.response?.data?.message || 'Failed to hire'
    toast.error(actionError.value)
  } finally {
    actionLoading.value = false
  }
}

const scheduleInterview = async () => {
  actionLoading.value = true
  interviewError.value = ''
  try {
    const data = {
      application_id: application.value.id,
      scheduled_at: interviewForm.scheduled_at,
      duration_minutes: interviewForm.duration_minutes,
      type: interviewForm.type,
      location: interviewForm.location || null,
      interviewer_id: interviewForm.interviewer_id || null
    }
    await api.post('/hr/interviews', data)
    showInterviewModal.value = false
    Object.assign(interviewForm, { scheduled_at: '', duration_minutes: 60, type: 'in_person', location: '', interviewer_id: '' })
    await loadData()
    toast.success('Interview scheduled.')
  } catch (err) {
    interviewError.value = err.response?.data?.message || 'Failed to schedule interview'
    toast.error(interviewError.value)
  } finally {
    actionLoading.value = false
  }
}

const openCompleteModal = (interview) => {
  completingInterview.value = interview
  completeOutcome.value = ''
  completeNotes.value = ''
  showCompleteModal.value = true
}

const completeInterview = async () => {
  actionLoading.value = true
  try {
    await api.post(`/hr/interviews/${completingInterview.value.id}/complete`, {
      outcome: completeOutcome.value,
      notes: completeNotes.value
    })
    showCompleteModal.value = false
    await loadData()
    toast.success('Interview outcome updated.')
  } catch (err) {
    toast.error(err.response?.data?.message || 'Failed to complete interview')
  } finally {
    actionLoading.value = false
  }
}

onMounted(loadData)
</script>
