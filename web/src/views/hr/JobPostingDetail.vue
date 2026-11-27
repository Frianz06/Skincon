<template>
  <div class="p-6">
    <!-- Header -->
    <div class="mb-6">
      <router-link to="/hr/recruitment" class="text-blue-600 hover:text-blue-800 text-sm mb-2 inline-flex items-center">
        <svg class="h-4 w-4 mr-1" fill="none" viewBox="0 0 24 24" stroke="currentColor"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 19l-7-7 7-7" /></svg>
        Back to Job Postings
      </router-link>
      <div class="flex justify-between items-center">
        <h1 class="text-2xl font-bold text-gray-800">{{ posting?.title || 'Job Posting Detail' }}</h1>
        <div v-if="canManage && posting" class="flex space-x-2">
          <button v-if="posting.status === 'draft'" @click="publishPosting" :disabled="actionLoading" class="px-4 py-2 bg-green-600 text-white rounded-lg hover:bg-green-700 disabled:opacity-50">
            Publish
          </button>
          <button v-if="posting.status === 'published'" @click="closePosting" :disabled="actionLoading" class="px-4 py-2 bg-yellow-600 text-white rounded-lg hover:bg-yellow-700 disabled:opacity-50">
            Close
          </button>
          <router-link v-if="posting.status === 'draft'" :to="`/hr/recruitment/${posting.id}/edit`" class="px-4 py-2 bg-blue-600 text-white rounded-lg hover:bg-blue-700 inline-flex items-center">
            Edit
          </router-link>
          <button v-if="posting.status === 'published'" @click="copyPublicLink" class="px-4 py-2 bg-gray-100 text-gray-700 rounded-lg hover:bg-gray-200 inline-flex items-center gap-1.5 text-sm">
            <svg class="h-4 w-4" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M13.828 10.172a4 4 0 00-5.656 0l-4 4a4 4 0 105.656 5.656l1.102-1.101m-.758-4.899a4 4 0 005.656 0l4-4a4 4 0 00-5.656-5.656l-1.1 1.1" /></svg>
            {{ linkCopied ? 'Copied!' : 'Copy Public Link' }}
          </button>
        </div>
      </div>
    </div>

    <!-- Loading -->
    <div v-if="loading" class="flex justify-center py-12">
      <div class="animate-spin h-8 w-8 border-4 border-blue-500 rounded-full border-t-transparent"></div>
    </div>

    <template v-else-if="posting">
      <!-- Posting Info -->
      <div class="bg-white rounded-lg shadow p-6 mb-6">
        <div class="grid grid-cols-1 md:grid-cols-3 gap-6">
          <div>
            <p class="text-sm text-gray-500">Position</p>
            <p class="text-sm font-medium text-gray-900">{{ posting.position?.title || '-' }}</p>
          </div>
          <div>
            <p class="text-sm text-gray-500">Employment Type</p>
            <span :class="typeBadgeClass(posting.employment_type)" class="px-2 py-1 text-xs font-medium rounded-full">
              {{ formatType(posting.employment_type) }}
            </span>
          </div>
          <div>
            <p class="text-sm text-gray-500">Status</p>
            <span :class="statusBadgeClass(posting.status)" class="px-2 py-1 text-xs font-medium rounded-full">
              {{ posting.status }}
            </span>
          </div>
          <div>
            <p class="text-sm text-gray-500">Deadline</p>
            <p class="text-sm font-medium text-gray-900">{{ posting.deadline ? formatDate(posting.deadline) : '-' }}</p>
          </div>
          <div>
            <p class="text-sm text-gray-500">Slots</p>
            <p class="text-sm font-medium text-gray-900">{{ posting.slots ?? '-' }}</p>
          </div>
          <div>
            <p class="text-sm text-gray-500">Applications</p>
            <p class="text-sm font-medium text-gray-900">{{ posting.applications_count ?? 0 }}</p>
          </div>
        </div>
      </div>

      <!-- Description & Requirements -->
      <div class="grid grid-cols-1 md:grid-cols-2 gap-6 mb-6">
        <div class="bg-white rounded-lg shadow p-6">
          <h2 class="text-lg font-semibold text-gray-800 mb-3">Description</h2>
          <p class="text-sm text-gray-700 whitespace-pre-wrap">{{ posting.description || 'No description provided.' }}</p>
        </div>
        <div class="bg-white rounded-lg shadow p-6">
          <h2 class="text-lg font-semibold text-gray-800 mb-3">Requirements</h2>
          <p class="text-sm text-gray-700 whitespace-pre-wrap">{{ posting.requirements || 'No requirements listed.' }}</p>
        </div>
      </div>

      <!-- Applications List -->
      <div class="bg-white rounded-lg shadow overflow-hidden">
        <div class="px-6 py-4 border-b border-gray-200">
          <h2 class="text-lg font-semibold text-gray-800">Applications</h2>
        </div>

        <div v-if="applications.length === 0" class="p-8 text-center text-gray-500">
          No applications received yet.
        </div>

        <table v-else class="min-w-full divide-y divide-gray-200">
          <thead class="bg-gray-50">
            <tr>
              <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Applicant Name</th>
              <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Email</th>
              <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Status</th>
              <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Applied Date</th>
              <th class="px-6 py-3 text-right text-xs font-medium text-gray-500 uppercase tracking-wider">Actions</th>
            </tr>
          </thead>
          <tbody class="bg-white divide-y divide-gray-200">
            <tr v-for="app in applications" :key="app.id" class="hover:bg-gray-50">
              <td class="px-6 py-4 whitespace-nowrap text-sm font-medium text-gray-900">
                {{ app.applicant_name }}
              </td>
              <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-500">
                {{ app.applicant_email }}
              </td>
              <td class="px-6 py-4 whitespace-nowrap">
                <span :class="appStatusBadge(app.status)" class="px-2 py-1 text-xs font-medium rounded-full">
                  {{ formatAppStatus(app.status) }}
                </span>
              </td>
              <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-500">
                {{ formatDate(app.created_at) }}
              </td>
              <td class="px-6 py-4 whitespace-nowrap text-right text-sm">
                <router-link :to="`/hr/applications/${app.id}`" class="text-blue-600 hover:text-blue-800">View</router-link>
              </td>
            </tr>
          </tbody>
        </table>
      </div>
    </template>
  </div>
