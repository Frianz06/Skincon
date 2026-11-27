<template>
  <div>
    <!-- Credential Verification Banner for Unverified Dermatologists -->
    <div v-if="authStore.needsCredentialSubmission" class="mb-6 bg-gradient-to-r from-amber-50 to-orange-50 border border-amber-200 rounded-xl p-4 sm:p-6">
      <div class="flex flex-col sm:flex-row sm:items-center gap-4">
        <div class="flex items-center gap-3 flex-1">
          <div class="p-3 bg-amber-100 rounded-full">
            <svg class="h-6 w-6 text-amber-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m5.618-4.016A11.955 11.955 0 0112 2.944a11.955 11.955 0 01-8.618 3.04A12.02 12.02 0 003 9c0 5.591 3.824 10.29 9 11.622 5.176-1.332 9-6.03 9-11.622 0-1.042-.133-2.052-.382-3.016z" />
            </svg>
          </div>
          <div>
            <h3 class="font-semibold text-amber-900">Complete Your Verification</h3>
            <p class="text-sm text-amber-700 mt-0.5">
              Submit your credentials to unlock all features and start accepting patients.
            </p>
          </div>
        </div>
        <router-link 
          to="/credential-submission"
          class="inline-flex items-center justify-center px-4 py-2.5 bg-amber-600 text-white font-medium rounded-lg hover:bg-amber-700 transition-colors shadow-sm"
        >
          <svg class="h-4 w-4 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z" />
          </svg>
          Submit Credentials
        </router-link>
      </div>
    </div>

    <!-- Header -->
    <div class="mb-8">
      <h1 class="text-3xl font-bold text-gray-900">Dashboard</h1>
      <p class="mt-2 text-sm text-gray-600">
        Welcome back, <span class="font-medium">{{ user?.name || authStore.user?.name }}</span>
        <span v-if="userRoles.length" class="ml-2">
          <span v-for="role in userRoles" :key="role"
                class="inline-flex items-center px-2 py-0.5 rounded-full text-xs font-medium bg-blue-100 text-blue-800 ml-1">
            {{ formatRole(role) }}
          </span>
        </span>
      </p>
      <p v-if="clinicName" class="mt-1 text-sm text-gray-500 flex items-center gap-1">
        <svg class="h-4 w-4" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 21V5a2 2 0 00-2-2H7a2 2 0 00-2 2v16m14 0h2m-2 0h-5m-9 0H3m2 0h5M9 7h1m-1 4h1m4-4h1m-1 4h1m-5 10v-5a1 1 0 011-1h2a1 1 0 011 1v5m-4 0h4" /></svg>
        {{ clinicName }}
      </p>
    </div>

    <!-- Loading State -->
    <div v-if="loading" class="flex items-center justify-center py-12">
      <div class="animate-spin rounded-full h-10 w-10 border-b-2 border-blue-600"></div>
      <span class="ml-3 text-gray-600">Loading dashboard...</span>
    </div>

    <!-- Error State -->
    <div v-else-if="error" class="bg-red-50 border border-red-200 rounded-lg p-6 mb-6">
      <div class="flex items-start">
        <svg class="h-6 w-6 text-red-600 flex-shrink-0" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8v4m0 4h.01M21 12a9 9 0 11-18 0 9 9 0 0118 0z" />
        </svg>
        <div class="ml-3">
          <h3 class="text-sm font-semibold text-red-800">Failed to load dashboard</h3>
          <p class="mt-1 text-sm text-red-700">{{ error }}</p>
          <button @click="fetchDashboard" class="mt-2 text-sm font-medium text-red-600 hover:text-red-500">
            Try again →
          </button>
        </div>
      </div>
    </div>

    <!-- Dashboard Content -->
    <div v-else class="space-y-8">
      <!-- Patient Widgets -->
      <PatientWidgets
        v-if="isPatient"
        :consultations="widgets.consultations"
        :appointments="widgets.appointments"
        :orders="widgets.orders"
      />

      <!-- Super Admin Widgets -->
      <SuperAdminWidgets 
        v-if="hasAnyWidget(['credentials', 'users', 'clinics'])"
        :credentials="widgets.credentials"
        :users="widgets.users"
        :clinics="widgets.clinics"
      />

      <!-- Clinic Admin Widgets -->
      <ClinicAdminWidgets
        v-if="hasAnyWidget(['revenue', 'appointments', 'orders', 'products', 'services']) && !isSuperAdminOnly && !isPatient"
        :revenue="widgets.revenue"
        :appointments="widgets.appointments"
        :orders="widgets.orders"
        :products="widgets.products"
        :services="widgets.services"
        :consultations="widgets.consultations"
      />

      <!-- Dermatologist Widgets -->
      <DermatologistWidgets
        v-if="hasAnyWidget(['schedule']) || (isDermatologist && widgets.consultations)"
        :schedule="widgets.schedule"
        :consultations="isDermatologist ? widgets.consultations : null"
      />

      <!-- Empty State -->
      <div v-if="!hasAnyWidgets" class="bg-white border border-gray-200 rounded-xl shadow-sm p-12 text-center">
        <svg class="mx-auto h-16 w-16 text-gray-400 mb-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 5a1 1 0 011-1h14a1 1 0 011 1v2a1 1 0 01-1 1H5a1 1 0 01-1-1V5zM4 13a1 1 0 011-1h6a1 1 0 011 1v6a1 1 0 01-1 1H5a1 1 0 01-1-1v-6zM16 13a1 1 0 011-1h2a1 1 0 011 1v6a1 1 0 01-1 1h-2a1 1 0 01-1-1v-6z" />
        </svg>
        <h3 class="text-lg font-medium text-gray-900 mb-2">No Dashboard Widgets</h3>
        <p class="text-gray-500 max-w-md mx-auto">
          Your account doesn't have any dashboard widgets assigned. Please contact your administrator if you believe this is an error.
        </p>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, computed, onMounted } from 'vue'
