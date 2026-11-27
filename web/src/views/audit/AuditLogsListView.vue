<template>
  <div class="p-6">
    <!-- Header -->
    <div class="flex flex-col md:flex-row md:items-center md:justify-between mb-6 gap-4">
      <div>
        <h1 class="text-2xl font-bold text-gray-900">Audit Logs</h1>
        <p class="text-sm text-gray-600 mt-1">Track all system activities and changes</p>
      </div>
      <button
        @click="exportLogs"
        :disabled="exporting"
        class="bg-gray-100 text-gray-700 px-4 py-2 rounded-lg hover:bg-gray-200 flex items-center gap-2 transition-colors disabled:opacity-50"
      >
        <svg v-if="exporting" class="animate-spin h-5 w-5" fill="none" viewBox="0 0 24 24">
          <circle class="opacity-25" cx="12" cy="12" r="10" stroke="currentColor" stroke-width="4"></circle>
          <path class="opacity-75" fill="currentColor" d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4zm2 5.291A7.962 7.962 0 014 12H0c0 3.042 1.135 5.824 3 7.938l3-2.647z"></path>
        </svg>
        <svg v-else class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 16v1a3 3 0 003 3h10a3 3 0 003-3v-1m-4-4l-4 4m0 0l-4-4m4 4V4" />
        </svg>
        Export CSV
      </button>
    </div>

    <!-- Statistics Cards -->
    <div v-if="statistics" class="grid grid-cols-1 md:grid-cols-4 gap-4 mb-6">
      <div class="bg-white border border-gray-200 rounded-xl p-4">
        <div class="text-sm text-gray-600">Total Events</div>
        <div class="text-2xl font-bold text-gray-900">{{ statistics.total }}</div>
      </div>
      <div class="bg-white border border-gray-200 rounded-xl p-4">
        <div class="text-sm text-gray-600">Auth Events</div>
        <div class="text-2xl font-bold text-blue-600">{{ statistics.by_category?.auth || 0 }}</div>
      </div>
      <div class="bg-white border border-gray-200 rounded-xl p-4">
        <div class="text-sm text-gray-600">RBAC Changes</div>
        <div class="text-2xl font-bold text-purple-600">{{ statistics.by_category?.rbac || 0 }}</div>
      </div>
      <div class="bg-white border border-gray-200 rounded-xl p-4">
        <div class="text-sm text-gray-600">Data Changes</div>
        <div class="text-2xl font-bold text-green-600">
          {{ (statistics.by_action?.created || 0) + (statistics.by_action?.updated || 0) + (statistics.by_action?.deleted || 0) }}
        </div>
      </div>
    </div>

    <!-- Filters -->
    <div class="bg-white border border-gray-200 rounded-xl p-4 mb-6">
      <div class="grid grid-cols-1 md:grid-cols-5 gap-4">
        <!-- Search -->
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-1">Search</label>
          <input
            v-model="filters.search"
            type="text"
            placeholder="Search logs..."
            class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent text-sm"
            @input="debouncedFetch"
          />
        </div>

        <!-- Category -->
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-1">Category</label>
          <select
            v-model="filters.category"
            class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent text-sm"
            @change="fetchLogs"
          >
            <option value="">All Categories</option>
            <option v-for="cat in filterOptions.categories" :key="cat" :value="cat">
              {{ formatCategory(cat) }}
            </option>
          </select>
        </div>

        <!-- Action -->
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-1">Action</label>
          <select
            v-model="filters.action"
            class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent text-sm"
            @change="fetchLogs"
          >
            <option value="">All Actions</option>
            <option v-for="action in filterOptions.actions" :key="action" :value="action">
              {{ formatAction(action) }}
            </option>
          </select>
        </div>

        <!-- Date From -->
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-1">From Date</label>
          <input
            v-model="filters.date_from"
            type="date"
            class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent text-sm"
            @change="fetchLogs"
          />
        </div>

        <!-- Date To -->
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-1">To Date</label>
          <input
            v-model="filters.date_to"
            type="date"
            class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent text-sm"
            @change="fetchLogs"
          />
        </div>
      </div>

      <!-- Clear Filters -->
      <div class="mt-4 flex justify-end">
        <button
          @click="clearFilters"
          class="text-sm text-gray-600 hover:text-gray-800"
        >
          Clear Filters
        </button>
      </div>
    </div>

    <!-- Loading State -->
    <div v-if="loading" class="flex justify-center py-12">
      <div class="animate-spin h-8 w-8 border-4 border-blue-500 rounded-full border-t-transparent"></div>
    </div>

    <!-- Error State -->
    <div v-else-if="error" class="bg-red-50 text-red-600 p-4 rounded-lg mb-6">
      {{ error }}
      <button @click="fetchLogs" class="underline ml-2 hover:text-red-700">Retry</button>
    </div>

    <!-- Logs Table -->
    <div v-else class="bg-white border border-gray-200 rounded-xl overflow-hidden">
      <div class="overflow-x-auto">
        <table class="w-full">
          <thead class="bg-gray-50 border-b border-gray-200">
            <tr>
              <th class="px-4 py-3 text-left text-xs font-semibold text-gray-600 uppercase tracking-wider">Time</th>
              <th class="px-4 py-3 text-left text-xs font-semibold text-gray-600 uppercase tracking-wider">User</th>
              <th class="px-4 py-3 text-left text-xs font-semibold text-gray-600 uppercase tracking-wider">Action</th>
              <th class="px-4 py-3 text-left text-xs font-semibold text-gray-600 uppercase tracking-wider">Category</th>
              <th class="px-4 py-3 text-left text-xs font-semibold text-gray-600 uppercase tracking-wider">Entity</th>
              <th class="px-4 py-3 text-left text-xs font-semibold text-gray-600 uppercase tracking-wider">Description</th>
              <th class="px-4 py-3 text-left text-xs font-semibold text-gray-600 uppercase tracking-wider">IP</th>
            </tr>
          </thead>
          <tbody class="divide-y divide-gray-200">
            <tr
              v-for="log in logs"
              :key="log.id"
              class="hover:bg-gray-50 cursor-pointer"
              @click="showLogDetails(log)"
            >
              <td class="px-4 py-3 text-sm text-gray-600 whitespace-nowrap">
                {{ formatDateTime(log.created_at) }}
              </td>
              <td class="px-4 py-3 text-sm">
                <div class="font-medium text-gray-900">{{ log.user_name || 'System' }}</div>
                <div class="text-gray-500 text-xs">{{ log.user_email }}</div>
              </td>
              <td class="px-4 py-3">
                <span :class="actionBadgeClass(log.action)">
                  {{ formatAction(log.action) }}
                </span>
              </td>
              <td class="px-4 py-3 text-sm text-gray-600">
                {{ formatCategory(log.action_category) }}
              </td>
              <td class="px-4 py-3 text-sm text-gray-900">
                {{ log.auditable_name || '-' }}
              </td>
              <td class="px-4 py-3 text-sm text-gray-600 max-w-xs truncate">
                {{ log.description || '-' }}
              </td>
              <td class="px-4 py-3 text-sm text-gray-500 font-mono text-xs">
                {{ log.ip_address }}
              </td>
            </tr>
          </tbody>
        </table>
      </div>

      <!-- Empty State -->
      <div v-if="logs.length === 0" class="text-center py-12">
        <svg class="mx-auto h-12 w-12 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z" />
        </svg>
        <h3 class="mt-2 text-sm font-medium text-gray-900">No audit logs found</h3>
        <p class="mt-1 text-sm text-gray-500">Try adjusting your filters.</p>
      </div>

      <!-- Pagination -->
      <div v-if="meta.total > 0" class="px-4 py-3 bg-gray-50 border-t border-gray-200 flex items-center justify-between">
        <div class="text-sm text-gray-600">
          Showing {{ (meta.current_page - 1) * meta.per_page + 1 }} - {{ Math.min(meta.current_page * meta.per_page, meta.total) }} of {{ meta.total }} entries
        </div>
        <div class="flex gap-2">
          <button
            @click="goToPage(meta.current_page - 1)"
            :disabled="meta.current_page === 1"
            class="px-3 py-1 border border-gray-300 rounded text-sm hover:bg-gray-100 disabled:opacity-50 disabled:cursor-not-allowed"
          >
            Previous
          </button>
          <button
            @click="goToPage(meta.current_page + 1)"
            :disabled="meta.current_page === meta.last_page"
            class="px-3 py-1 border border-gray-300 rounded text-sm hover:bg-gray-100 disabled:opacity-50 disabled:cursor-not-allowed"
          >
            Next
          </button>
        </div>
      </div>
    </div>

    <!-- Log Details Modal -->
    <LogDetailModal
      v-if="selectedLog"
      :log="selectedLog"
      @close="selectedLog = null"
    />
  </div>
