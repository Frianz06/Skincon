<template>
  <div 
    v-if="tenantStore.isViewingSpecificTenant" 
    class="bg-gradient-to-r from-blue-600 to-blue-700 text-white px-4 py-2.5 flex items-center justify-between"
  >
    <div class="flex items-center gap-3">
      <div class="flex items-center gap-2">
        <svg class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 12a3 3 0 11-6 0 3 3 0 016 0z" />
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M2.458 12C3.732 7.943 7.523 5 12 5c4.478 0 8.268 2.943 9.542 7-1.274 4.057-5.064 7-9.542 7-4.477 0-8.268-2.943-9.542-7z" />
        </svg>
        <span class="text-sm font-medium">Viewing as:</span>
      </div>
      <span class="text-sm font-semibold bg-white/20 px-2.5 py-0.5 rounded-full">
        {{ tenantStore.activeTenantName }}
      </span>
      <span class="text-xs text-blue-200">
        All data is scoped to this tenant
      </span>
    </div>
    <button 
      @click="clearTenantContext"
      class="flex items-center gap-1.5 text-sm font-medium bg-white/20 hover:bg-white/30 px-3 py-1.5 rounded-lg transition-colors"
    >
      <svg class="h-4 w-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12" />
      </svg>
      Exit Tenant View
    </button>
  </div>
</template>

<script setup>
import { useTenantStore } from '@/stores/tenant'

const tenantStore = useTenantStore()

const clearTenantContext = () => {
  tenantStore.clearSelectedTenant()
  window.location.reload()
}
</script>
