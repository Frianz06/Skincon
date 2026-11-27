<template>
  <div>
    <div class="mb-8">
      <h1 class="text-3xl font-bold text-gray-900">Credential Submissions</h1>
      <p class="mt-2 text-sm text-gray-600">Review and manage dermatologist and clinic verification requests</p>
    </div>

    <!-- Tabs for Credential Type -->
    <div class="border-b border-gray-200 mb-6">
      <nav class="-mb-px flex space-x-8">
        <button
          @click="filterType = ''"
          :class="[
            'py-4 px-1 border-b-2 font-medium text-sm transition-colors',
            filterType === ''
              ? 'border-blue-500 text-blue-600'
              : 'border-transparent text-gray-500 hover:text-gray-700 hover:border-gray-300'
          ]"
        >
          All
        </button>
        <button
          @click="filterType = 'dermatologist'"
          :class="[
            'py-4 px-1 border-b-2 font-medium text-sm transition-colors',
            filterType === 'dermatologist'
              ? 'border-blue-500 text-blue-600'
              : 'border-transparent text-gray-500 hover:text-gray-700 hover:border-gray-300'
          ]"
        >
          Dermatologists
        </button>
        <button
          @click="filterType = 'clinic'"
          :class="[
            'py-4 px-1 border-b-2 font-medium text-sm transition-colors',
            filterType === 'clinic'
              ? 'border-blue-500 text-blue-600'
              : 'border-transparent text-gray-500 hover:text-gray-700 hover:border-gray-300'
          ]"
        >
          Clinics
        </button>
      </nav>
    </div>

    <!-- Filter and Search -->
    <div class="bg-white border border-gray-200 rounded-xl shadow-sm p-6 mb-6">
      <div class="flex flex-col sm:flex-row gap-4">
        <div class="flex-1">
          <label for="search" class="sr-only">Search</label>
          <div class="relative">
            <div class="absolute inset-y-0 left-0 pl-3 flex items-center pointer-events-none">
              <svg class="h-5 w-5 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M21 21l-6-6m2-5a7 7 0 11-14 0 7 7 0 0114 0z" />
              </svg>
            </div>
            <input v-model="searchQuery" type="text" id="search" class="block w-full pl-10 pr-3 py-2.5 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent transition" :placeholder="filterType === 'clinic' ? 'Search by clinic name or owner...' : 'Search by name, email, or license number...'" />
          </div>
        </div>
        <div class="sm:w-48">
          <label for="status" class="sr-only">Status</label>
          <select v-model="filterStatus" id="status" class="block w-full px-3 py-2.5 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent transition bg-white">
            <option value="">All Status</option>
            <option value="pending">Pending</option>
            <option value="under_review">Under Review</option>
            <option value="approved">Approved</option>
            <option value="rejected">Rejected</option>
          </select>
        </div>
      </div>
    </div>

    <!-- Submissions Table -->
    <div class="bg-white border border-gray-200 rounded-xl shadow-sm overflow-hidden">
      <div v-if="loading" class="p-12 text-center">
        <svg class="animate-spin h-8 w-8 text-blue-600 mx-auto" fill="none" viewBox="0 0 24 24">
          <circle class="opacity-25" cx="12" cy="12" r="10" stroke="currentColor" stroke-width="4"></circle>
          <path class="opacity-75" fill="currentColor" d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4zm2 5.291A7.962 7.962 0 014 12H0c0 3.042 1.135 5.824 3 7.938l3-2.647z"></path>
        </svg>
        <p class="mt-2 text-sm text-gray-600">Loading submissions...</p>
      </div>

      <div v-else-if="filteredSubmissions.length > 0" class="overflow-x-auto">
        <table class="min-w-full divide-y divide-gray-200">
          <thead class="bg-gray-50">
            <tr>
              <th class="px-6 py-3 text-left text-xs font-medium text-gray-700 uppercase tracking-wider">
                {{ filterType === 'clinic' ? 'Clinic' : 'Applicant' }}
              </th>
              <th class="px-6 py-3 text-left text-xs font-medium text-gray-700 uppercase tracking-wider">Contact</th>
              <th class="px-6 py-3 text-left text-xs font-medium text-gray-700 uppercase tracking-wider">Type</th>
              <th class="px-6 py-3 text-left text-xs font-medium text-gray-700 uppercase tracking-wider">
                {{ filterType === 'clinic' ? 'Business Reg' : 'PRC License' }}
              </th>
              <th class="px-6 py-3 text-left text-xs font-medium text-gray-700 uppercase tracking-wider">Status</th>
              <th class="px-6 py-3 text-left text-xs font-medium text-gray-700 uppercase tracking-wider">Submitted</th>
              <th class="px-6 py-3 text-right text-xs font-medium text-gray-700 uppercase tracking-wider">Action</th>
            </tr>
          </thead>
          <tbody class="bg-white divide-y divide-gray-200">
            <tr v-for="submission in filteredSubmissions" :key="submission.id" class="hover:bg-gray-50 transition-colors">
              <td class="px-6 py-4">
                <div class="flex items-center">
                  <div class="flex-shrink-0 h-10 w-10">
                    <div :class="[
                      'h-10 w-10 rounded-full flex items-center justify-center shadow-sm',
                      submission.credential_type === 'clinic' 
                        ? 'bg-gradient-to-br from-green-500 to-green-600' 
                        : 'bg-gradient-to-br from-blue-500 to-blue-600'
                    ]">
                      <span v-if="submission.credential_type === 'clinic'" class="text-white">
                        <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 21V5a2 2 0 00-2-2H7a2 2 0 00-2 2v16m14 0h2m-2 0h-5m-9 0H3m2 0h5M9 7h1m-1 4h1m4-4h1m-1 4h1m-5 10v-5a1 1 0 011-1h2a1 1 0 011 1v5m-4 0h4" />
                        </svg>
                      </span>
                      <span v-else class="text-white font-semibold text-sm">{{ getInitials(submission.user?.name) }}</span>
                    </div>
                  </div>
                  <div class="ml-4">
                    <div class="text-sm font-medium text-gray-900">
                      {{ submission.credential_type === 'clinic' ? submission.clinic?.name : submission.user?.name }}
                    </div>
                    <div class="text-xs text-gray-500">
                      {{ submission.credential_type === 'clinic' ? 'Owner: ' + submission.user?.name : 'ID: ' + submission.user?.id }}
                    </div>
                  </div>
                </div>
              </td>
              <td class="px-6 py-4">
                <div class="text-sm text-gray-900">{{ submission.user?.email }}</div>
                <div class="text-xs text-gray-500">{{ submission.user?.phone_number }}</div>
              </td>
              <td class="px-6 py-4 whitespace-nowrap">
                <span :class="[
                  'inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-medium',
                  submission.credential_type === 'clinic' 
                    ? 'bg-green-100 text-green-800' 
                    : 'bg-purple-100 text-purple-800'
                ]">
                  {{ submission.credential_type === 'clinic' ? 'Clinic' : 'Dermatologist' }}
                </span>
              </td>
              <td class="px-6 py-4 whitespace-nowrap">
                <div class="text-sm font-mono text-gray-900">
                  {{ submission.credential_type === 'clinic' ? (submission.business_registration_number || 'N/A') : submission.prc_license_number }}
                </div>
              </td>
              <td class="px-6 py-4 whitespace-nowrap">
                <span :class="getStatusClass(submission.status)" class="inline-flex items-center px-3 py-1 rounded-full text-xs font-semibold">
                  <span :class="getStatusDotClass(submission.status)" class="w-2 h-2 rounded-full mr-2"></span>
                  {{ formatStatus(submission.status) }}
                </span>
              </td>
              <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-600">
                {{ formatDate(submission.created_at) }}
              </td>
              <td class="px-6 py-4 whitespace-nowrap text-right">
                <router-link :to="`/credentials/${submission.id}`" class="inline-flex items-center px-4 py-2 text-sm font-medium text-blue-600 hover:text-blue-700 bg-blue-50 hover:bg-blue-100 rounded-lg transition-colors">
                  Review
                  <svg class="ml-2 h-4 w-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5l7 7-7 7" />
                  </svg>
                </router-link>
              </td>
            </tr>
          </tbody>
        </table>
      </div>

      <div v-else class="p-12 text-center">
        <svg class="mx-auto h-16 w-16 text-gray-400 mb-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z" />
        </svg>
        <p class="text-base font-medium text-gray-900 mb-1">No submissions found</p>
        <p class="text-sm text-gray-500">No credential submissions match your filters</p>
      </div>

      <!-- Pagination -->
      <div v-if="meta.total > 0" class="px-6 py-4 border-t border-gray-200 bg-gray-50">
        <div class="flex items-center justify-between">
          <div class="text-sm text-gray-700">
            Showing <span class="font-medium">{{ meta.from }}</span> to <span class="font-medium">{{ meta.to }}</span> of <span class="font-medium">{{ meta.total }}</span> results
          </div>
          <div class="flex gap-2">
            <button @click="goToPage(meta.current_page - 1)" :disabled="!meta.prev_page_url" class="px-4 py-2 text-sm font-medium text-gray-700 bg-white border border-gray-300 rounded-lg hover:bg-gray-50 disabled:opacity-50 disabled:cursor-not-allowed transition-colors">
              Previous
            </button>
            <button @click="goToPage(meta.current_page + 1)" :disabled="!meta.next_page_url" class="px-4 py-2 text-sm font-medium text-gray-700 bg-white border border-gray-300 rounded-lg hover:bg-gray-50 disabled:opacity-50 disabled:cursor-not-allowed transition-colors">
              Next
            </button>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, computed, onMounted, watch } from 'vue'