</template>

<script setup>
import { ref, reactive, onMounted } from 'vue'
import { auditService } from '@/services/audit'
import { useToast } from '@/composables/useToast'
import LogDetailModal from '@/components/audit/LogDetailModal.vue'

const toast = useToast()
const loading = ref(true)
const error = ref(null)
const exporting = ref(false)

const logs = ref([])
const statistics = ref(null)
const meta = ref({ current_page: 1, last_page: 1, per_page: 25, total: 0 })
const selectedLog = ref(null)

const filters = reactive({
  search: '',
  category: '',
  action: '',
  date_from: '',
  date_to: ''
})

const filterOptions = ref({
  categories: [],
  actions: [],
  entity_types: []
})

let debounceTimer = null

onMounted(async () => {
  await Promise.all([
    fetchLogs(),
    fetchFilterOptions(),
    fetchStatistics()
  ])
})

async function fetchLogs(page = 1) {
  loading.value = true
  error.value = null
  
  try {
    const params = {
      page,
      per_page: 25,
      ...Object.fromEntries(
        Object.entries(filters).filter(([_, v]) => v !== '')
      )
    }
    
    const response = await auditService.getLogs(params)
    logs.value = response.data || []
    meta.value = response.meta || { current_page: 1, last_page: 1, per_page: 25, total: 0 }
  } catch (err) {
    error.value = err.response?.data?.message || 'Failed to load audit logs'
    console.error('Error fetching logs:', err)
  } finally {
    loading.value = false
  }
}

