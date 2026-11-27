<template>
  <div class="p-6">
    <!-- Header -->
    <div class="flex justify-between items-center mb-6">
      <div>
        <h1 class="text-2xl font-bold text-gray-800">Job Postings</h1>
        <p class="text-gray-500 mt-1">Manage recruitment and job postings</p>
      </div>
      <div class="flex space-x-3">
        <router-link
          v-if="canManage"
          to="/hr/interviews"
          class="border border-gray-300 text-gray-700 px-4 py-2 rounded-lg hover:bg-gray-50 transition-colors inline-flex items-center"
        >
          <svg class="h-4 w-4 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M8 7V3m8 4V3m-9 8h10M5 21h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v12a2 2 0 002 2z" />
          </svg>
          Interviews
        </router-link>
        <router-link
          v-if="canManage"
          to="/hr/recruitment/create"
          class="bg-blue-600 text-white px-4 py-2 rounded-lg hover:bg-blue-700 transition-colors"
        >
          + Create Posting
        </router-link>
      </div>
    </div>

    <!-- Filter Tabs -->
    <div class="bg-white rounded-lg shadow p-4 mb-6">
      <div class="flex space-x-1">
        <button
          v-for="tab in statusTabs"
          :key="tab.value"
          @click="activeTab = tab.value; loadData()"
          :class="[
            'px-4 py-2 text-sm font-medium rounded-lg transition-colors',
            activeTab === tab.value
              ? 'bg-blue-100 text-blue-700'
              : 'text-gray-600 hover:bg-gray-100'
          ]"
        >
          {{ tab.label }}
        </button>
      </div>
    </div>

    <!-- Loading -->
    <div v-if="loading" class="flex justify-center py-12">
      <div class="animate-spin h-8 w-8 border-4 border-blue-500 rounded-full border-t-transparent"></div>
    </div>

    <!-- Empty State -->
    <div v-else-if="postings.length === 0" class="bg-white rounded-lg shadow p-12 text-center">
      <svg class="mx-auto h-12 w-12 text-gray-400" fill="none" viewBox="0 0 24 24" stroke="currentColor">
        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M21 13.255A23.931 23.931 0 0112 15c-3.183 0-6.22-.62-9-1.745M16 6V4a2 2 0 00-2-2h-4a2 2 0 00-2 2v2m4 6h.01M5 20h14a2 2 0 002-2V8a2 2 0 00-2-2H5a2 2 0 00-2 2v10a2 2 0 002 2z" />
      </svg>
      <h3 class="mt-2 text-sm font-medium text-gray-900">No job postings found</h3>
      <p class="mt-1 text-sm text-gray-500">Get started by creating a new job posting.</p>
    </div>

    <!-- Table -->
    <div v-else class="bg-white rounded-lg shadow overflow-hidden">
      <table class="min-w-full divide-y divide-gray-200">
        <thead class="bg-gray-50">
          <tr>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Title</th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Position</th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Type</th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Status</th>
            <th class="px-6 py-3 text-center text-xs font-medium text-gray-500 uppercase tracking-wider">Slots</th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Deadline</th>
            <th class="px-6 py-3 text-center text-xs font-medium text-gray-500 uppercase tracking-wider">Applications</th>
            <th class="px-6 py-3 text-right text-xs font-medium text-gray-500 uppercase tracking-wider">Actions</th>
          </tr>
        </thead>
        <tbody class="bg-white divide-y divide-gray-200">
          <tr v-for="posting in postings" :key="posting.id" class="hover:bg-gray-50">
            <td class="px-6 py-4 whitespace-nowrap">
              <div class="text-sm font-medium text-gray-900">{{ posting.title }}</div>
            </td>
            <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-500">
              {{ posting.position?.title || '-' }}
            </td>
            <td class="px-6 py-4 whitespace-nowrap">
              <span :class="typeBadgeClass(posting.employment_type)" class="px-2 py-1 text-xs font-medium rounded-full">
                {{ formatType(posting.employment_type) }}
              </span>
            </td>
            <td class="px-6 py-4 whitespace-nowrap">
              <span :class="statusBadgeClass(posting.status)" class="px-2 py-1 text-xs font-medium rounded-full">
                {{ posting.status }}
              </span>
            </td>
            <td class="px-6 py-4 whitespace-nowrap text-center text-sm text-gray-500">
              {{ posting.slots ?? '-' }}
            </td>
            <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-500">
              {{ posting.deadline ? formatDate(posting.deadline) : '-' }}
            </td>
            <td class="px-6 py-4 whitespace-nowrap text-center text-sm text-gray-500">
              {{ posting.applications_count ?? 0 }}
            </td>
            <td class="px-6 py-4 whitespace-nowrap text-right text-sm space-x-2">
              <router-link :to="`/hr/recruitment/${posting.id}`" class="text-blue-600 hover:text-blue-800">View</router-link>
              <router-link v-if="canManage && posting.status === 'draft'" :to="`/hr/recruitment/${posting.id}/edit`" class="text-blue-600 hover:text-blue-800">Edit</router-link>
              <button v-if="canManage && posting.status === 'draft'" @click="publishPosting(posting)" class="text-green-600 hover:text-green-800">Publish</button>
              <button v-if="canManage && posting.status === 'published'" @click="closePosting(posting)" class="text-yellow-600 hover:text-yellow-800">Close</button>
              <button v-if="canManage && posting.status === 'draft'" @click="openDeleteModal(posting)" class="text-red-600 hover:text-red-800">Delete</button>
            </td>
          </tr>
        </tbody>
      </table>

      <!-- Pagination -->
      <div v-if="meta.last_page > 1" class="bg-white px-4 py-3 flex items-center justify-between border-t border-gray-200">
        <div class="text-sm text-gray-500">
          Showing {{ (meta.current_page - 1) * meta.per_page + 1 }} to {{ Math.min(meta.current_page * meta.per_page, meta.total) }} of {{ meta.total }}
        </div>
        <div class="flex space-x-2">
          <button @click="changePage(meta.current_page - 1)" :disabled="meta.current_page <= 1" class="px-3 py-1 border rounded text-sm disabled:opacity-50 hover:bg-gray-50">Previous</button>
          <button @click="changePage(meta.current_page + 1)" :disabled="meta.current_page >= meta.last_page" class="px-3 py-1 border rounded text-sm disabled:opacity-50 hover:bg-gray-50">Next</button>
        </div>
      </div>
    </div>

    <!-- Delete Confirmation -->
    <div v-if="showDeleteConfirm" class="fixed inset-0 z-50 flex items-center justify-center bg-black/50 backdrop-blur-sm" @click.self="showDeleteConfirm = false">
      <div class="bg-white rounded-lg shadow-xl w-full max-w-md mx-4 p-6">
        <h3 class="text-lg font-semibold text-gray-800 mb-2">Delete Job Posting</h3>
        <p class="text-gray-600 mb-6">Are you sure you want to delete <strong>{{ deletingPosting?.title }}</strong>?</p>
        <div v-if="deleteError" class="text-red-600 text-sm mb-4">{{ deleteError }}</div>
        <div class="flex justify-end space-x-3">
          <button @click="showDeleteConfirm = false" class="px-4 py-2 text-gray-700 border border-gray-300 rounded-lg hover:bg-gray-50">Cancel</button>
          <button @click="deletePosting" :disabled="deleting" class="px-4 py-2 bg-red-600 text-white rounded-lg hover:bg-red-700 disabled:opacity-50">
            {{ deleting ? 'Deleting...' : 'Delete' }}
          </button>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, computed, onMounted } from 'vue'
