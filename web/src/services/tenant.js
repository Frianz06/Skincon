import apiClient from './api'

/**
 * Tenant Service
 * 
 * API service for tenant management.
 * Used by super admins to manage and switch between tenants.
 */
export const tenantService = {
  /**
   * Get all tenants with pagination and filtering
   */
  async getTenants(params = {}) {
    const response = await apiClient.get('/admin/tenants', { params })
    return response.data
  },

  /**
   * Get simple tenant list for dropdown/selector
   */
  async getList() {
    const response = await apiClient.get('/admin/tenants/list')
    return response.data
  },

  /**
   * Get tenant statistics
   */
  async getStatistics() {
    const response = await apiClient.get('/admin/tenants/statistics')
    return response.data
  },

  /**
   * Get a specific tenant by ID
   */
  async getTenant(id) {
    const response = await apiClient.get(`/admin/tenants/${id}`)
    return response.data
  },

  /**
   * Create a new tenant
   */
  async createTenant(data) {
    const response = await apiClient.post('/admin/tenants', data)
    return response.data
  },

  /**
   * Update an existing tenant
   */
  async updateTenant(id, data) {
    const response = await apiClient.put(`/admin/tenants/${id}`, data)
    return response.data
  },

  /**
   * Delete a tenant
   */
  async deleteTenant(id) {
    const response = await apiClient.delete(`/admin/tenants/${id}`)
    return response.data
  },

  /**
   * Activate a tenant
   */
  async activateTenant(id) {
    const response = await apiClient.post(`/admin/tenants/${id}/activate`)
    return response.data
  },

  /**
   * Deactivate a tenant
   */
  async deactivateTenant(id) {
    const response = await apiClient.post(`/admin/tenants/${id}/deactivate`)
    return response.data
  },

  /**
   * Get users for a specific tenant with pagination and filtering
   */
  async getTenantUsers(id, params = {}) {
    const response = await apiClient.get(`/admin/tenants/${id}/users`, { params })
    return response.data
  },

}

export default tenantService