async function fetchFilterOptions() {
  try {
    const response = await auditService.getFilters()
    filterOptions.value = response.data || { categories: [], actions: [], entity_types: [] }
  } catch (err) {
    console.error('Error fetching filter options:', err)
  }
}

async function fetchStatistics() {
  try {
    const response = await auditService.getStatistics()
    statistics.value = response.data
  } catch (err) {
    console.error('Error fetching statistics:', err)
  }
}

function debouncedFetch() {
  clearTimeout(debounceTimer)
  debounceTimer = setTimeout(() => {
    fetchLogs()
  }, 300)
}

function clearFilters() {
  filters.search = ''
  filters.category = ''
  filters.action = ''
  filters.date_from = ''
  filters.date_to = ''
  fetchLogs()
}

function goToPage(page) {
  if (page >= 1 && page <= meta.value.last_page) {
    fetchLogs(page)
  }
}

function showLogDetails(log) {
  selectedLog.value = log
}

async function exportLogs() {
  exporting.value = true
  try {
    const response = await auditService.export(filters)
    downloadCSV(response.data)
  } catch (err) {
    error.value = 'Failed to export logs'
    console.error('Export error:', err)
  } finally {
    exporting.value = false
  }
}

function downloadCSV(data) {
  if (!data || data.length === 0) {
    toast.warning('No data to export')
    return
  }

  const headers = ['ID', 'User', 'Email', 'Action', 'Category', 'Entity', 'Description', 'IP', 'Time']
  const rows = data.map(log => [
    log.id,
    log.user_name || 'System',
    log.user_email || '',
    log.action,
    log.action_category,
    log.auditable_name || '',
    log.description || '',
    log.ip_address || '',
    log.created_at
  ])

  const csvContent = [
    headers.join(','),
    ...rows.map(row => row.map(cell => `"${String(cell).replace(/"/g, '""')}"`).join(','))
  ].join('\n')

  const blob = new Blob([csvContent], { type: 'text/csv;charset=utf-8;' })
  const link = document.createElement('a')
  const url = URL.createObjectURL(blob)
  link.setAttribute('href', url)
  link.setAttribute('download', `audit_logs_${new Date().toISOString().split('T')[0]}.csv`)
  link.style.visibility = 'hidden'
  document.body.appendChild(link)
  link.click()
  document.body.removeChild(link)
}

function formatDateTime(dateString) {
  if (!dateString) return '-'
  const date = new Date(dateString)
  return date.toLocaleString('en-US', {
    year: 'numeric',
    month: 'short',
    day: 'numeric',
    hour: '2-digit',
    minute: '2-digit'
  })
}

function formatAction(action) {
  if (!action) return '-'
  return action.replace(/_/g, ' ').replace(/\b\w/g, l => l.toUpperCase())
}

function formatCategory(category) {
  if (!category) return '-'
  return category.replace(/_/g, ' ').replace(/\b\w/g, l => l.toUpperCase())
}

function actionBadgeClass(action) {
  const baseClasses = 'inline-flex px-2 py-0.5 text-xs font-medium rounded-full'
  
  switch (action) {
    case 'created':
      return `${baseClasses} bg-green-100 text-green-800`
    case 'updated':
      return `${baseClasses} bg-blue-100 text-blue-800`
    case 'deleted':
      return `${baseClasses} bg-red-100 text-red-800`
    case 'login':
      return `${baseClasses} bg-purple-100 text-purple-800`
    case 'logout':
      return `${baseClasses} bg-gray-100 text-gray-800`
    case 'login_failed':
      return `${baseClasses} bg-yellow-100 text-yellow-800`
    case 'approved':
      return `${baseClasses} bg-green-100 text-green-800`
    case 'rejected':
      return `${baseClasses} bg-red-100 text-red-800`
    default:
      return `${baseClasses} bg-gray-100 text-gray-800`
  }
}
</script>
