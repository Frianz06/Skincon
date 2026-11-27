<template>
  <div class="p-6">
    <div class="flex justify-between items-center mb-6">
      <div>
        <h1 class="text-2xl font-bold text-gray-800">CRM Dashboard</h1>
        <p class="text-gray-500 mt-1">Customer relationship overview</p>
      </div>
      <button v-if="canManage" @click="showImportConfirm = true" :disabled="importing"
        class="bg-blue-600 text-white px-4 py-2 rounded-lg hover:bg-blue-700 transition-colors disabled:opacity-50">
        {{ importing ? 'Importing...' : 'Import Patients' }}
      </button>
    </div>

    <!-- Loading -->
    <div v-if="loading" class="flex justify-center py-12">
      <div class="animate-spin h-8 w-8 border-4 border-blue-500 rounded-full border-t-transparent"></div>
    </div>

    <template v-else>
      <!-- Stats Cards -->
      <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-6 mb-8">
        <div class="bg-white rounded-lg shadow p-6">
          <div class="flex items-center">
            <div class="p-3 bg-blue-100 rounded-full">
              <svg class="h-6 w-6 text-blue-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17 20h5v-2a3 3 0 00-5.356-1.857M17 20H7m10 0v-2c0-.656-.126-1.283-.356-1.857M7 20H2v-2a3 3 0 015.356-1.857M7 20v-2c0-.656.126-1.283.356-1.857m0 0a5.002 5.002 0 019.288 0M15 7a3 3 0 11-6 0 3 3 0 016 0zm6 3a2 2 0 11-4 0 2 2 0 014 0zM7 10a2 2 0 11-4 0 2 2 0 014 0z" />
              </svg>
            </div>
            <div class="ml-4">
              <p class="text-sm text-gray-500">Total Customers</p>
              <p class="text-2xl font-bold text-gray-800">{{ stats.total || 0 }}</p>
            </div>
          </div>
        </div>
        <div class="bg-white rounded-lg shadow p-6">
          <div class="flex items-center">
            <div class="p-3 bg-green-100 rounded-full">
              <svg class="h-6 w-6 text-green-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z" />
              </svg>
            </div>
            <div class="ml-4">
              <p class="text-sm text-gray-500">Active</p>
              <p class="text-2xl font-bold text-gray-800">{{ stats.active || 0 }}</p>
            </div>
          </div>
        </div>
        <div class="bg-white rounded-lg shadow p-6">
          <div class="flex items-center">
            <div class="p-3 bg-yellow-100 rounded-full">
              <svg class="h-6 w-6 text-yellow-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8v4l3 3m6-3a9 9 0 11-18 0 9 9 0 0118 0z" />
              </svg>
            </div>
            <div class="ml-4">
              <p class="text-sm text-gray-500">New This Month</p>
              <p class="text-2xl font-bold text-gray-800">{{ stats.new_this_month || 0 }}</p>
            </div>
          </div>
        </div>
        <div class="bg-white rounded-lg shadow p-6">
          <div class="flex items-center">
            <div class="p-3 bg-red-100 rounded-full">
              <svg class="h-6 w-6 text-red-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8c-1.657 0-3 .895-3 2s1.343 2 3 2 3 .895 3 2-1.343 2-3 2m0-8c1.11 0 2.08.402 2.599 1M12 8V7m0 1v8m0 0v1m0-1c-1.11 0-2.08-.402-2.599-1M21 12a9 9 0 11-18 0 9 9 0 0118 0z" />
              </svg>
            </div>
            <div class="ml-4">
              <p class="text-sm text-gray-500">Total Lifetime Value</p>
              <p class="text-2xl font-bold text-gray-800">{{ formatCurrency(stats.total_lifetime_value) }}</p>
            </div>
          </div>
        </div>
      </div>

      <!-- Two-column layout -->
      <div class="grid grid-cols-1 lg:grid-cols-2 gap-6 mb-8">
        <!-- By Segment -->
        <div class="bg-white rounded-lg shadow p-6">
          <h2 class="text-lg font-semibold text-gray-800 mb-4">Customers by Segment</h2>
          <div v-if="stats.by_segment && Object.keys(stats.by_segment).length > 0" class="space-y-3">
            <div v-for="(count, segment) in stats.by_segment" :key="segment" class="flex items-center justify-between">
              <div class="flex items-center space-x-2">
                <span :class="segmentBadgeClass(segment)" class="px-2 py-1 text-xs font-medium rounded-full">{{ formatLabel(segment) }}</span>
              </div>
              <span class="text-sm font-medium text-gray-800">{{ count }}</span>
            </div>
          </div>
          <p v-else class="text-sm text-gray-400">No data yet</p>
        </div>

        <!-- By Source -->
        <div class="bg-white rounded-lg shadow p-6">
          <h2 class="text-lg font-semibold text-gray-800 mb-4">Customers by Source</h2>
          <div v-if="stats.by_source && Object.keys(stats.by_source).length > 0" class="space-y-3">
            <div v-for="(count, source) in stats.by_source" :key="source" class="flex items-center justify-between">
              <span class="text-sm text-gray-700">{{ formatLabel(source) }}</span>
              <span class="text-sm font-medium text-gray-800">{{ count }}</span>
            </div>
          </div>
          <p v-else class="text-sm text-gray-400">No data yet</p>
        </div>
      </div>

      <!-- Overdue Tasks + Churned -->
      <div class="grid grid-cols-1 lg:grid-cols-2 gap-6">
        <div class="bg-white rounded-lg shadow p-6">
          <h2 class="text-lg font-semibold text-gray-800 mb-4">Overdue Tasks</h2>
          <div v-if="overdueTasks.length > 0" class="space-y-3">
            <div v-for="task in overdueTasks" :key="task.id" class="flex items-center justify-between border-b border-gray-100 pb-2">
              <div>
                <p class="text-sm font-medium text-gray-900">{{ task.title }}</p>
                <p class="text-xs text-gray-500">{{ task.customer?.first_name }} {{ task.customer?.last_name }} &middot; Due {{ formatDate(task.due_date) }}</p>
              </div>
              <span :class="priorityBadgeClass(task.priority)" class="px-2 py-0.5 text-xs font-medium rounded-full">{{ task.priority }}</span>
            </div>
          </div>
          <p v-else class="text-sm text-gray-400">No overdue tasks</p>
        </div>

        <div class="bg-white rounded-lg shadow p-6">
          <h2 class="text-lg font-semibold text-gray-800 mb-4">Quick Stats</h2>
          <div class="space-y-3">
            <div class="flex items-center justify-between">
              <span class="text-sm text-gray-600">Churned Customers</span>
              <span class="text-sm font-bold text-red-600">{{ stats.churned || 0 }}</span>
            </div>
            <div class="flex items-center justify-between">
              <span class="text-sm text-gray-600">Active Customers</span>
              <span class="text-sm font-bold text-green-600">{{ stats.active || 0 }}</span>
            </div>
            <div class="flex items-center justify-between">
              <span class="text-sm text-gray-600">New This Month</span>
              <span class="text-sm font-bold text-blue-600">{{ stats.new_this_month || 0 }}</span>
            </div>
          </div>
        </div>
      </div>
    </template>

    <!-- Import Confirmation Modal -->
    <div v-if="showImportConfirm" class="fixed inset-0 z-50 flex items-center justify-center">
      <div class="absolute inset-0 bg-black/50" @click="showImportConfirm = false"></div>
      <div class="relative bg-white rounded-xl p-6 w-full max-w-sm shadow-xl">
        <p class="text-gray-800 mb-4">Import all existing patients as CRM customers?</p>
        <div class="flex justify-end gap-3">
          <button @click="showImportConfirm = false" class="px-4 py-2 text-gray-700 hover:bg-gray-100 rounded-lg">Cancel</button>
          <button @click="importPatients" class="px-4 py-2 bg-blue-600 text-white rounded-lg hover:bg-blue-700">Import</button>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, computed, onMounted } from 'vue'
