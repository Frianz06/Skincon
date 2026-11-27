import apiClient from './api'

export const analyticsService = {
  /**
   * Get summary statistics with period comparison
   */
  async getSummary(days = 30) {
    const response = await apiClient.get('/analytics/summary', {
      params: { days },
    })
    return response.data
  },

  /**
   * Get consultation trends over time
   */
  async getConsultationTrends(days = 30) {
    const response = await apiClient.get('/analytics/consultations/trends', {
      params: { days },
    })
    return response.data
  },

  /**
   * Get consultation status distribution
   */
  async getConsultationDistribution() {
    const response = await apiClient.get('/analytics/consultations/distribution')
    return response.data
  },

  /**
   * Get revenue trends over time
   */
  async getRevenueTrends(days = 30) {
    const response = await apiClient.get('/analytics/revenue/trends', {
      params: { days },
    })
    return response.data
  },

  /**
   * Get order status distribution
   */
  async getOrderDistribution() {
    const response = await apiClient.get('/analytics/orders/distribution')
    return response.data
  },

  /**
   * Get user growth trends (Super Admin only)
   */
  async getUserGrowth(days = 30) {
    const response = await apiClient.get('/analytics/users/growth', {
      params: { days },
    })
    return response.data
  },
}

export default analyticsService
