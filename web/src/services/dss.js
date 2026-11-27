import apiClient from './api'

export const dssService = {
  async getRecommendations(params = {}) {
    const response = await apiClient.get('/dss/recommendations', { params })
    return response.data
  },

  async getConditions(params = {}) {
    const response = await apiClient.get('/dss/conditions', { params })
    return response.data
  },

  async getSymptoms() {
    const response = await apiClient.get('/dss/symptoms')
    return response.data
  },

  async symptomCheck(data) {
    const response = await apiClient.post('/dss/symptom-check', data)
    return response.data
  },
}
