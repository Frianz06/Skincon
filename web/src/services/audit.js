import apiClient from './api'

export const auditService = {
  /**
   * Get audit logs with filtering and pagination
   */
  async getLogs(params = {}) {
    const response = await apiClient.get('/audit-logs', { params })
    return response.data
  },

  /**
   * Get a single audit log entry
   */
  async getLog(id) {
    const response = await apiClient.get(`/audit-logs/${id}`)
    return response.data
  },

  /**
   * Get available filter options
   */
  async getFilters() {
    const response = await apiClient.get('/audit-logs/filters')
    return response.data
  },

  /**
   * Get audit statistics
   */
  async getStatistics(params = {}) {
    const response = await apiClient.get('/audit-logs/statistics', { params })
    return response.data
  },

  /**
   * Get audit logs for a specific entity
   */
  async getLogsForEntity(type, id) {
    const response = await apiClient.get('/audit-logs/entity', {
      params: { type, id }
    })
    return response.data
  },

  /**
   * Export audit logs
   */
  async export(params = {}) {
    const response = await apiClient.get('/audit-logs/export', { params })
    return response.data
  }
}

export default auditService