import { dashboardService } from '@/services'
import { useAuthStore } from '@/stores/auth'
import SuperAdminWidgets from '@/components/dashboard/SuperAdminWidgets.vue'
import ClinicAdminWidgets from '@/components/dashboard/ClinicAdminWidgets.vue'
import DermatologistWidgets from '@/components/dashboard/DermatologistWidgets.vue'
import PatientWidgets from '@/components/dashboard/PatientWidgets.vue'

const authStore = useAuthStore()

const loading = ref(true)
const error = ref(null)
const widgets = ref({})
const user = ref(null)
const userRoles = ref([])

const isSuperAdminOnly = computed(() => {
  return userRoles.value.length === 1 && userRoles.value.includes('platform_admin')
})

const isDermatologist = computed(() => {
  return userRoles.value.includes('dermatologist')
})

const isPatient = computed(() => {
  return userRoles.value.includes('patient') || user.value?.is_patient
})

const clinicName = computed(() => {
  const u = user.value || authStore.user
  return u?.owned_clinic?.name || u?.tenant?.name || null
})

const hasAnyWidgets = computed(() => {
  return Object.keys(widgets.value).length > 0
})

const hasAnyWidget = (widgetNames) => {
  return widgetNames.some(name => widgets.value[name])
}

const formatRole = (role) => {
  return role.replace(/_/g, ' ').replace(/\b\w/g, l => l.toUpperCase())
}

const fetchDashboard = async () => {
  loading.value = true
  error.value = null
  
  try {
    const response = await dashboardService.getDashboard()
    
    if (response.success && response.data) {
      widgets.value = response.data.widgets || {}
      user.value = response.data.user || authStore.user
      userRoles.value = response.data.user?.roles || []
    }
  } catch (err) {
    console.error('Dashboard error:', err)
    error.value = err.friendlyMessage || 'Failed to load dashboard data'
  } finally {
    loading.value = false
  }
}

onMounted(() => {
  fetchDashboard()
})
</script>
