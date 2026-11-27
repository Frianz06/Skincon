<template>
  <div>
    <!-- Header -->
    <div class="mb-8 flex flex-col sm:flex-row sm:items-center sm:justify-between gap-4">
      <div>
        <h1 class="text-3xl font-bold text-gray-900">Tenants</h1>
        <p class="mt-2 text-sm text-gray-600">Manage multi-tenant organizations and their subscriptions</p>
      </div>
      <button 
        @click="showCreateModal = true"
        class="inline-flex items-center px-4 py-2.5 bg-blue-600 hover:bg-blue-700 text-white font-medium rounded-lg shadow-sm transition-colors"
      >
        <svg class="h-5 w-5 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 4v16m8-8H4" />
        </svg>
        Add Tenant
      </button>
    </div>

    <!-- Statistics Cards -->
    <div v-if="statistics" class="grid grid-cols-2 md:grid-cols-4 gap-4 mb-8">
      <div class="bg-white border border-gray-200 rounded-xl p-4">
        <p class="text-sm font-medium text-gray-500">Total Tenants</p>
        <p class="text-2xl font-bold text-gray-900 mt-1">{{ statistics.total }}</p>
      </div>
      <div class="bg-white border border-gray-200 rounded-xl p-4">
        <p class="text-sm font-medium text-gray-500">Active</p>
        <p class="text-2xl font-bold text-green-600 mt-1">{{ statistics.active }}</p>
      </div>
      <div class="bg-white border border-gray-200 rounded-xl p-4">
        <p class="text-sm font-medium text-gray-500">Trial Ending Soon</p>
        <p class="text-2xl font-bold text-amber-600 mt-1">{{ statistics.trial_ending_soon }}</p>
      </div>
      <div class="bg-white border border-gray-200 rounded-xl p-4">
        <p class="text-sm font-medium text-gray-500">Expiring Soon</p>
        <p class="text-2xl font-bold text-red-600 mt-1">{{ statistics.subscription_expiring_soon }}</p>
      </div>
    </div>

    <!-- Filters -->
    <div class="bg-white border border-gray-200 rounded-xl shadow-sm p-6 mb-6">
      <div class="flex flex-col sm:flex-row gap-4">
        <div class="flex-1">
          <div class="relative">
            <div class="absolute inset-y-0 left-0 pl-3 flex items-center pointer-events-none">
              <svg class="h-5 w-5 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M21 21l-6-6m2-5a7 7 0 11-14 0 7 7 0 0114 0z" />
              </svg>
            </div>
            <input 
              v-model="filters.search" 
              @input="debouncedSearch" 
              type="text" 
              class="block w-full pl-10 pr-3 py-2.5 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent transition" 
              placeholder="Search tenants..." 
            />
          </div>
        </div>
        <div class="sm:w-48">
          <select v-model="filters.subscription_plan" @change="fetchTenants" class="block w-full px-3 py-2.5 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent transition bg-white">
            <option value="">All Plans</option>
            <option value="free">Free</option>
            <option value="basic">Basic</option>
            <option value="premium">Premium</option>
            <option value="enterprise">Enterprise</option>
          </select>
        </div>
        <div class="sm:w-40">
          <select v-model="filters.is_active" @change="fetchTenants" class="block w-full px-3 py-2.5 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent transition bg-white">
            <option value="">All Status</option>
            <option value="true">Active</option>
            <option value="false">Inactive</option>
          </select>
        </div>
      </div>
    </div>

    <!-- Tenants Table -->
    <div class="bg-white border border-gray-200 rounded-xl shadow-sm overflow-hidden">
      <div v-if="loading" class="p-12 text-center">
        <svg class="animate-spin h-8 w-8 text-blue-600 mx-auto" fill="none" viewBox="0 0 24 24">
          <circle class="opacity-25" cx="12" cy="12" r="10" stroke="currentColor" stroke-width="4"></circle>
          <path class="opacity-75" fill="currentColor" d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4zm2 5.291A7.962 7.962 0 014 12H0c0 3.042 1.135 5.824 3 7.938l3-2.647z"></path>
        </svg>
        <p class="mt-2 text-sm text-gray-600">Loading tenants...</p>
      </div>

      <div v-else-if="tenants.length > 0" class="overflow-x-auto">
        <table class="min-w-full divide-y divide-gray-200">
          <thead class="bg-gray-50">
            <tr>
              <th class="px-6 py-3 text-left text-xs font-medium text-gray-700 uppercase tracking-wider">Tenant</th>
              <th class="px-6 py-3 text-left text-xs font-medium text-gray-700 uppercase tracking-wider">Subscription</th>
              <th class="px-6 py-3 text-left text-xs font-medium text-gray-700 uppercase tracking-wider">Clinics</th>
              <th class="px-6 py-3 text-left text-xs font-medium text-gray-700 uppercase tracking-wider">Users</th>
              <th class="px-6 py-3 text-left text-xs font-medium text-gray-700 uppercase tracking-wider">Status</th>
              <th class="px-6 py-3 text-right text-xs font-medium text-gray-700 uppercase tracking-wider">Actions</th>
            </tr>
          </thead>
          <tbody class="bg-white divide-y divide-gray-200">
            <tr v-for="tenant in tenants" :key="tenant.id" class="hover:bg-gray-50 transition-colors">
              <td class="px-6 py-4">
                <div class="flex items-center">
                  <div 
                    class="flex-shrink-0 h-10 w-10 rounded-lg flex items-center justify-center text-white font-semibold"
                    :class="getPlanColor(tenant.subscription_plan)"
                  >
                    {{ getInitials(tenant.name) }}
                  </div>
                  <div class="ml-4">
                    <div class="text-sm font-medium text-gray-900">{{ tenant.name }}</div>
                    <div class="text-xs text-gray-500">{{ tenant.slug }}</div>
                  </div>
                </div>
              </td>
              <td class="px-6 py-4 whitespace-nowrap">
                <span 
                  class="inline-flex px-2.5 py-0.5 rounded-full text-xs font-medium capitalize"
                  :class="getPlanBadgeClass(tenant.subscription_plan)"
                >
                  {{ tenant.subscription_plan }}
                </span>
              </td>
              <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-900">
                {{ tenant.clinics_count || 0 }}
              </td>
              <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-900">
                {{ tenant.users_count || 0 }}
              </td>
              <td class="px-6 py-4 whitespace-nowrap">
                <span 
                  :class="tenant.is_active ? 'bg-green-100 text-green-800' : 'bg-red-100 text-red-800'" 
                  class="inline-flex px-2.5 py-0.5 rounded-full text-xs font-medium"
                >
                  {{ tenant.is_active ? 'Active' : 'Inactive' }}
                </span>
              </td>
              <td class="px-6 py-4 whitespace-nowrap text-right text-sm font-medium">
                <div class="flex justify-end gap-2">
                  <button 
                    @click="$router.push(`/tenants/${tenant.id}`)" 
                    class="inline-flex items-center px-3 py-1.5 text-blue-600 hover:text-blue-700 bg-blue-50 hover:bg-blue-100 rounded-lg transition-colors"
                    title="View tenant details"
                  >
                    <svg class="h-4 w-4 mr-1" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                      <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 12a3 3 0 11-6 0 3 3 0 016 0z" />
                      <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M2.458 12C3.732 7.943 7.523 5 12 5c4.478 0 8.268 2.943 9.542 7-1.274 4.057-5.064 7-9.542 7-4.477 0-8.268-2.943-9.542-7z" />
                    </svg>
                    View
                  </button>
                  <button 
                    @click="viewTenantContext(tenant)" 
                    class="inline-flex items-center px-3 py-1.5 text-purple-600 hover:text-purple-700 bg-purple-50 hover:bg-purple-100 rounded-lg transition-colors"
                    title="Switch to this tenant context"
                  >
                    <svg class="h-4 w-4 mr-1" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                      <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M8 7h12m0 0l-4-4m4 4l-4 4m0 6H4m0 0l4 4m-4-4l4-4" />
                    </svg>
                    Switch
                  </button>
                  <button 
                    @click="editTenant(tenant)" 
                    class="inline-flex items-center px-3 py-1.5 text-gray-600 hover:text-gray-700 bg-gray-50 hover:bg-gray-100 rounded-lg transition-colors"
                  >
                    <svg class="h-4 w-4 mr-1" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                      <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M11 5H6a2 2 0 00-2 2v11a2 2 0 002 2h11a2 2 0 002-2v-5m-1.414-9.414a2 2 0 112.828 2.828L11.828 15H9v-2.828l8.586-8.586z" />
                    </svg>
                    Edit
                  </button>
                  <button 
                    v-if="tenant.is_active"
                    @click="toggleTenantStatus(tenant, false)" 
                    class="inline-flex items-center px-3 py-1.5 text-amber-600 hover:text-amber-700 bg-amber-50 hover:bg-amber-100 rounded-lg transition-colors"
                  >
                    Deactivate
                  </button>
                  <button 
                    v-else
                    @click="toggleTenantStatus(tenant, true)" 
                    class="inline-flex items-center px-3 py-1.5 text-green-600 hover:text-green-700 bg-green-50 hover:bg-green-100 rounded-lg transition-colors"
                  >
                    Activate
                  </button>
                </div>
              </td>
            </tr>
          </tbody>
        </table>
      </div>

      <div v-else class="p-12 text-center">
        <svg class="mx-auto h-12 w-12 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 21V5a2 2 0 00-2-2H7a2 2 0 00-2 2v16m14 0h2m-2 0h-5m-9 0H3m2 0h5M9 7h1m-1 4h1m4-4h1m-1 4h1m-5 10v-5a1 1 0 011-1h2a1 1 0 011 1v5m-4 0h4" />
        </svg>
        <h3 class="mt-2 text-sm font-medium text-gray-900">No tenants found</h3>
        <p class="mt-1 text-sm text-gray-500">Get started by creating a new tenant.</p>
        <div class="mt-6">
          <button 
            @click="showCreateModal = true"
            class="inline-flex items-center px-4 py-2 bg-blue-600 hover:bg-blue-700 text-white text-sm font-medium rounded-lg shadow-sm transition-colors"
          >
            <svg class="h-5 w-5 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 4v16m8-8H4" />
            </svg>
            Add Tenant
          </button>
        </div>
      </div>

      <!-- Pagination -->
      <div v-if="meta && meta.last_page > 1" class="bg-white px-6 py-4 border-t border-gray-200">
        <div class="flex items-center justify-between">
          <p class="text-sm text-gray-700">
            Showing <span class="font-medium">{{ (meta.current_page - 1) * meta.per_page + 1 }}</span> to 
            <span class="font-medium">{{ Math.min(meta.current_page * meta.per_page, meta.total) }}</span> of 
            <span class="font-medium">{{ meta.total }}</span> results
          </p>
          <div class="flex gap-2">
            <button 
              @click="changePage(meta.current_page - 1)" 
              :disabled="meta.current_page === 1"
              class="px-3 py-1.5 text-sm font-medium text-gray-700 bg-white border border-gray-300 rounded-lg hover:bg-gray-50 disabled:opacity-50 disabled:cursor-not-allowed"
            >
              Previous
            </button>
            <button 
              @click="changePage(meta.current_page + 1)" 
              :disabled="meta.current_page === meta.last_page"
              class="px-3 py-1.5 text-sm font-medium text-gray-700 bg-white border border-gray-300 rounded-lg hover:bg-gray-50 disabled:opacity-50 disabled:cursor-not-allowed"
            >
              Next
            </button>
          </div>
        </div>
      </div>
    </div>

    <!-- Create/Edit Modal would go here -->
  </div>
