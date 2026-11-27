<template>
  <div class="relative" ref="dropdownRef">
    <!-- Tenant Selector Button -->
    <button
      @click="toggleDropdown"
      class="flex items-center gap-2 px-3 py-2 text-sm font-medium text-gray-700 bg-white border border-gray-300 rounded-lg hover:bg-gray-50 focus:outline-none focus:ring-2 focus:ring-blue-500 focus:ring-offset-1 transition-colors"
      :class="{ 'ring-2 ring-blue-500': isOpen }"
    >
      <!-- Tenant Icon -->
      <div class="flex-shrink-0">
        <svg class="h-5 w-5 text-gray-500" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 21V5a2 2 0 00-2-2H7a2 2 0 00-2 2v16m14 0h2m-2 0h-5m-9 0H3m2 0h5M9 7h1m-1 4h1m4-4h1m-1 4h1m-5 10v-5a1 1 0 011-1h2a1 1 0 011 1v5m-4 0h4" />
        </svg>
      </div>
      
      <!-- Selected Tenant Name -->
      <span class="max-w-[140px] truncate">
        {{ tenantStore.activeTenantName }}
      </span>
      
      <!-- Dropdown Arrow -->
      <svg 
        class="h-4 w-4 text-gray-400 transition-transform" 
        :class="{ 'rotate-180': isOpen }"
        fill="none" 
        stroke="currentColor" 
        viewBox="0 0 24 24"
      >
        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 9l-7 7-7-7" />
      </svg>
    </button>

    <!-- Dropdown Menu -->
    <Transition
      enter-active-class="transition ease-out duration-100"
      enter-from-class="transform opacity-0 scale-95"
      enter-to-class="transform opacity-100 scale-100"
      leave-active-class="transition ease-in duration-75"
      leave-from-class="transform opacity-100 scale-100"
      leave-to-class="transform opacity-0 scale-95"
    >
      <div
        v-if="isOpen"
        class="absolute left-0 mt-2 w-64 bg-white rounded-lg shadow-lg border border-gray-200 z-50 overflow-hidden"
      >
        <!-- Search Input -->
        <div class="p-3 border-b border-gray-100">
          <div class="relative">
            <svg class="absolute left-3 top-1/2 -translate-y-1/2 h-4 w-4 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M21 21l-6-6m2-5a7 7 0 11-14 0 7 7 0 0114 0z" />
            </svg>
            <input
              v-model="searchQuery"
              type="text"
              placeholder="Search tenants..."
              class="w-full pl-9 pr-3 py-2 text-sm border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent"
            />
          </div>
        </div>

        <!-- All Tenants Option (View All) -->
        <div class="p-2 border-b border-gray-100">
          <button
            @click="selectTenant(null)"
            class="w-full flex items-center gap-3 px-3 py-2 text-sm rounded-lg transition-colors"
            :class="!tenantStore.selectedTenantId ? 'bg-blue-50 text-blue-700' : 'text-gray-700 hover:bg-gray-100'"
          >
            <div class="flex-shrink-0 h-8 w-8 bg-gradient-to-br from-gray-100 to-gray-200 rounded-lg flex items-center justify-center">
              <svg class="h-4 w-4 text-gray-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 6a2 2 0 012-2h2a2 2 0 012 2v2a2 2 0 01-2 2H6a2 2 0 01-2-2V6zM14 6a2 2 0 012-2h2a2 2 0 012 2v2a2 2 0 01-2 2h-2a2 2 0 01-2-2V6zM4 16a2 2 0 012-2h2a2 2 0 012 2v2a2 2 0 01-2 2H6a2 2 0 01-2-2v-2zM14 16a2 2 0 012-2h2a2 2 0 012 2v2a2 2 0 01-2 2h-2a2 2 0 01-2-2v-2z" />
              </svg>
            </div>
            <div class="flex-1 text-left">
              <p class="font-medium">All Tenants</p>
              <p class="text-xs text-gray-500">View data from all tenants</p>
            </div>
            <svg v-if="!tenantStore.selectedTenantId" class="h-5 w-5 text-blue-600" fill="currentColor" viewBox="0 0 20 20">
              <path fill-rule="evenodd" d="M16.707 5.293a1 1 0 010 1.414l-8 8a1 1 0 01-1.414 0l-4-4a1 1 0 011.414-1.414L8 12.586l7.293-7.293a1 1 0 011.414 0z" clip-rule="evenodd" />
            </svg>
          </button>
        </div>

        <!-- Tenants List -->
        <div class="max-h-64 overflow-y-auto p-2">
          <!-- Loading State -->
          <div v-if="tenantStore.tenantsLoading" class="flex items-center justify-center py-8">
            <svg class="animate-spin h-6 w-6 text-blue-600" fill="none" viewBox="0 0 24 24">
              <circle class="opacity-25" cx="12" cy="12" r="10" stroke="currentColor" stroke-width="4"></circle>
              <path class="opacity-75" fill="currentColor" d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4zm2 5.291A7.962 7.962 0 014 12H0c0 3.042 1.135 5.824 3 7.938l3-2.647z"></path>
            </svg>
          </div>

          <!-- Error State -->
          <div v-else-if="tenantStore.tenantsError" class="py-6 text-center">
            <p class="text-sm text-red-600">{{ tenantStore.tenantsError }}</p>
            <button @click="tenantStore.fetchTenants()" class="mt-2 text-sm text-blue-600 hover:underline">
              Try again
            </button>
          </div>

          <!-- Empty State -->
          <div v-else-if="filteredTenants.length === 0" class="py-6 text-center">
            <p class="text-sm text-gray-500">No tenants found</p>
          </div>

          <!-- Tenant Items -->
          <template v-else>
            <button
              v-for="tenant in filteredTenants"
              :key="tenant.id"
              @click="selectTenant(tenant)"
              class="w-full flex items-center gap-3 px-3 py-2 text-sm rounded-lg transition-colors mb-1"
              :class="tenantStore.selectedTenantId == tenant.id ? 'bg-blue-50 text-blue-700' : 'text-gray-700 hover:bg-gray-100'"
            >
              <!-- Tenant Avatar -->
              <div 
                class="flex-shrink-0 h-8 w-8 rounded-lg flex items-center justify-center text-white font-semibold text-xs"
                :class="getPlanColor(tenant.subscription_plan)"
              >
                {{ getInitials(tenant.name) }}
              </div>
              
              <!-- Tenant Info -->
              <div class="flex-1 text-left min-w-0">
                <p class="font-medium truncate">{{ tenant.name }}</p>
                <p class="text-xs text-gray-500 capitalize">{{ tenant.subscription_plan }} Plan</p>
              </div>
              
              <!-- Selected Check -->
              <svg v-if="tenantStore.selectedTenantId == tenant.id" class="h-5 w-5 text-blue-600" fill="currentColor" viewBox="0 0 20 20">
                <path fill-rule="evenodd" d="M16.707 5.293a1 1 0 010 1.414l-8 8a1 1 0 01-1.414 0l-4-4a1 1 0 011.414-1.414L8 12.586l7.293-7.293a1 1 0 011.414 0z" clip-rule="evenodd" />
              </svg>
            </button>
          </template>
        </div>

        <!-- Footer -->
        <div class="p-2 border-t border-gray-100 bg-gray-50">
          <router-link 
            to="/tenants" 
            class="flex items-center justify-center gap-2 w-full px-3 py-2 text-sm font-medium text-blue-600 rounded-lg hover:bg-blue-50 transition-colors"
            @click="isOpen = false"
          >
            <svg class="h-4 w-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M10.325 4.317c.426-1.756 2.924-1.756 3.35 0a1.724 1.724 0 002.573 1.066c1.543-.94 3.31.826 2.37 2.37a1.724 1.724 0 001.065 2.572c1.756.426 1.756 2.924 0 3.35a1.724 1.724 0 00-1.066 2.573c.94 1.543-.826 3.31-2.37 2.37a1.724 1.724 0 00-2.572 1.065c-.426 1.756-2.924 1.756-3.35 0a1.724 1.724 0 00-2.573-1.066c-1.543.94-3.31-.826-2.37-2.37a1.724 1.724 0 00-1.065-2.572c-1.756-.426-1.756-2.924 0-3.35a1.724 1.724 0 001.066-2.573c-.94-1.543.826-3.31 2.37-2.37.996.608 2.296.07 2.572-1.065z" />
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 12a3 3 0 11-6 0 3 3 0 016 0z" />
            </svg>
            Manage Tenants
          </router-link>
        </div>
      </div>
    </Transition>
  </div>