</template>

<script setup>
import { ref, computed, onMounted } from 'vue'
import { useRoute } from 'vue-router'
import { useAuthStore } from '@/stores/auth'
import api from '@/services/api'

const route = useRoute()
const auth = useAuthStore()

const loading = ref(true)
const actionLoading = ref(false)
const linkCopied = ref(false)
const posting = ref(null)
const applications = ref([])

const canManage = computed(() => auth.bypassesRbac || auth.hasPermission('manage_hr_job_postings'))

const formatType = (type) => {
  const map = { full_time: 'Full Time', part_time: 'Part Time', contract: 'Contract' }
  return map[type] || type
}

const typeBadgeClass = (type) => {
  const map = {
    full_time: 'bg-blue-100 text-blue-800',
    part_time: 'bg-purple-100 text-purple-800',
    contract: 'bg-orange-100 text-orange-800'
  }
  return map[type] || 'bg-gray-100 text-gray-800'
}

const statusBadgeClass = (status) => {
  const map = {
    draft: 'bg-gray-100 text-gray-800',
    published: 'bg-green-100 text-green-800',
    closed: 'bg-red-100 text-red-800'
  }
  return map[status] || 'bg-gray-100 text-gray-800'
}

const appStatusBadge = (status) => {
  const map = {
    submitted: 'bg-blue-100 text-blue-800',
    under_review: 'bg-yellow-100 text-yellow-800',
    shortlisted: 'bg-purple-100 text-purple-800',
    rejected: 'bg-red-100 text-red-800',
    hired: 'bg-green-100 text-green-800'
  }
  return map[status] || 'bg-gray-100 text-gray-800'
}

const formatAppStatus = (status) => {
  const map = {
    submitted: 'Submitted',
    under_review: 'Under Review',
    shortlisted: 'Shortlisted',
    rejected: 'Rejected',
    hired: 'Hired'
  }
  return map[status] || status
}

const formatDate = (dateStr) => {
  if (!dateStr) return '-'
  return new Date(dateStr).toLocaleDateString()
}

const loadData = async () => {
  loading.value = true
  try {
    const res = await api.get(`/hr/job-postings/${route.params.id}`)
    posting.value = res.data?.data
    applications.value = posting.value?.applications || []
  } catch (err) {
    console.error('Failed to load job posting:', err)
  } finally {
    loading.value = false
  }
}

const copyPublicLink = async () => {
  const url = `${window.location.origin}/careers/${posting.value.id}`
  await navigator.clipboard.writeText(url)
  linkCopied.value = true
  setTimeout(() => { linkCopied.value = false }, 2000)
}

const publishPosting = async () => {
  actionLoading.value = true
  try {
    await api.post(`/hr/job-postings/${posting.value.id}/publish`)
    await loadData()
  } catch (err) {
    console.error('Failed to publish posting:', err)
  } finally {
    actionLoading.value = false
  }
}

const closePosting = async () => {
  actionLoading.value = true
  try {
    await api.post(`/hr/job-postings/${posting.value.id}/close`)
    await loadData()
  } catch (err) {
    console.error('Failed to close posting:', err)
  } finally {
    actionLoading.value = false
  }
}

onMounted(loadData)
</script>
