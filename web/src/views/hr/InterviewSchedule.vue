<template>
  <div class="p-6">
    <!-- Header -->
    <div class="flex justify-between items-center mb-6">
      <div>
        <router-link to="/hr/recruitment" class="text-blue-600 hover:text-blue-800 text-sm mb-2 inline-flex items-center">
          <svg class="h-4 w-4 mr-1" fill="none" viewBox="0 0 24 24" stroke="currentColor"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 19l-7-7 7-7" /></svg>
          Back to Job Postings
        </router-link>
        <h1 class="text-2xl font-bold text-gray-800">Interview Schedule</h1>
        <p class="text-gray-500 mt-1">Upcoming and past interviews</p>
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
    <div v-else-if="Object.keys(groupedInterviews).length === 0" class="bg-white rounded-lg shadow p-12 text-center">
      <svg class="mx-auto h-12 w-12 text-gray-400" fill="none" viewBox="0 0 24 24" stroke="currentColor">
        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M8 7V3m8 4V3m-9 8h10M5 21h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v12a2 2 0 002 2z" />
      </svg>
      <h3 class="mt-2 text-sm font-medium text-gray-900">No interviews found</h3>
      <p class="mt-1 text-sm text-gray-500">Interviews will appear here once they are scheduled.</p>
    </div>

    <!-- Grouped by Date -->
    <div v-else class="space-y-6">
      <div v-for="(interviews, date) in groupedInterviews" :key="date">
        <h2 class="text-lg font-semibold text-gray-800 mb-3">{{ formatGroupDate(date) }}</h2>
        <div class="space-y-3">
          <div v-for="interview in interviews" :key="interview.id" class="bg-white rounded-lg shadow p-5 hover:shadow-md transition-shadow">
            <div class="flex justify-between items-start">
              <div class="grid grid-cols-1 md:grid-cols-5 gap-4 flex-1">
                <div>
                  <p class="text-sm text-gray-500">Applicant</p>
                  <router-link
                    v-if="interview.application"
                    :to="`/hr/applications/${interview.application.id}`"
                    class="text-sm font-medium text-blue-600 hover:text-blue-800"
                  >
                    {{ interview.application?.applicant_name || '-' }}
                  </router-link>
                  <p v-else class="text-sm font-medium text-gray-900">-</p>
                </div>
                <div>
                  <p class="text-sm text-gray-500">Job Posting</p>
                  <p class="text-sm font-medium text-gray-900">{{ interview.application?.job_posting?.title || '-' }}</p>
                </div>
                <div>
                  <p class="text-sm text-gray-500">Time</p>
                  <p class="text-sm font-medium text-gray-900">{{ formatTime(interview.scheduled_at) }}</p>
                </div>
                <div>
                  <p class="text-sm text-gray-500">Type</p>
                  <span :class="typeBadge(interview.type)" class="px-2 py-1 text-xs font-medium rounded-full">
                    {{ formatType(interview.type) }}
                  </span>
                </div>
                <div>
                  <p class="text-sm text-gray-500">Interviewer</p>
                  <p class="text-sm font-medium text-gray-900">{{ interview.interviewer?.name || '-' }}</p>
                </div>
              </div>
              <span :class="statusBadge(interview.status)" class="px-2 py-1 text-xs font-medium rounded-full ml-4">
                {{ interview.status }}
              </span>
            </div>
          </div>
        </div>
      </div>
    </div>

    <!-- Pagination -->
    <div v-if="meta.last_page > 1" class="bg-white rounded-lg shadow px-4 py-3 flex items-center justify-between mt-6">
      <div class="text-sm text-gray-500">
        Showing {{ (meta.current_page - 1) * meta.per_page + 1 }} to {{ Math.min(meta.current_page * meta.per_page, meta.total) }} of {{ meta.total }}
      </div>
      <div class="flex space-x-2">
        <button @click="changePage(meta.current_page - 1)" :disabled="meta.current_page <= 1" class="px-3 py-1 border rounded text-sm disabled:opacity-50 hover:bg-gray-50">Previous</button>
        <button @click="changePage(meta.current_page + 1)" :disabled="meta.current_page >= meta.last_page" class="px-3 py-1 border rounded text-sm disabled:opacity-50 hover:bg-gray-50">Next</button>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, computed, onMounted } from 'vue'
import api from '@/services/api'

const loading = ref(true)
const allInterviews = ref([])
const meta = ref({})
const activeTab = ref('')
const page = ref(1)

const statusTabs = [
  { label: 'All', value: '' },
  { label: 'Scheduled', value: 'scheduled' },
  { label: 'Completed', value: 'completed' },
  { label: 'Cancelled', value: 'cancelled' }
]

const groupedInterviews = computed(() => {
  const groups = {}
  for (const interview of allInterviews.value) {
    const date = interview.scheduled_at ? interview.scheduled_at.substring(0, 10) : 'Unknown'
    if (!groups[date]) groups[date] = []
    groups[date].push(interview)
  }
  // Sort groups by date descending
  const sorted = {}
  Object.keys(groups).sort().reverse().forEach(key => {
    sorted[key] = groups[key]
  })
  return sorted
})

const formatGroupDate = (dateStr) => {
  if (dateStr === 'Unknown') return 'Unknown Date'
  const date = new Date(dateStr + 'T00:00:00')
  const today = new Date()
  today.setHours(0, 0, 0, 0)
  const tomorrow = new Date(today)
  tomorrow.setDate(tomorrow.getDate() + 1)

  if (date.getTime() === today.getTime()) return 'Today'
  if (date.getTime() === tomorrow.getTime()) return 'Tomorrow'
  return date.toLocaleDateString(undefined, { weekday: 'long', year: 'numeric', month: 'long', day: 'numeric' })
}

const formatTime = (dateStr) => {
  if (!dateStr) return '-'
  return new Date(dateStr).toLocaleTimeString(undefined, { hour: '2-digit', minute: '2-digit' })
}

const formatType = (type) => {
  const map = { in_person: 'In Person', video: 'Video', phone: 'Phone' }
  return map[type] || type
}

const typeBadge = (type) => {
  const map = {
    in_person: 'bg-blue-100 text-blue-800',
    video: 'bg-purple-100 text-purple-800',
    phone: 'bg-green-100 text-green-800'
  }
  return map[type] || 'bg-gray-100 text-gray-800'
}

const statusBadge = (status) => {
  const map = {
    scheduled: 'bg-blue-100 text-blue-800',
    completed: 'bg-green-100 text-green-800',
    cancelled: 'bg-red-100 text-red-800'
  }
  return map[status] || 'bg-gray-100 text-gray-800'
}

const loadData = async () => {
  loading.value = true
  try {
    const params = { page: page.value, per_page: 30 }
    if (activeTab.value) params.status = activeTab.value
    const response = await api.get('/hr/interviews', { params })
    allInterviews.value = response.data?.data || []
    meta.value = response.data?.meta || {}
  } catch (err) {
    console.error('Failed to load interviews:', err)
  } finally {
    loading.value = false
  }
}

const changePage = (p) => {
  page.value = p
  loadData()
}

onMounted(loadData)
</script>
