import apiClient from './api'

export const dermatologistService = {
  async getDermatologists(params = {}) {
    const response = await apiClient.get('/dermatologists', { params })
    return response.data
  },

  async getDermatologist(id) {
    const response = await apiClient.get(`/dermatologists/${id}`)
    return response.data
  },

  async getDermatologistReviews(id, params = {}) {
    const response = await apiClient.get(`/dermatologists/${id}/reviews`, { params })
    return response.data
  },

  async getDermatologistSchedule(id, params = {}) {
    const response = await apiClient.get(`/dermatologists/${id}/schedule`, { params })
    return response.data
  },

  async getDermatologistAvailableSlots(id, date) {
    const response = await apiClient.get(`/dermatologists/${id}/available-slots`, {
      params: { date }
    })
    return response.data
  }
}

export default dermatologistService
