import apiClient from './api'

export const tenantFinanceService = {
  // Tenant Finance Dashboard
  async getDashboard() {
    const response = await apiClient.get('/tenant/finance/dashboard')
    return response.data
  },

  // Commission Records
  async getCommissions(params = {}) {
    const response = await apiClient.get('/tenant/finance/commissions', { params })
    return response.data
  },

  // Subscription
  async getSubscription() {
    const response = await apiClient.get('/tenant/finance/subscription')
    return response.data
  },

  async upgradeSubscription(plan, paymentReference = null) {
    const response = await apiClient.post('/tenant/finance/subscription/upgrade', {
      plan,
      payment_reference: paymentReference,
    })
    return response.data
  },
}