import { credentialService } from '@/services'

const submissions = ref([])
const loading = ref(false)
const searchQuery = ref('')
const filterStatus = ref('')
const filterType = ref('')
const meta = ref({
  current_page: 1,
  from: 0,
  to: 0,
  total: 0,
  prev_page_url: null,
  next_page_url: null
})

const filteredSubmissions = computed(() => {
  let result = submissions.value
  
  if (searchQuery.value) {
    const query = searchQuery.value.toLowerCase()
    result = result.filter(sub => {
      if (sub.credential_type === 'clinic') {
        return (
          sub.clinic?.name?.toLowerCase().includes(query) ||
          sub.user?.name?.toLowerCase().includes(query) ||
          sub.user?.email?.toLowerCase().includes(query)
        )
      }
      return (
        sub.user?.name?.toLowerCase().includes(query) ||
        sub.user?.email?.toLowerCase().includes(query) ||
        sub.prc_license_number?.toLowerCase().includes(query)
      )
    })
  }
  
  return result
})

const getInitials = (name) => {
  if (!name) return '??'
  return name.split(' ').map(n => n[0]).join('').toUpperCase().slice(0, 2)
}

const getStatusClass = (status) => {
  const classes = {
    pending: 'bg-yellow-100 text-yellow-800',
    under_review: 'bg-blue-100 text-blue-800',
    approved: 'bg-green-100 text-green-800',
    rejected: 'bg-red-100 text-red-800'
  }
  return classes[status] || 'bg-gray-100 text-gray-800'
}

