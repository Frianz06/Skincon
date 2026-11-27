<template>
  <div class="pb-20 lg:pb-0">
    <!-- Header -->
    <div class="flex flex-col sm:flex-row justify-between items-start sm:items-center gap-4 mb-6">
      <div>
        <h1 class="text-2xl lg:text-3xl font-bold text-gray-900">My Consultations</h1>
        <p class="text-gray-500 mt-1">Manage your online consultations with dermatologists</p>
      </div>
      <router-link
        to="/discover/dermatologists"
        class="flex items-center px-4 py-2.5 bg-blue-600 text-white font-semibold rounded-xl hover:bg-blue-700 transition-colors"
      >
        <svg class="h-5 w-5 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 4v16m8-8H4" />
        </svg>
        New Consultation
      </router-link>
    </div>

    <!-- Status Tabs -->
    <div class="flex gap-2 mb-6 overflow-x-auto pb-2">
      <button
        v-for="tab in statusTabs"
        :key="tab.value"
        @click="selectedStatus = tab.value"
        :class="[
          'px-4 py-2 rounded-lg font-medium whitespace-nowrap transition-colors',
          selectedStatus === tab.value
            ? 'bg-blue-600 text-white'
            : 'bg-gray-100 text-gray-600 hover:bg-gray-200'
        ]"
      >
        {{ tab.label }}
        <span v-if="getStatusCount(tab.value)" class="ml-1.5 px-1.5 py-0.5 text-xs rounded-full bg-white/20">
          {{ getStatusCount(tab.value) }}
        </span>
      </button>
    </div>

    <!-- Loading State -->
    <div v-if="loading" class="space-y-4">
      <div v-for="i in 3" :key="i" class="bg-white border border-gray-200 rounded-xl p-5 animate-pulse">
        <div class="flex items-center gap-4">
          <div class="h-12 w-12 rounded-full bg-gray-200"></div>
          <div class="flex-1">
            <div class="h-5 bg-gray-200 rounded w-1/3 mb-2"></div>
            <div class="h-4 bg-gray-200 rounded w-1/2"></div>
          </div>
        </div>
      </div>
    </div>

    <!-- Consultations List -->
    <div v-else-if="filteredConsultations.length" class="space-y-4">
      <div
        v-for="consultation in filteredConsultations"
        :key="consultation.id"
        @click="navigateToConsultation(consultation)"
        class="bg-white border border-gray-200 rounded-xl p-5 hover:shadow-md transition-shadow cursor-pointer"
      >
        <div class="flex items-start gap-4">
          <!-- Dermatologist Avatar -->
          <div class="h-12 w-12 rounded-full bg-gradient-to-br from-blue-500 to-blue-600 flex items-center justify-center flex-shrink-0">
            <span class="text-white font-bold">{{ getInitials(consultation.dermatologist?.name) }}</span>
          </div>

          <div class="flex-1 min-w-0">
            <div class="flex items-start justify-between gap-2">
              <div>
                <h3 class="font-semibold text-gray-900">
                  {{ consultation.dermatologist ? `Dr. ${consultation.dermatologist.name}` : 'Awaiting Assignment' }}
                </h3>
                <p class="text-sm text-gray-500">
                  {{ consultation.chief_complaint || 'Consultation' }}
                </p>
              </div>
              <div class="flex items-center gap-1.5 flex-shrink-0">
                <span
                  :class="[
                    'px-2.5 py-1 text-xs font-medium rounded-full',
                    getStatusStyles(consultation.status)
                  ]"
                >
                  {{ formatStatus(consultation.status) }}
                </span>
                <span
                  v-if="consultation.type"
                  :class="[
                    'px-2 py-0.5 text-xs font-medium rounded-full',
                    getTypeStyles(consultation.type)
                  ]"
                >
                  {{ formatConsultationType(consultation.type) }}
                </span>
              </div>
            </div>

            <!-- Last Message Preview -->
            <p v-if="consultation.last_message" class="text-sm text-gray-600 mt-2 line-clamp-1">
              {{ consultation.last_message.content }}
            </p>

            <div class="flex items-center justify-between mt-3">
              <span class="text-xs text-gray-400">{{ formatDate(consultation.updated_at) }}</span>
              
              <!-- Action Indicators -->
              <div class="flex items-center gap-2">
                <span v-if="consultation.status === 'assigned' && !consultation.is_paid" class="flex items-center text-xs text-amber-600 font-medium">
                  <svg class="h-4 w-4 mr-1" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8c-1.657 0-3 .895-3 2s1.343 2 3 2 3 .895 3 2-1.343 2-3 2m0-8c1.11 0 2.08.402 2.599 1M12 8V7m0 1v8m0 0v1m0-1c-1.11 0-2.08-.402-2.599-1M21 12a9 9 0 11-18 0 9 9 0 0118 0z" />
                  </svg>
                  Pay Now
                </span>
                <span v-if="consultation.unread_count" class="px-2 py-0.5 bg-blue-600 text-white text-xs font-medium rounded-full">
                  {{ consultation.unread_count }} new
                </span>
                <span v-if="consultation.has_diagnosis" class="flex items-center text-xs text-green-600">
                  <svg class="h-4 w-4 mr-1" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z" />
                  </svg>
                  Diagnosis Ready
                </span>
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>

    <!-- Empty State -->
    <div v-else class="bg-white border border-gray-200 rounded-xl p-12 text-center">
      <svg class="h-16 w-16 mx-auto text-gray-300 mb-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="1.5" d="M8 10h.01M12 10h.01M16 10h.01M9 16H5a2 2 0 01-2-2V6a2 2 0 012-2h14a2 2 0 012 2v8a2 2 0 01-2 2h-5l-5 5v-5z" />
      </svg>
      <h3 class="text-lg font-medium text-gray-900 mb-2">
        {{ selectedStatus === 'all' ? 'No consultations yet' : `No ${selectedStatus} consultations` }}
      </h3>
      <p class="text-gray-500 mb-6">Start a consultation with one of our dermatologists</p>
      <router-link
        to="/discover/dermatologists"
        class="inline-flex items-center px-6 py-3 bg-blue-600 text-white font-semibold rounded-xl hover:bg-blue-700 transition-colors"
      >
        Find a Dermatologist
      </router-link>
    </div>

    <!-- Pagination -->
    <div v-if="totalPages > 1" class="flex justify-center items-center gap-2 mt-8">
      <button
        @click="currentPage--"
        :disabled="currentPage === 1"
        class="p-2 rounded-lg border border-gray-300 disabled:opacity-50 disabled:cursor-not-allowed hover:bg-gray-50"
      >
        <svg class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 19l-7-7 7-7" />
        </svg>
      </button>
      <span class="text-gray-600">Page {{ currentPage }} of {{ totalPages }}</span>
      <button
        @click="currentPage++"
        :disabled="currentPage === totalPages"
        class="p-2 rounded-lg border border-gray-300 disabled:opacity-50 disabled:cursor-not-allowed hover:bg-gray-50"
      >
        <svg class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5l7 7-7 7" />
        </svg>
      </button>
    </div>
  </div>
