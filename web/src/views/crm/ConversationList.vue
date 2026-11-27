<template>
  <div>
    <!-- Header -->
    <div class="flex flex-col sm:flex-row sm:items-center sm:justify-between gap-4 mb-6">
      <div>
        <h1 class="text-2xl font-bold text-gray-900">Support Conversations</h1>
        <p class="text-sm text-gray-500 mt-1">Manage customer support tickets</p>
      </div>
    </div>

    <!-- Statistics Cards -->
    <div v-if="stats" class="grid grid-cols-2 sm:grid-cols-4 gap-4 mb-6">
      <div class="bg-white rounded-xl border border-gray-200 p-4">
        <p class="text-xs font-medium text-gray-500 uppercase">Open</p>
        <p class="text-2xl font-bold text-blue-600 mt-1">{{ (stats.by_status?.open || 0) + (stats.by_status?.awaiting_staff || 0) + (stats.by_status?.awaiting_patient || 0) }}</p>
      </div>
      <div class="bg-white rounded-xl border border-gray-200 p-4">
        <p class="text-xs font-medium text-gray-500 uppercase">Awaiting Staff</p>
        <p class="text-2xl font-bold text-amber-600 mt-1">{{ stats.by_status?.awaiting_staff || 0 }}</p>
      </div>
      <div class="bg-white rounded-xl border border-gray-200 p-4">
        <p class="text-xs font-medium text-gray-500 uppercase">Unassigned</p>
        <p class="text-2xl font-bold text-red-600 mt-1">{{ stats.unassigned || 0 }}</p>
      </div>
      <div class="bg-white rounded-xl border border-gray-200 p-4">
        <p class="text-xs font-medium text-gray-500 uppercase">Avg Resolution</p>
        <p class="text-2xl font-bold text-green-600 mt-1">{{ stats.avg_resolution_hours || 0 }}h</p>
      </div>
    </div>

    <!-- Filters -->
    <div class="bg-white rounded-xl border border-gray-200 p-4 mb-4">
      <div class="flex flex-wrap gap-3">
        <div class="flex-1 min-w-[200px]">
          <input v-model="filters.search" type="text" placeholder="Search by subject or patient..." class="w-full px-3 py-2 border border-gray-300 rounded-lg text-sm focus:ring-2 focus:ring-blue-500 focus:border-blue-500" @input="debouncedSearch" />
        </div>
        <select v-model="filters.status" class="px-3 py-2 border border-gray-300 rounded-lg text-sm focus:ring-2 focus:ring-blue-500" @change="fetchConversations">
          <option value="">All Status</option>
          <option value="open">Open</option>
          <option value="awaiting_staff">Awaiting Staff</option>
          <option value="awaiting_patient">Awaiting Patient</option>
          <option value="resolved">Resolved</option>
          <option value="closed">Closed</option>
        </select>
        <select v-model="filters.category" class="px-3 py-2 border border-gray-300 rounded-lg text-sm focus:ring-2 focus:ring-blue-500" @change="fetchConversations">
          <option value="">All Categories</option>
          <option value="general">General</option>
          <option value="order">Order</option>
          <option value="consultation">Consultation</option>
          <option value="appointment">Appointment</option>
          <option value="product">Product</option>
          <option value="billing">Billing</option>
          <option value="complaint">Complaint</option>
          <option value="other">Other</option>
        </select>
        <select v-model="filters.priority" class="px-3 py-2 border border-gray-300 rounded-lg text-sm focus:ring-2 focus:ring-blue-500" @change="fetchConversations">
          <option value="">All Priorities</option>
          <option value="low">Low</option>
          <option value="normal">Normal</option>
          <option value="high">High</option>
          <option value="urgent">Urgent</option>
        </select>
        <select v-model="filters.assigned_to" class="px-3 py-2 border border-gray-300 rounded-lg text-sm focus:ring-2 focus:ring-blue-500" @change="fetchConversations">
          <option value="">All Assignments</option>
          <option value="unassigned">Unassigned</option>
        </select>
      </div>
    </div>

    <!-- Table -->
    <div class="bg-white rounded-xl border border-gray-200 overflow-hidden">
      <div v-if="loading" class="flex items-center justify-center py-12">
        <div class="animate-spin rounded-full h-8 w-8 border-b-2 border-blue-600"></div>
      </div>

      <div v-else-if="conversations.length === 0" class="text-center py-12">
        <svg class="mx-auto h-12 w-12 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M8 10h.01M12 10h.01M16 10h.01M9 16H5a2 2 0 01-2-2V6a2 2 0 012-2h14a2 2 0 012 2v8a2 2 0 01-2 2h-5l-5 5v-5z" />
        </svg>
        <h3 class="mt-2 text-sm font-medium text-gray-900">No conversations</h3>
        <p class="mt-1 text-sm text-gray-500">No support conversations match your filters.</p>
      </div>

      <table v-else class="min-w-full divide-y divide-gray-200">
        <thead class="bg-gray-50">
          <tr>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Subject</th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Patient</th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Category</th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Status</th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Priority</th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Assigned</th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Last Message</th>
          </tr>
        </thead>
        <tbody class="bg-white divide-y divide-gray-200">
          <tr
            v-for="conv in conversations"
            :key="conv.id"
            @click="$router.push(`/crm/conversations/${conv.id}`)"
            class="hover:bg-gray-50 cursor-pointer"
          >
            <td class="px-6 py-4">
              <div class="flex items-center gap-2">
                <span v-if="conv.unread_count > 0" class="h-2 w-2 rounded-full bg-blue-500 flex-shrink-0"></span>
                <div class="min-w-0">
                  <p class="text-sm font-medium text-gray-900 truncate">{{ conv.subject }}</p>
                  <p v-if="conv.latest_message" class="text-xs text-gray-500 truncate">{{ conv.latest_message.message || 'Image' }}</p>
                </div>
              </div>
            </td>
            <td class="px-6 py-4 text-sm text-gray-700">{{ conv.user?.name || 'Unknown' }}</td>
            <td class="px-6 py-4">
              <span class="inline-flex items-center px-2 py-0.5 rounded text-xs font-medium bg-gray-100 text-gray-800 capitalize">{{ conv.category }}</span>
            </td>
            <td class="px-6 py-4">
              <span :class="['inline-flex items-center px-2 py-0.5 rounded text-xs font-medium', statusClass(conv.status)]">
                {{ formatStatus(conv.status) }}
              </span>
            </td>
            <td class="px-6 py-4">
              <span :class="['inline-flex items-center px-2 py-0.5 rounded text-xs font-medium', priorityClass(conv.priority)]">
                {{ conv.priority }}
              </span>
            </td>
            <td class="px-6 py-4 text-sm text-gray-700">{{ conv.assignee?.name || 'Unassigned' }}</td>
            <td class="px-6 py-4 text-xs text-gray-500">{{ conv.last_message_at ? formatDate(conv.last_message_at) : '-' }}</td>
          </tr>
        </tbody>
      </table>

      <!-- Pagination -->
      <div v-if="meta.last_page > 1" class="px-6 py-3 border-t border-gray-200 flex items-center justify-between">
        <p class="text-sm text-gray-500">Showing {{ conversations.length }} of {{ meta.total }}</p>
        <div class="flex gap-2">
          <button @click="changePage(meta.current_page - 1)" :disabled="meta.current_page <= 1" class="px-3 py-1.5 text-sm border border-gray-300 rounded-lg disabled:opacity-50 hover:bg-gray-50">Previous</button>
          <button @click="changePage(meta.current_page + 1)" :disabled="meta.current_page >= meta.last_page" class="px-3 py-1.5 text-sm border border-gray-300 rounded-lg disabled:opacity-50 hover:bg-gray-50">Next</button>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import { supportChatService } from '@/services/supportChat'

