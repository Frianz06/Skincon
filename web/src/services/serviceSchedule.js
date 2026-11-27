import apiClient from './api'

export const serviceScheduleService = {
  // Get service's weekly schedule
  async getSchedule(serviceId) {
    const response = await apiClient.get(`/services/${serviceId}/schedule`)
    return response.data
  },

  // Update single day schedule
  async updateSchedule(serviceId, dayOfWeek, scheduleData) {
    const response = await apiClient.post(`/services/${serviceId}/schedule`, {
      day_of_week: dayOfWeek,
      ...scheduleData
    })
    return response.data
  },

  // Bulk update all days
  async bulkUpdateSchedule(serviceId, schedules) {
    const response = await apiClient.put(`/services/${serviceId}/schedule/bulk`, { schedules })
    return response.data
  },

  // Delete schedule for a day
  async deleteSchedule(serviceId, dayOfWeek) {
    const response = await apiClient.delete(`/services/${serviceId}/schedule/${dayOfWeek}`)
    return response.data
  },

  // Get blocked dates
  async getBlockedDates(serviceId) {
    const response = await apiClient.get(`/services/${serviceId}/blocked-dates`)
    return response.data
  },

  // Add blocked date
  async addBlockedDate(serviceId, blockedDate) {
    const response = await apiClient.post(`/services/${serviceId}/blocked-dates`, blockedDate)
    return response.data
  },

  // Remove blocked date
  async removeBlockedDate(serviceId, id) {
    const response = await apiClient.delete(`/services/${serviceId}/blocked-dates/${id}`)
    return response.data
  },

  // Get available dates (for patients)
  async getAvailableDates(serviceId) {
    const response = await apiClient.get(`/services/${serviceId}/available-dates`)
    return response.data
  },

  // Get available slots for a date (for patients)
  async getAvailableSlots(serviceId, date) {
    const response = await apiClient.get(`/services/${serviceId}/available-slots`, {
      params: { date }
    })
    return response.data
  }
}