</template>

<script setup>
import { ref, computed, watch, onMounted } from 'vue'
import { useRouter } from 'vue-router'
import api from '@/services/api'

const router = useRouter()

const consultations = ref([])
const loading = ref(true)
const selectedStatus = ref('all')
const currentPage = ref(1)
const totalPages = ref(1)
const statusCounts = ref({})

const statusTabs = [
  { label: 'All', value: 'all' },
  { label: 'Pending', value: 'pending' },
  { label: 'Awaiting Payment', value: 'assigned' },
  { label: 'In Progress', value: 'in_progress' },
  { label: 'Completed', value: 'completed' },
  { label: 'Cancelled', value: 'cancelled' }
]

const filteredConsultations = computed(() => {
  if (selectedStatus.value === 'all') {
    return consultations.value
  }
  return consultations.value.filter(c => c.status === selectedStatus.value)
})

function getInitials(name) {
  return name?.split(' ').map(n => n[0]).join('').toUpperCase().slice(0, 2) || 'DR'
}

function getStatusStyles(status) {
  const styles = {
    pending: 'bg-yellow-100 text-yellow-800',
    assigned: 'bg-amber-100 text-amber-800',
    in_progress: 'bg-purple-100 text-purple-800',
    completed: 'bg-green-100 text-green-800',
    cancelled: 'bg-red-100 text-red-800'
  }
  return styles[status] || 'bg-gray-100 text-gray-800'
}

function formatStatus(status) {
  return status?.replace(/_/g, ' ').replace(/\b\w/g, l => l.toUpperCase()) || 'Unknown'
}

function getTypeStyles(type) {
  const styles = { online_chat: 'bg-blue-100 text-blue-800', online_video: 'bg-purple-100 text-purple-800', in_person: 'bg-green-100 text-green-800' }
  return styles[type] || 'bg-gray-100 text-gray-800'
}

function formatConsultationType(type) {
  const labels = { online_chat: 'Chat', online_video: 'Video', in_person: 'In-Person' }
  return labels[type] || type || ''
}

function formatDate(dateStr) {
  const date = new Date(dateStr)
  const now = new Date()
  const diff = now - date

  if (diff < 60000) return 'Just now'
  if (diff < 3600000) return `${Math.floor(diff / 60000)}m ago`
  if (diff < 86400000) return `${Math.floor(diff / 3600000)}h ago`
  if (diff < 604800000) return `${Math.floor(diff / 86400000)}d ago`
  
  return date.toLocaleDateString('en-PH', { month: 'short', day: 'numeric' })
}

function getStatusCount(status) {
  if (status === 'all') return null
  return statusCounts.value[status] || null
}

function navigateToConsultation(consultation) {
  if (consultation.status === 'pending') {
    router.push(`/my-consultations/${consultation.id}`)
  } else if (consultation.status === 'assigned' && !consultation.is_paid) {
    router.push(`/my-consultations/${consultation.id}`)
  } else {
    router.push(`/my-consultations/${consultation.id}/chat`)
  }
}

async function loadConsultations() {
  try {
    loading.value = true
    const response = await api.get('/patient/consultations', {
      params: {
        page: currentPage.value,
        per_page: 20,
        status: selectedStatus.value !== 'all' ? selectedStatus.value : undefined
      }
    })
    if (response.data.success) {
      consultations.value = response.data.data.data || response.data.data
      totalPages.value = response.data.data.last_page || 1
      
      // Try to get status counts if available
      if (response.data.meta?.counts) {
        statusCounts.value = response.data.meta.counts
      }
    }
  } catch (err) {
    console.error('Failed to load consultations:', err)
  } finally {
    loading.value = false
  }
}

watch([selectedStatus, currentPage], () => {
  loadConsultations()
})

onMounted(() => {
  loadConsultations()
})
</script>