const getStatusDotClass = (status) => {
  const classes = {
    pending: 'bg-yellow-600',
    under_review: 'bg-blue-600',
    approved: 'bg-green-600',
    rejected: 'bg-red-600'
  }
  return classes[status] || 'bg-gray-600'
}

const formatStatus = (status) => {
  if (!status) return ''
  return status.replace(/_/g, ' ').replace(/\b\w/g, c => c.toUpperCase())
}

const formatDate = (dateString) => {
  if (!dateString) return 'N/A'
  const date = new Date(dateString)
  if (isNaN(date.getTime())) return 'Invalid date'
  return new Intl.DateTimeFormat('en-US', {
    month: 'short',
    day: 'numeric',
    year: 'numeric',
    hour: '2-digit',
    minute: '2-digit'
  }).format(date)
}

const fetchSubmissions = async (page = 1) => {
  loading.value = true
  try {
    const params = { page, per_page: 15 }
    if (filterStatus.value) {
      params.status = filterStatus.value
    }
    if (filterType.value) {
      params.credential_type = filterType.value
    }
    
    const response = await credentialService.getSubmissions(params)
    console.log(response.data)
    if (response) {
      submissions.value = response.data
      meta.value = response.meta || {}
    }
  } catch (error) {
    console.error('Error fetching submissions:', error)
  } finally {
    loading.value = false
  }
}

const goToPage = (page) => {
  if (page >= 1 && page <= meta.value.last_page) {
    fetchSubmissions(page)
  }
}

watch([filterStatus, filterType], () => {
  fetchSubmissions()
})

onMounted(() => {
  fetchSubmissions()
})
</script>
