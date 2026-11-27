<template>
  <div>
    <!-- Header -->
    <div class="flex flex-col sm:flex-row sm:items-center sm:justify-between gap-4 mb-6">
      <div>
        <h1 class="text-2xl font-bold text-gray-900">Support Tickets</h1>
        <p class="text-sm text-gray-500 mt-1">Manage platform support tickets</p>
      </div>
    </div>

    <!-- Statistics Cards -->
    <div v-if="stats" class="grid grid-cols-2 sm:grid-cols-4 gap-4 mb-6">
      <div class="bg-white rounded-xl border border-gray-200 p-4">
        <p class="text-xs font-medium text-gray-500 uppercase">Open</p>
        <p class="text-2xl font-bold text-blue-600 mt-1">{{ stats.by_status?.open || 0 }}</p>
      </div>
      <div class="bg-white rounded-xl border border-gray-200 p-4">
        <p class="text-xs font-medium text-gray-500 uppercase">In Progress</p>
        <p class="text-2xl font-bold text-amber-600 mt-1">{{ stats.by_status?.in_progress || 0 }}</p>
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
          <input v-model="filters.search" type="text" placeholder="Search by subject or user..." class="w-full px-3 py-2 border border-gray-300 rounded-lg text-sm focus:ring-2 focus:ring-blue-500 focus:border-blue-500" @input="debouncedSearch" />
        </div>
        <select v-model="filters.status" class="px-3 py-2 border border-gray-300 rounded-lg text-sm focus:ring-2 focus:ring-blue-500" @change="fetchTickets">
          <option value="">All Status</option>
          <option value="open">Open</option>
          <option value="in_progress">In Progress</option>
          <option value="resolved">Resolved</option>
          <option value="closed">Closed</option>
        </select>
        <select v-model="filters.category" class="px-3 py-2 border border-gray-300 rounded-lg text-sm focus:ring-2 focus:ring-blue-500" @change="fetchTickets">
          <option value="">All Categories</option>
          <option value="billing">Billing</option>
          <option value="technical_issue">Technical Issue</option>
          <option value="account">Account</option>
          <option value="feature_request">Feature Request</option>
          <option value="clinic_setup">Clinic Setup</option>
          <option value="subscription">Subscription</option>
          <option value="compliance">Compliance</option>
          <option value="bug_report">Bug Report</option>
          <option value="other">Other</option>
        </select>
        <select v-model="filters.priority" class="px-3 py-2 border border-gray-300 rounded-lg text-sm focus:ring-2 focus:ring-blue-500" @change="fetchTickets">
          <option value="">All Priorities</option>
          <option value="low">Low</option>
          <option value="normal">Normal</option>
          <option value="high">High</option>
          <option value="urgent">Urgent</option>
        </select>
        <select v-model="filters.assigned_to" class="px-3 py-2 border border-gray-300 rounded-lg text-sm focus:ring-2 focus:ring-blue-500" @change="fetchTickets">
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

      <div v-else-if="tickets.length === 0" class="text-center py-12">
        <svg class="mx-auto h-12 w-12 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M8 10h.01M12 10h.01M16 10h.01M9 16H5a2 2 0 01-2-2V6a2 2 0 012-2h14a2 2 0 012 2v8a2 2 0 01-2 2h-5l-5 5v-5z" />
        </svg>
        <h3 class="mt-2 text-sm font-medium text-gray-900">No tickets</h3>
        <p class="mt-1 text-sm text-gray-500">No support tickets match your filters.</p>
      </div>

      <table v-else class="min-w-full divide-y divide-gray-200">
        <thead class="bg-gray-50">
          <tr>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Subject</th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">User</th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Tenant / Clinic</th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Category</th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Status</th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Priority</th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Assigned</th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Last Message</th>
          </tr>
        </thead>
        <tbody class="bg-white divide-y divide-gray-200">
          <tr
            v-for="ticket in tickets"
            :key="ticket.id"
            @click="$router.push(`/support/tickets/${ticket.id}`)"
            class="hover:bg-gray-50 cursor-pointer"
          >
            <td class="px-6 py-4">
              <div class="flex items-center gap-2">
                <span v-if="ticket.unread_count > 0" class="h-2 w-2 rounded-full bg-blue-500 flex-shrink-0"></span>
                <div class="min-w-0">
                  <p class="text-sm font-medium text-gray-900 truncate">{{ ticket.subject }}</p>
                  <p v-if="ticket.latest_message" class="text-xs text-gray-500 truncate">{{ ticket.latest_message.message || 'Image' }}</p>
                </div>
              </div>
            </td>
            <td class="px-6 py-4 text-sm text-gray-700">{{ ticket.user?.name || 'Unknown' }}</td>
            <td class="px-6 py-4 text-sm text-gray-700">{{ ticket.tenant?.name || '-' }}</td>
            <td class="px-6 py-4">
              <span class="inline-flex items-center px-2 py-0.5 rounded text-xs font-medium bg-gray-100 text-gray-800">{{ formatCategory(ticket.category) }}</span>
            </td>
            <td class="px-6 py-4">
              <span :class="['inline-flex items-center px-2 py-0.5 rounded text-xs font-medium', statusClass(ticket.status)]">
                {{ formatStatus(ticket.status) }}
              </span>
            </td>
            <td class="px-6 py-4">
              <span :class="['inline-flex items-center px-2 py-0.5 rounded text-xs font-medium', priorityClass(ticket.priority)]">
                {{ ticket.priority }}
              </span>
            </td>
            <td class="px-6 py-4 text-sm text-gray-700">{{ ticket.assignee?.name || 'Unassigned' }}</td>
            <td class="px-6 py-4 text-xs text-gray-500">{{ ticket.last_message_at ? formatDate(ticket.last_message_at) : '-' }}</td>
          </tr>
        </tbody>
      </table>

      <!-- Pagination -->
      <div v-if="meta.last_page > 1" class="px-6 py-3 border-t border-gray-200 flex items-center justify-between">
        <p class="text-sm text-gray-500">Showing {{ tickets.length }} of {{ meta.total }}</p>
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
import { hrHelpdeskService } from '@/services/hrHelpdesk'

const tickets = ref([])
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
  searchTimeout = setTimeout(fetchTickets, 300)
}

async function fetchTickets(page = 1) {
  loading.value = true
  try {
    const params = { page, per_page: 15 }
    if (filters.value.search) params.search = filters.value.search
    if (filters.value.status) params.status = filters.value.status
    if (filters.value.category) params.category = filters.value.category
    if (filters.value.priority) params.priority = filters.value.priority
    if (filters.value.assigned_to) params.assigned_to = filters.value.assigned_to

    const response = await hrHelpdeskService.getTickets(params)
    if (response.success) {
      tickets.value = response.data
      meta.value = response.meta
    }
  } catch (error) {
    console.error('Failed to fetch tickets:', error)
  } finally {
    loading.value = false
  }
}

async function fetchStats() {
  try {
    const response = await hrHelpdeskService.getTicketStatistics()
    if (response.success) {
      stats.value = response.data
    }
  } catch (error) {
    console.error('Failed to fetch stats:', error)
  }
}

function changePage(page) {
  fetchTickets(page)
}

function statusClass(status) {
  const classes = {
    open: 'bg-blue-100 text-blue-800',
    in_progress: 'bg-amber-100 text-amber-800',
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

function formatCategory(category) {
  return category?.replace(/_/g, ' ').replace(/\b\w/g, l => l.toUpperCase()) || 'Other'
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
  fetchTickets()
  fetchStats()
})
</script>
