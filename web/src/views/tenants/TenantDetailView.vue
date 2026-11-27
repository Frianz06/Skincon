<template>
  <div>
    <!-- Header with breadcrumb -->
    <div class="mb-6">
      <nav class="flex items-center text-sm text-gray-600 mb-4">
        <router-link to="/tenants" class="hover:text-blue-600 transition-colors">
          Tenants
        </router-link>
        <svg class="h-4 w-4 mx-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5l7 7-7 7" />
        </svg>
        <span class="text-gray-900 font-medium">{{ tenant?.name || 'Loading...' }}</span>
      </nav>

      <div class="flex items-center justify-between">
        <div class="flex items-center gap-4">
          <div 
            v-if="tenant"
            class="flex-shrink-0 h-16 w-16 rounded-xl flex items-center justify-center text-white font-bold text-xl"
            :class="getPlanColor(tenant.subscription_plan)"
          >
            {{ getInitials(tenant.name) }}
          </div>
          <div>
            <h1 class="text-3xl font-bold text-gray-900">{{ tenant?.name || 'Loading...' }}</h1>
            <p class="mt-1 text-sm text-gray-600">{{ tenant?.slug }}</p>
          </div>
        </div>
        <div class="flex items-center gap-2">
          <span 
            v-if="tenant"
            :class="tenant.is_active ? 'bg-green-100 text-green-800' : 'bg-red-100 text-red-800'" 
            class="inline-flex px-3 py-1.5 rounded-full text-sm font-medium"
          >
            {{ tenant.is_active ? 'Active' : 'Inactive' }}
          </span>
          <button 
            @click="$router.push('/tenants')"
            class="inline-flex items-center px-4 py-2 text-gray-700 bg-white border border-gray-300 rounded-lg hover:bg-gray-50 transition-colors"
          >
            <svg class="h-4 w-4 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M10 19l-7-7m0 0l7-7m-7 7h18" />
            </svg>
            Back
          </button>
        </div>
      </div>
    </div>

    <!-- Loading State -->
    <div v-if="loading" class="flex justify-center py-12">
      <svg class="animate-spin h-8 w-8 text-blue-600" fill="none" viewBox="0 0 24 24">
        <circle class="opacity-25" cx="12" cy="12" r="10" stroke="currentColor" stroke-width="4"></circle>
        <path class="opacity-75" fill="currentColor" d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4zm2 5.291A7.962 7.962 0 014 12H0c0 3.042 1.135 5.824 3 7.938l3-2.647z"></path>
      </svg>
    </div>

    <!-- Error State -->
    <div v-else-if="error" class="bg-red-50 border border-red-200 text-red-700 px-4 py-3 rounded-lg">
      {{ error }}
      <button @click="fetchTenant" class="underline ml-2">Retry</button>
    </div>

    <!-- Tabs -->
    <div v-else class="bg-white border border-gray-200 rounded-xl shadow-sm overflow-hidden">
      <!-- Tab Navigation -->
      <div class="border-b border-gray-200">
        <nav class="flex -mb-px">
          <button
            v-for="tab in tabs"
            :key="tab.id"
            @click="activeTab = tab.id"
            :class="[
              'px-6 py-4 text-sm font-medium border-b-2 transition-colors',
              activeTab === tab.id
                ? 'border-blue-600 text-blue-600'
                : 'border-transparent text-gray-600 hover:text-gray-800 hover:border-gray-300'
            ]"
          >
            <div class="flex items-center gap-2">
              <component :is="tab.icon" class="h-5 w-5" />
              {{ tab.label }}
            </div>
          </button>
        </nav>
      </div>

      <!-- Tab Content -->
      <div class="p-6">
        <!-- Overview Tab -->
        <div v-if="activeTab === 'overview'">
          <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
            <!-- Basic Information -->
            <div class="bg-gray-50 rounded-lg p-4">
              <h3 class="text-lg font-semibold text-gray-900 mb-4">Basic Information</h3>
              <dl class="space-y-3">
                <div>
                  <dt class="text-sm font-medium text-gray-600">Name</dt>
                  <dd class="text-sm text-gray-900 mt-1">{{ tenant.name }}</dd>
                </div>
                <div>
                  <dt class="text-sm font-medium text-gray-600">Slug</dt>
                  <dd class="text-sm text-gray-900 mt-1">{{ tenant.slug }}</dd>
                </div>
                <div>
                  <dt class="text-sm font-medium text-gray-600">Subscription Plan</dt>
                  <dd class="mt-1">
                    <span 
                      class="inline-flex px-2.5 py-0.5 rounded-full text-xs font-medium capitalize"
                      :class="getPlanBadgeClass(tenant.subscription_plan)"
                    >
                      {{ tenant.subscription_plan }}
                    </span>
                  </dd>
                </div>
                <div>
                  <dt class="text-sm font-medium text-gray-600">Status</dt>
                  <dd class="mt-1">
                    <span 
                      :class="tenant.is_active ? 'bg-green-100 text-green-800' : 'bg-red-100 text-red-800'" 
                      class="inline-flex px-2.5 py-0.5 rounded-full text-xs font-medium"
                    >
                      {{ tenant.is_active ? 'Active' : 'Inactive' }}
                    </span>
                  </dd>
                </div>
              </dl>
            </div>

            <!-- Statistics -->
            <div class="bg-gray-50 rounded-lg p-4">
              <h3 class="text-lg font-semibold text-gray-900 mb-4">Statistics</h3>
              <dl class="space-y-3">
                <div>
                  <dt class="text-sm font-medium text-gray-600">Clinics</dt>
                  <dd class="text-2xl font-bold text-gray-900 mt-1">{{ tenant.clinics_count || 0 }}</dd>
                </div>
                <div>
                  <dt class="text-sm font-medium text-gray-600">Total Users</dt>
                  <dd class="text-2xl font-bold text-gray-900 mt-1">{{ tenant.users_count || 0 }}</dd>
                </div>
                <div>
                  <dt class="text-sm font-medium text-gray-600">Created</dt>
                  <dd class="text-sm text-gray-900 mt-1">{{ formatDate(tenant.created_at) }}</dd>
                </div>
              </dl>
            </div>

            <!-- Subscription Details -->
            <div class="bg-gray-50 rounded-lg p-4">
              <h3 class="text-lg font-semibold text-gray-900 mb-4">Subscription</h3>
              <dl class="space-y-3">
                <div v-if="tenant.subscription_starts_at">
                  <dt class="text-sm font-medium text-gray-600">Start Date</dt>
                  <dd class="text-sm text-gray-900 mt-1">{{ formatDate(tenant.subscription_starts_at) }}</dd>
                </div>
                <div v-if="tenant.subscription_ends_at">
                  <dt class="text-sm font-medium text-gray-600">End Date</dt>
                  <dd class="text-sm text-gray-900 mt-1">{{ formatDate(tenant.subscription_ends_at) }}</dd>
                </div>
                <div v-if="tenant.trial_ends_at">
                  <dt class="text-sm font-medium text-gray-600">Trial Ends</dt>
                  <dd class="text-sm text-gray-900 mt-1">{{ formatDate(tenant.trial_ends_at) }}</dd>
                </div>
              </dl>
            </div>

            <!-- Contact Information -->
            <div class="bg-gray-50 rounded-lg p-4">
              <h3 class="text-lg font-semibold text-gray-900 mb-4">Contact</h3>
              <dl class="space-y-3">
                <div v-if="tenant.email">
                  <dt class="text-sm font-medium text-gray-600">Email</dt>
                  <dd class="text-sm text-gray-900 mt-1">{{ tenant.email }}</dd>
                </div>
                <div v-if="tenant.phone_number">
                  <dt class="text-sm font-medium text-gray-600">Phone</dt>
                  <dd class="text-sm text-gray-900 mt-1">{{ tenant.phone_number }}</dd>
                </div>
                <div v-if="tenant.address">
                  <dt class="text-sm font-medium text-gray-600">Address</dt>
                  <dd class="text-sm text-gray-900 mt-1">{{ tenant.address }}</dd>
                </div>
              </dl>
            </div>
          </div>
        </div>

        <!-- Roles Tab -->
        <div v-if="activeTab === 'roles'">
          <TenantRolesManagement :tenant-id="tenantId" />
        </div>

        <!-- Users Tab -->
        <div v-if="activeTab === 'users'">
          <!-- Filters -->
          <div class="flex flex-col sm:flex-row gap-3 mb-6">
            <div class="relative flex-1">
              <svg class="absolute left-3 top-1/2 -translate-y-1/2 w-4 h-4 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M21 21l-6-6m2-5a7 7 0 11-14 0 7 7 0 0114 0z" />
              </svg>
              <input
                v-model="usersSearch"
                type="text"
                placeholder="Search users..."
                class="w-full pl-10 pr-4 py-2 border border-gray-300 rounded-lg text-sm focus:ring-2 focus:ring-blue-500 focus:border-transparent"
                @input="debouncedFetchUsers"
              />
            </div>
            <select
              v-model="usersFilter"
              class="px-3 py-2 border border-gray-300 rounded-lg text-sm focus:ring-2 focus:ring-blue-500 focus:border-transparent"
              @change="fetchTenantUsers"
            >
              <option value="">All Roles</option>
              <option value="owner">Owner</option>
              <option value="branch_manager">Branch Manager</option>
              <option value="dermatologist">Dermatologist</option>
              <option value="staff">Staff</option>
            </select>
          </div>

          <!-- Users Loading -->
          <div v-if="usersLoading" class="flex justify-center py-8">
            <svg class="animate-spin h-6 w-6 text-blue-600" fill="none" viewBox="0 0 24 24">
              <circle class="opacity-25" cx="12" cy="12" r="10" stroke="currentColor" stroke-width="4"></circle>
              <path class="opacity-75" fill="currentColor" d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4zm2 5.291A7.962 7.962 0 014 12H0c0 3.042 1.135 5.824 3 7.938l3-2.647z"></path>
            </svg>
          </div>

          <!-- Users Error -->
          <div v-else-if="usersError" class="bg-red-50 border border-red-200 text-red-700 px-4 py-3 rounded-lg text-sm">
            {{ usersError }}
            <button @click="fetchTenantUsers" class="underline ml-2">Retry</button>
          </div>

          <!-- Users List -->
          <div v-else-if="tenantUsers.length > 0">
            <div class="overflow-x-auto">
              <table class="w-full text-sm">
                <thead>
                  <tr class="border-b border-gray-200">
                    <th class="text-left py-3 px-2 font-medium text-gray-600">User</th>
                    <th class="text-left py-3 px-2 font-medium text-gray-600">Role</th>
                    <th class="text-left py-3 px-2 font-medium text-gray-600">Position</th>
                  </tr>
                </thead>
                <tbody>
                  <tr v-for="user in tenantUsers" :key="user.id" class="border-b border-gray-100 hover:bg-gray-50">
                    <td class="py-3 px-2">
                      <div class="flex items-center gap-3">
                        <div class="h-8 w-8 rounded-full bg-gradient-to-br from-blue-500 to-blue-600 flex items-center justify-center text-white font-medium text-xs flex-shrink-0">
                          {{ getInitials(user.name) }}
                        </div>
                        <div class="min-w-0">
                          <p class="font-medium text-gray-900 truncate">{{ user.name }}</p>
                          <p class="text-xs text-gray-500 truncate">{{ user.email }}</p>
                        </div>
                      </div>
                    </td>
                    <td class="py-3 px-2">
                      <span :class="getUserRoleBadge(user.user_type)">
                        {{ formatUserRole(user.user_type) }}
                      </span>
                    </td>
                    <td class="py-3 px-2">
                      <span v-if="user.hr_employee?.position" class="text-gray-900">
                        {{ user.hr_employee.position.title }}
                      </span>
                      <span v-else class="text-gray-400 italic text-xs">—</span>
                    </td>
                  </tr>
                </tbody>
              </table>
            </div>

            <!-- Pagination -->
            <div v-if="usersMeta.last_page > 1" class="flex items-center justify-between mt-4 pt-4 border-t border-gray-200">
              <p class="text-sm text-gray-600">
                Showing {{ (usersMeta.current_page - 1) * usersMeta.per_page + 1 }}–{{ Math.min(usersMeta.current_page * usersMeta.per_page, usersMeta.total) }} of {{ usersMeta.total }}
              </p>
              <div class="flex gap-1">
                <button
                  :disabled="usersMeta.current_page <= 1"
                  @click="usersPage--; fetchTenantUsers()"
                  class="px-3 py-1.5 text-sm border border-gray-300 rounded-lg hover:bg-gray-50 disabled:opacity-50 disabled:cursor-not-allowed"
                >
                  Previous
                </button>
                <button
                  :disabled="usersMeta.current_page >= usersMeta.last_page"
                  @click="usersPage++; fetchTenantUsers()"
                  class="px-3 py-1.5 text-sm border border-gray-300 rounded-lg hover:bg-gray-50 disabled:opacity-50 disabled:cursor-not-allowed"
                >
                  Next
                </button>
              </div>
            </div>
          </div>

          <!-- Empty State -->
          <div v-else class="text-center py-12">
            <svg class="mx-auto h-12 w-12 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17 20h5v-2a3 3 0 00-5.356-1.857M17 20H7m10 0v-2c0-.656-.126-1.283-.356-1.857M7 20H2v-2a3 3 0 015.356-1.857M7 20v-2c0-.656.126-1.283.356-1.857m0 0a5.002 5.002 0 019.288 0M15 7a3 3 0 11-6 0 3 3 0 016 0z" />
            </svg>
            <h3 class="mt-4 text-sm font-medium text-gray-900">No users found</h3>
            <p class="mt-1 text-sm text-gray-500">This tenant has no users matching your criteria.</p>
          </div>
        </div>
      </div>
    </div>

  </div>
