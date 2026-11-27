import apiClient from './api'

export const servicesApi = {
  // Get all services with filters
  getServices(params = {}) {
    return apiClient.get('/services', { params })
  },

  // Get single service
  getService(id) {
    return apiClient.get(`/services/${id}`)
  },

  async getServiceReviews(id, params = {}) {
    const response = await apiClient.get(`/services/${id}/reviews`, { params })
    return response.data
  },

  // Get service categories
  getCategories() {
    return apiClient.get('/services/categories')
  },

  // Create new service
  createService(data) {
    return apiClient.post('/services', data, {
      headers: {
        'Content-Type': 'multipart/form-data'
      }
    })
  },

  // Update service (using POST with _method=PUT for multipart/form-data compatibility)
  updateService(id, data) {
    return apiClient.post(`/services/${id}`, data, {
      headers: {
        'Content-Type': 'multipart/form-data'
      }
    })
  },

  // Delete service
  deleteService(id) {
    return apiClient.delete(`/services/${id}`)
  }
}