const conversations = ref([])
const loading = ref(true)
const stats = ref(null)
const meta = ref({ current_page: 1, last_page: 1, total: 0 })

const filters = ref({
  search: '',
  status: '',
  category: '',
  priority: '',
  assigned_to: '',
})

let searchTimeout = null

function debouncedSearch() {
  clearTimeout(searchTimeout)
  searchTimeout = setTimeout(fetchConversations, 300)
}

async function fetchConversations(page = 1) {
  loading.value = true
  try {
    const params = { page, per_page: 15 }
    if (filters.value.search) params.search = filters.value.search
    if (filters.value.status) params.status = filters.value.status
    if (filters.value.category) params.category = filters.value.category
    if (filters.value.priority) params.priority = filters.value.priority
    if (filters.value.assigned_to) params.assigned_to = filters.value.assigned_to

    const response = await supportChatService.getConversations(params)
    if (response.success) {
      conversations.value = response.data
      meta.value = response.meta
    }
  } catch (error) {
    console.error('Failed to fetch conversations:', error)
  } finally {
    loading.value = false
  }
}

async function fetchStats() {
  try {
    const response = await supportChatService.getConversationStatistics()
    if (response.success) {
      stats.value = response.data
    }
  } catch (error) {
    console.error('Failed to fetch stats:', error)
  }
}

function changePage(page) {
  fetchConversations(page)
}

function statusClass(status) {
  const classes = {
    open: 'bg-blue-100 text-blue-800',
    awaiting_staff: 'bg-amber-100 text-amber-800',
    awaiting_patient: 'bg-purple-100 text-purple-800',
    resolved: 'bg-green-100 text-green-800',
    closed: 'bg-gray-100 text-gray-800',
  }
  return classes[status] || 'bg-gray-100 text-gray-800'
}

function priorityClass(priority) {
  const classes = {
    low: 'bg-gray-100 text-gray-700',
    normal: 'bg-blue-100 text-blue-700',
    high: 'bg-orange-100 text-orange-700',
    urgent: 'bg-red-100 text-red-700',
  }
  return classes[priority] || 'bg-gray-100 text-gray-700'
}

function formatStatus(status) {
  return status?.replace(/_/g, ' ').replace(/\b\w/g, l => l.toUpperCase()) || 'Unknown'
}

function formatDate(dateStr) {
  const date = new Date(dateStr)
  const now = new Date()
  const diff = now - date
  if (diff < 60000) return 'Just now'
  if (diff < 3600000) return `${Math.floor(diff / 60000)}m ago`
  if (diff < 86400000) return `${Math.floor(diff / 3600000)}h ago`
  return date.toLocaleDateString('en-PH', { month: 'short', day: 'numeric' })
}

onMounted(() => {
  fetchConversations()
  fetchStats()
})
</script>