</template>

<script setup>
import { ref, computed, onMounted, watch } from 'vue'
import { useRoute } from 'vue-router'
import { tenantService } from '@/services/tenant'
import TenantRolesManagement from '@/components/tenants/TenantRolesManagement.vue'

const route = useRoute()
const tenantId = computed(() => parseInt(route.params.id))

const loading = ref(true)
const error = ref(null)
const tenant = ref(null)
const activeTab = ref('overview')

// Users tab state
const tenantUsers = ref([])
const usersLoading = ref(false)
const usersError = ref(null)
const usersSearch = ref('')
const usersFilter = ref('')
const usersPage = ref(1)
const usersMeta = ref({ current_page: 1, last_page: 1, per_page: 15, total: 0 })

let debounceTimer = null

const tabs = [
  {
    id: 'overview',
    label: 'Overview',
    icon: 'IconInfo'
  },
  {
    id: 'roles',
    label: 'Roles & Permissions',
    icon: 'IconShield'
  },
  {
    id: 'users',
    label: 'Users',
    icon: 'IconUsers'
  }
]

// Icon components (inline SVG)
const IconInfo = {
  template: `
    <svg fill="none" stroke="currentColor" viewBox="0 0 24 24">
      <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M13 16h-1v-4h-1m1-4h.01M21 12a9 9 0 11-18 0 9 9 0 0118 0z" />
    </svg>
  `
}

