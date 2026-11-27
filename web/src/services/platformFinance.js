import apiClient from './api'

export const platformFinanceService = {
  // Platform Settings
  async getSettings(group = null) {
    const params = group ? { group } : {}
    const response = await apiClient.get('/platform/settings', { params })
    return response.data
  },

  async updateSettings(settings) {
    const response = await apiClient.put('/platform/settings', { settings })
    return response.data
  },

  // Platform Finance Dashboard
  async getDashboard() {
    const response = await apiClient.get('/platform/finance/dashboard')
    return response.data
  },

  // Commission Management
  async getCommissions(params = {}) {
    const response = await apiClient.get('/platform/finance/commissions', { params })
    return response.data
  },

  async settleCommission(id) {
    const response = await apiClient.post(`/platform/finance/commissions/${id}/settle`)
    return response.data
  },

  // Subscription Management
  async getSubscriptions(params = {}) {
    const response = await apiClient.get('/platform/finance/subscriptions', { params })
    return response.data
  },
}
