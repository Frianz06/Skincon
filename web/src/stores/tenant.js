import { defineStore } from 'pinia'
import { tenantService } from '@/services/tenant'

/**
 * Tenant Store
 * 
 * Manages tenant context for multi-tenancy support.
 * - Super admins can switch between tenants using the tenant selector
 * - Regular users are automatically scoped to their assigned tenant
 * - The selected tenant ID is sent via X-Tenant-ID header in API requests
 */
export const useTenantStore = defineStore('tenant', {
  state: () => ({
    // Current user's tenant (from auth response)
    userTenant: JSON.parse(localStorage.getItem('user_tenant') || 'null'),
    
    // Selected tenant for super admin context switching
    selectedTenantId: localStorage.getItem('selected_tenant_id') || null,
    selectedTenant: JSON.parse(localStorage.getItem('selected_tenant') || 'null'),
    
    // List of all tenants (for super admin dropdown)
    tenants: [],
    tenantsLoading: false,
    tenantsError: null,
    
    // Tenant statistics
    statistics: null,
  }),

  getters: {
    /**
     * Get the currently active tenant ID for API requests
     * Returns selectedTenantId for super admin, or userTenant.id for regular users
     */
    activeTenantId: (state) => {
      // If super admin has selected a tenant, use that
      if (state.selectedTenantId) {
        return state.selectedTenantId
      }
      // Otherwise use user's assigned tenant
      return state.userTenant?.id || null
    },

    /**
     * Get the active tenant object
     */
    activeTenant: (state) => {
      if (state.selectedTenant) {
        return state.selectedTenant
      }
      return state.userTenant || null
    },

    /**
     * Check if super admin is viewing a specific tenant
     */
    isViewingSpecificTenant: (state) => {
      return !!state.selectedTenantId
    },

    /**
     * Get the active tenant name for display
     */
    activeTenantName: (state) => {
      if (state.selectedTenant) {
        return state.selectedTenant.name
      }
      return state.userTenant?.name || 'All Tenants'
    },

    /**
     * Check if user has a tenant assigned
     */
    hasTenant: (state) => {
      return !!state.userTenant?.id
    },
  },

  actions: {
    /**
     * Set the user's tenant from auth response
     */
    setUserTenant(tenant) {
      this.userTenant = tenant
      if (tenant) {
        localStorage.setItem('user_tenant', JSON.stringify(tenant))
      } else {
        localStorage.removeItem('user_tenant')
      }
    },

    /**
     * Select a tenant for super admin context switching
     */
    selectTenant(tenant) {
      if (tenant) {
        this.selectedTenantId = tenant.id.toString()
        this.selectedTenant = tenant
        localStorage.setItem('selected_tenant_id', tenant.id.toString())
        localStorage.setItem('selected_tenant', JSON.stringify(tenant))
      } else {
        this.clearSelectedTenant()
      }
    },

    /**
     * Clear selected tenant (view all tenants)
     */
    clearSelectedTenant() {
      this.selectedTenantId = null
      this.selectedTenant = null
      localStorage.removeItem('selected_tenant_id')
      localStorage.removeItem('selected_tenant')
    },

    /**
     * Fetch all tenants for super admin dropdown
     */
    async fetchTenants() {
      this.tenantsLoading = true
      this.tenantsError = null
      
      try {
        const response = await tenantService.getList()
        if (response.success) {
          this.tenants = response.data
        }
      } catch (error) {
        this.tenantsError = error.response?.data?.message || 'Failed to load tenants'
        console.error('Error fetching tenants:', error)
      } finally {
        this.tenantsLoading = false
      }
    },

    /**
     * Fetch tenant statistics
     */
    async fetchStatistics() {
      try {
        const response = await tenantService.getStatistics()
        if (response.success) {
          this.statistics = response.data
        }
      } catch (error) {
        console.error('Error fetching tenant statistics:', error)
      }
    },

    /**
     * Clear all tenant state (on logout)
     */
    clearAll() {
      this.userTenant = null
      this.selectedTenantId = null
      this.selectedTenant = null
      this.tenants = []
      this.statistics = null
      localStorage.removeItem('user_tenant')
      localStorage.removeItem('selected_tenant_id')
      localStorage.removeItem('selected_tenant')
    },
  },
})