const IconShield = {
  template: `
    <svg fill="none" stroke="currentColor" viewBox="0 0 24 24">
      <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m5.618-4.016A11.955 11.955 0 0112 2.944a11.955 11.955 0 01-8.618 3.04A12.02 12.02 0 003 9c0 5.591 3.824 10.29 9 11.622 5.176-1.332 9-6.03 9-11.622 0-1.042-.133-2.052-.382-3.016z" />
    </svg>
  `
}

const IconUsers = {
  template: `
    <svg fill="none" stroke="currentColor" viewBox="0 0 24 24">
      <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17 20h5v-2a3 3 0 00-5.356-1.857M17 20H7m10 0v-2c0-.656-.126-1.283-.356-1.857M7 20H2v-2a3 3 0 015.356-1.857M7 20v-2c0-.656.126-1.283.356-1.857m0 0a5.002 5.002 0 019.288 0M15 7a3 3 0 11-6 0 3 3 0 016 0zm6 3a2 2 0 11-4 0 2 2 0 014 0zM7 10a2 2 0 11-4 0 2 2 0 014 0z" />
    </svg>
  `
}

const fetchTenant = async () => {
  loading.value = true
  error.value = null
  try {
    const response = await tenantService.getTenant(tenantId.value)
    if (response.success) {
      tenant.value = response.data
    } else {
      error.value = 'Failed to load tenant details'
    }
  } catch (err) {
    error.value = err.response?.data?.message || 'Failed to load tenant details'
  } finally {
    loading.value = false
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

const formatDate = (dateString) => {
  if (!dateString) return 'N/A'
  const date = new Date(dateString)
  return date.toLocaleDateString('en-US', { 
    year: 'numeric', 
    month: 'long', 
    day: 'numeric' 
  })
}

// ─── Users Tab Methods ──────────────────────────────

const fetchTenantUsers = async () => {
  usersLoading.value = true
  usersError.value = null
  try {
    const response = await tenantService.getTenantUsers(tenantId.value, {
      page: usersPage.value,
      per_page: 15,
      search: usersSearch.value || undefined,
      user_type: usersFilter.value || undefined,
    })
    if (response.success) {
      tenantUsers.value = response.data
      usersMeta.value = response.meta
    }
  } catch (err) {
    usersError.value = err.response?.data?.message || 'Failed to load users'
  } finally {
    usersLoading.value = false
  }
}

const debouncedFetchUsers = () => {
  clearTimeout(debounceTimer)
  debounceTimer = setTimeout(() => {
    usersPage.value = 1
    fetchTenantUsers()
  }, 300)
}

const formatUserRole = (role) => {
  const labels = {
    owner: 'Owner',
    platform_admin: 'Platform Admin',
    branch_manager: 'Branch Manager',
    clinic_admin: 'Admin',
    dermatologist: 'Dermatologist',
    staff: 'Staff',
    patient: 'Patient'
  }
  return labels[role] || role
}

const getUserRoleBadge = (role) => {
  const base = 'px-2 py-0.5 text-xs font-medium rounded-full'
  const colors = {
    owner: 'bg-green-100 text-green-800',
    platform_admin: 'bg-purple-100 text-purple-800',
    branch_manager: 'bg-blue-100 text-blue-800',
    clinic_admin: 'bg-blue-100 text-blue-800',
    dermatologist: 'bg-purple-100 text-purple-800',
    staff: 'bg-gray-100 text-gray-800',
    patient: 'bg-amber-100 text-amber-800'
  }
  return `${base} ${colors[role] || 'bg-gray-100 text-gray-800'}`
}

onMounted(() => {
  fetchTenant()
})

// Lazy-load users when Users tab is activated
watch(activeTab, (newTab) => {
  if (newTab === 'users' && tenantUsers.value.length === 0) {
    fetchTenantUsers()
  }
})
</script>