import { useAuthStore } from '@/stores/auth'
import api from '@/services/api'

const auth = useAuthStore()

const loading = ref(true)
const postings = ref([])
const meta = ref({})
const activeTab = ref('')
const page = ref(1)

const showDeleteConfirm = ref(false)
const deletingPosting = ref(null)
const deleting = ref(false)
const deleteError = ref('')

const statusTabs = [
  { label: 'All', value: '' },
  { label: 'Draft', value: 'draft' },
  { label: 'Published', value: 'published' },
  { label: 'Closed', value: 'closed' }
]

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

const formatDate = (dateStr) => {
  if (!dateStr) return '-'
  return new Date(dateStr).toLocaleDateString()
}

const loadData = async () => {
  loading.value = true
  try {
    const params = { page: page.value, per_page: 15 }
    if (activeTab.value) params.status = activeTab.value
    const response = await api.get('/hr/job-postings', { params })
    postings.value = response.data?.data || []
    meta.value = response.data?.meta || {}
  } catch (err) {
    console.error('Failed to load job postings:', err)
  } finally {
    loading.value = false
  }
}

const changePage = (p) => {
  page.value = p
  loadData()
}

const publishPosting = async (posting) => {
  try {
    await api.post(`/hr/job-postings/${posting.id}/publish`)
    loadData()
  } catch (err) {
    console.error('Failed to publish posting:', err)
  }
}

const closePosting = async (posting) => {
  try {
    await api.post(`/hr/job-postings/${posting.id}/close`)
    loadData()
  } catch (err) {
    console.error('Failed to close posting:', err)
  }
}

const openDeleteModal = (posting) => {
  deletingPosting.value = posting
  deleteError.value = ''
  showDeleteConfirm.value = true
}

const deletePosting = async () => {
  deleting.value = true
  deleteError.value = ''
  try {
    await api.delete(`/hr/job-postings/${deletingPosting.value.id}`)
    showDeleteConfirm.value = false
    loadData()
  } catch (err) {
    deleteError.value = err.response?.data?.message || 'Failed to delete posting'
  } finally {
    deleting.value = false
  }
}

onMounted(() => {
  loadData()
})
</script>
