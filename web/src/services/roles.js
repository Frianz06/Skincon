import apiClient from './api'

export const roleService = {
  async getRoles(params = {}) {
    const response = await apiClient.get('/roles', { params })
    return response.data
  },

  async getRole(id) {
    const response = await apiClient.get(`/roles/${id}`)
    return response.data
  },

  async createRole(data) {
    const response = await apiClient.post('/roles', data)
    return response.data
  },

  async updateRole(id, data) {
    const response = await apiClient.put(`/roles/${id}`, data)
    return response.data
  },

  async deleteRole(id) {
    const response = await apiClient.delete(`/roles/${id}`)
    return response.data
  },

  /**
   * Get all permissions (grouped by category)
   * Returns: { grouped: {...}, all: [...] }
   */
  async getPermissions() {
    const response = await apiClient.get('/roles/permissions')
    return response.data
  },

  /**
   * Get assignable permissions for current user
   * Platform users: platform permissions only
   * Tenant users: tenant permissions only
   * Super admin: all permissions
   * Returns: { grouped: {...}, all: [...], labeled: [...] }
   */
  async getAssignablePermissions() {
    const response = await apiClient.get('/roles/permissions/assignable')
    return response.data
  },

  async getUsers(params = {}) {
    const response = await apiClient.get('/roles/users', { params })
    return response.data
  },

  /**
   * Assign a role to a user
   * @param {number} userId - User ID
   * @param {number} roleId - Role ID
   */
  async assignRole(userId, roleId) {
    const response = await apiClient.post('/roles/assign', {
      user_id: userId,
      role_id: roleId
    })
    return response.data
  },

  /**
   * Remove a role from a user
   * @param {number} userId - User ID
   * @param {number} roleId - Role ID
   */
  async removeRole(userId, roleId) {
    const response = await apiClient.post('/roles/unassign', {
      user_id: userId,
      role_id: roleId
    })
    return response.data
  },

  /**
   * Get dashboard widget visibility for current user
   * Dashboard visibility is DERIVED from resource permissions
   * Returns: { users: true, consultations: true, ... }
   */
  async getDashboardWidgets() {
    const response = await apiClient.get('/dashboard/widgets')
    return response.data
  },

  // Legacy method for backwards compatibility
  async assignRoles(userId, roles) {
    // If roles is an array, assign each role
    if (Array.isArray(roles)) {
      const results = []
      for (const roleId of roles) {
        const result = await this.assignRole(userId, roleId)
        results.push(result)
      }
      return { success: true, data: results }
    }
    // If single role
    return this.assignRole(userId, roles)
  }
}

// Export as both names for compatibility
export const rolesService = roleService
export default roleService