import { useAuthStore } from '@/stores/auth'
import { crmService } from '@/services/crm'
import { useToast } from '@/composables/useToast'

const auth = useAuthStore()
const toast = useToast()
const loading = ref(true)
const importing = ref(false)
const showImportConfirm = ref(false)
const stats = ref({})
const overdueTasks = ref([])

const canManage = computed(() => auth.bypassesRbac || auth.hasPermission('manage_crm_customers'))

const loadData = async () => {
  loading.value = true
  try {
    const [statsRes, tasksRes] = await Promise.all([
      crmService.getCustomerStatistics(),
      crmService.getTasks({ overdue: true, per_page: 5 })
    ])
    stats.value = statsRes.data || {}
    overdueTasks.value = tasksRes.data || []
  } catch (err) {
    console.error('Failed to load dashboard:', err)
  } finally {
    loading.value = false
  }
}

const importPatients = async () => {
  showImportConfirm.value = false
  importing.value = true
  try {
    const response = await crmService.importPatients()
    toast.success(response.message || 'Import complete')
    await loadData()
  } catch (err) {
    toast.error(err.response?.data?.message || 'Import failed')
  } finally {
    importing.value = false
  }
}

const segmentBadgeClass = (segment) => {
  const classes = {
    new: 'bg-blue-100 text-blue-800',
    regular: 'bg-gray-100 text-gray-800',
    loyal: 'bg-green-100 text-green-800',
    vip: 'bg-yellow-100 text-yellow-800',
  }
  return classes[segment] || 'bg-gray-100 text-gray-800'
}

const priorityBadgeClass = (priority) => {
  const classes = {
    urgent: 'bg-red-100 text-red-800',
    high: 'bg-orange-100 text-orange-800',
    medium: 'bg-yellow-100 text-yellow-800',
    low: 'bg-gray-100 text-gray-800',
  }
  return classes[priority] || 'bg-gray-100 text-gray-800'
}

const formatLabel = (val) => val?.replace(/_/g, ' ').replace(/\b\w/g, l => l.toUpperCase()) || ''
const formatCurrency = (value) => {
  const num = parseFloat(value) || 0
  return new Intl.NumberFormat('en-PH', { style: 'currency', currency: 'PHP' }).format(num)
}
const formatDate = (date) => date ? new Date(date).toLocaleDateString('en-US', { month: 'short', day: 'numeric' }) : ''

onMounted(loadData)
</script>