</template>

<script setup>
import { ref, reactive, onMounted } from 'vue'
import { useTenantStore } from '@/stores/tenant'
import { tenantService } from '@/services/tenant'
import { useRouter } from 'vue-router'

const router = useRouter()
const tenantStore = useTenantStore()

const loading = ref(true)
const tenants = ref([])
const meta = ref(null)
const statistics = ref(null)
const showCreateModal = ref(false)
const editingTenant = ref(null)

const filters = reactive({
  search: '',
  subscription_plan: '',
  is_active: '',
  page: 1,
  per_page: 15,
  with_counts: true,
})

let searchTimeout = null

const debouncedSearch = () => {
  clearTimeout(searchTimeout)
  searchTimeout = setTimeout(() => {
    filters.page = 1
    fetchTenants()
  }, 300)
}

const fetchTenants = async () => {
  loading.value = true
  try {
    const params = { ...filters }
    if (!params.subscription_plan) delete params.subscription_plan
    if (params.is_active === '') delete params.is_active
    
    const response = await tenantService.getTenants(params)
    if (response.success) {
      tenants.value = response.data
      meta.value = response.meta
    }
  } catch (error) {
    console.error('Error fetching tenants:', error)
  } finally {
    loading.value = false
  }
}

const fetchStatistics = async () => {
  try {
    const response = await tenantService.getStatistics()
    if (response.success) {
      statistics.value = response.data
    }
  } catch (error) {
    console.error('Error fetching statistics:', error)
  }
}

