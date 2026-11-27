<template>
  <div class="p-6">
    <!-- Header -->
    <div class="flex justify-between items-center mb-6">
      <div>
        <h1 class="text-2xl font-bold text-gray-800">Employees</h1>
        <p class="text-gray-500 mt-1">Manage employee records</p>
      </div>
      <router-link
        v-if="canManage"
        to="/hr/employees/create"
        class="bg-blue-600 text-white px-4 py-2 rounded-lg hover:bg-blue-700 transition-colors"
      >
        + Add Employee
      </router-link>
    </div>

    <!-- Filters -->
    <div class="bg-white rounded-lg shadow p-4 mb-6">
      <div class="flex flex-wrap gap-4">
        <input
          v-model="filters.search"
          @input="debouncedSearch"
          type="text"
          placeholder="Search employees..."
          class="flex-1 min-w-[200px] px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent"
        />
        <select
          v-model="filters.clinic_id"
          @change="filters.page = 1; loadData()"
          class="px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500"
        >
          <option value="">All Clinics</option>
          <option v-for="c in clinics" :key="c.id" :value="c.id">{{ c.name }}</option>
        </select>
        <select
          v-model="filters.employment_status"
          @change="loadData"
          class="px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500"
        >
          <option value="">All Status</option>
          <option value="active">Active</option>
          <option value="probationary">Probationary</option>
          <option value="suspended">Suspended</option>
          <option value="terminated">Terminated</option>
          <option value="resigned">Resigned</option>
        </select>
        <select
          v-model="filters.employment_type"
          @change="loadData"
          class="px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500"
        >
          <option value="">All Types</option>
          <option value="full_time">Full Time</option>
          <option value="part_time">Part Time</option>
          <option value="contract">Contract</option>
          <option value="intern">Intern</option>
        </select>
      </div>
    </div>

    <!-- Loading -->
    <div v-if="loading" class="flex justify-center py-12">
      <div class="animate-spin h-8 w-8 border-4 border-blue-500 rounded-full border-t-transparent"></div>
    </div>

    <!-- Empty State -->
    <div v-else-if="employees.length === 0" class="bg-white rounded-lg shadow p-12 text-center">
      <svg class="mx-auto h-12 w-12 text-gray-400" fill="none" viewBox="0 0 24 24" stroke="currentColor"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17 20h5v-2a3 3 0 00-5.356-1.857M17 20H7m10 0v-2c0-.656-.126-1.283-.356-1.857M7 20H2v-2a3 3 0 015.356-1.857M7 20v-2c0-.656.126-1.283.356-1.857m0 0a5.002 5.002 0 019.288 0M15 7a3 3 0 11-6 0 3 3 0 016 0zm6 3a2 2 0 11-4 0 2 2 0 014 0zM7 10a2 2 0 11-4 0 2 2 0 014 0z" /></svg>
      <h3 class="mt-2 text-sm font-medium text-gray-900">No employees found</h3>
      <p class="mt-1 text-sm text-gray-500">Get started by adding a new employee.</p>
    </div>

    <!-- Table -->
    <div v-else class="bg-white rounded-lg shadow overflow-hidden">
      <table class="min-w-full divide-y divide-gray-200">
        <thead class="bg-gray-50">
          <tr>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Employee</th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Employee #</th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Position</th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Type</th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Status</th>
            <th class="px-6 py-3 text-right text-xs font-medium text-gray-500 uppercase tracking-wider">Actions</th>
          </tr>
        </thead>
        <tbody class="bg-white divide-y divide-gray-200">
          <tr v-for="emp in employees" :key="emp.id" class="hover:bg-gray-50">
            <td class="px-6 py-4 whitespace-nowrap">
              <div class="flex items-center">
                <div class="h-10 w-10 flex-shrink-0 bg-blue-100 rounded-full flex items-center justify-center">
                  <span class="text-blue-600 font-medium text-sm">{{ getInitials(emp.user?.name) }}</span>
                </div>
                <div class="ml-4">
                  <div class="text-sm font-medium text-gray-900">{{ emp.user?.name || 'N/A' }}</div>
                  <div class="text-sm text-gray-500">{{ emp.user?.email || '' }}</div>
                </div>
              </div>
            </td>
            <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-500">{{ emp.employee_number }}</td>
            <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-500">{{ emp.position?.title || '—' }}</td>
            <td class="px-6 py-4 whitespace-nowrap">
              <span class="px-2 py-1 text-xs font-medium rounded-full bg-blue-100 text-blue-800">
                {{ formatType(emp.employment_type) }}
              </span>
            </td>
            <td class="px-6 py-4 whitespace-nowrap">
              <span :class="statusBadgeClass(emp.employment_status)" class="px-2 py-1 text-xs font-medium rounded-full">
                {{ formatStatus(emp.employment_status) }}
              </span>
            </td>
            <td class="px-6 py-4 whitespace-nowrap text-right text-sm">
              <router-link :to="`/hr/employees/${emp.id}`" class="text-blue-600 hover:text-blue-800 mr-3">View</router-link>
              <router-link v-if="canManage" :to="`/hr/employees/${emp.id}/edit`" class="text-green-600 hover:text-green-800">Edit</router-link>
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
  </div>
</template>

<script setup>
import { ref, reactive, computed, onMounted } from 'vue'
import { useAuthStore } from '@/stores/auth'
import hrService from '@/services/hr'
import clinicService from '@/services/clinics'

const auth = useAuthStore()

const loading = ref(true)
const employees = ref([])
const meta = ref({})
const filters = reactive({ search: '', clinic_id: '', employment_status: '', employment_type: '', page: 1 })
const clinics = ref([])

let searchTimeout = null

const canManage = computed(() => auth.bypassesRbac || auth.hasPermission('manage_hr_employees'))

const debouncedSearch = () => {
  clearTimeout(searchTimeout)
  searchTimeout = setTimeout(() => {
    filters.page = 1
    loadData()
  }, 300)
}

const loadData = async () => {
  loading.value = true
  try {
    const params = { page: filters.page, per_page: 15 }
    if (filters.search) params.search = filters.search
    if (filters.clinic_id) params.clinic_id = filters.clinic_id
    if (filters.employment_status) params.employment_status = filters.employment_status
    if (filters.employment_type) params.employment_type = filters.employment_type
    const response = await hrService.getEmployees(params)
    employees.value = response.data || []
    meta.value = response.meta || {}
  } catch (err) {
    console.error('Failed to load employees:', err)
  } finally {
    loading.value = false
  }
}

const changePage = (page) => {
  filters.page = page
  loadData()
}

const getInitials = (name) => {
  if (!name) return '?'
  return name.split(' ').map(n => n[0]).join('').substring(0, 2).toUpperCase()
}

const formatType = (type) => {
  return type ? type.replace(/_/g, ' ').replace(/\b\w/g, l => l.toUpperCase()) : '—'
}

const formatStatus = (status) => {
  return status ? status.replace(/_/g, ' ').replace(/\b\w/g, l => l.toUpperCase()) : '—'
}

const statusBadgeClass = (status) => {
  const classes = {
    active: 'bg-green-100 text-green-800',
    probationary: 'bg-yellow-100 text-yellow-800',
    suspended: 'bg-red-100 text-red-800',
    terminated: 'bg-gray-100 text-gray-800',
    resigned: 'bg-orange-100 text-orange-800',
  }
  return classes[status] || 'bg-gray-100 text-gray-800'
}

onMounted(async () => {
  loadData()
  try {
    const res = await clinicService.getClinics({ per_page: 100 })
    clinics.value = res.data?.data || res.data || []
  } catch { /* optional */ }
})
</script>