</template>

<script setup>
import { ref, computed, onMounted, onUnmounted } from 'vue'
import { useTenantStore } from '@/stores/tenant'

const tenantStore = useTenantStore()
const dropdownRef = ref(null)
const isOpen = ref(false)
const searchQuery = ref('')

// Computed
const filteredTenants = computed(() => {
  if (!searchQuery.value) {
    return tenantStore.tenants
  }
  const query = searchQuery.value.toLowerCase()
  return tenantStore.tenants.filter(tenant => 
    tenant.name.toLowerCase().includes(query) ||
    tenant.slug.toLowerCase().includes(query)
  )
})

// Methods
const toggleDropdown = () => {
  isOpen.value = !isOpen.value
  if (isOpen.value && tenantStore.tenants.length === 0) {
    tenantStore.fetchTenants()
  }
}

const selectTenant = (tenant) => {
  if (tenant) {
    tenantStore.selectTenant(tenant)
  } else {
    tenantStore.clearSelectedTenant()
  }
  isOpen.value = false
  searchQuery.value = ''
  
  // Reload the current page to refresh data with new tenant context
  window.location.reload()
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

// Click outside handler
const handleClickOutside = (event) => {
  if (dropdownRef.value && !dropdownRef.value.contains(event.target)) {
    isOpen.value = false
  }
}

onMounted(() => {
  document.addEventListener('click', handleClickOutside)
})

onUnmounted(() => {
  document.removeEventListener('click', handleClickOutside)
})
</script>