const changePage = (page) => {
  filters.page = page
  fetchTenants()
}

const viewTenantContext = (tenant) => {
  tenantStore.selectTenant(tenant)
  router.push('/')
  // Reload to refresh all data with new tenant context
  setTimeout(() => window.location.reload(), 100)
}

const editTenant = (tenant) => {
  editingTenant.value = tenant
  showCreateModal.value = true
}

const toggleTenantStatus = async (tenant, activate) => {
  try {
    if (activate) {
      await tenantService.activateTenant(tenant.id)
    } else {
      await tenantService.deactivateTenant(tenant.id)
    }
    fetchTenants()
    fetchStatistics()
  } catch (error) {
    console.error('Error toggling tenant status:', error)
  }
}

const getInitials = (name) => {
  return name.split(' ').map(n => n[0]).join('').toUpperCase().slice(0, 2)
}

const getPlanColor = (plan) => {
  const colors = {
    free: 'bg-gray-500',
    basic: 'bg-blue-500',
    premium: 'bg-purple-500',
    enterprise: 'bg-amber-500'
  }
  return colors[plan] || 'bg-gray-500'
}

const getPlanBadgeClass = (plan) => {
  const classes = {
    free: 'bg-gray-100 text-gray-800',
    basic: 'bg-blue-100 text-blue-800',
    premium: 'bg-purple-100 text-purple-800',
    enterprise: 'bg-amber-100 text-amber-800'
  }
  return classes[plan] || 'bg-gray-100 text-gray-800'
}

onMounted(() => {
  fetchTenants()
  fetchStatistics()
})
</script>
