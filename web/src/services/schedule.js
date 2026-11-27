import apiClient from './api'

export const scheduleService = {
  // Get dermatologist's weekly schedule
  async getMySchedule() {
    const response = await apiClient.get('/schedule')
    return response.data
  },

  // Update single day schedule
  async updateSchedule(dayOfWeek, scheduleData) {
    const response = await apiClient.post('/schedule', {
      day_of_week: dayOfWeek,
      ...scheduleData
    })
    return response.data
  },

  // Bulk update all days
  async bulkUpdateSchedule(schedules) {
    const response = await apiClient.put('/schedule/bulk', { schedules })
    return response.data
  },

  // Get blocked dates
  async getBlockedDates(params = {}) {
    const response = await apiClient.get('/schedule/blocked-dates', { params })
    return response.data
  },

  // Add blocked date
  async addBlockedDate(blockedDate) {
    const response = await apiClient.post('/schedule/blocked-dates', blockedDate)
    return response.data
  },

  // Remove blocked date
  async removeBlockedDate(id) {
    const response = await apiClient.delete(`/schedule/blocked-dates/${id}`)
    return response.data
  },

  // Get upcoming consultations for the dermatologist
  async getUpcomingConsultations(params = {}) {
    const response = await apiClient.get('/consultations', {
      params: {
        status: 'scheduled,in_progress',
        upcoming: true,
        ...params
      }
    })
    return response.data
  },

  // Get consultations for calendar view (includes all scheduled)
  async getCalendarConsultations(startDate, endDate) {
    const response = await apiClient.get('/consultations', {
      params: {
        start_date: startDate,
        end_date: endDate,
        with_schedule: true
      }
    })
    return response.data
  },

  // Get break times
  async getBreakTimes() {
    const response = await apiClient.get('/schedule/break-times')
    return response.data
  },

  // Add a break time for a day of week
  async addBreakTime(breakTime) {
    const response = await apiClient.post('/schedule/break-times', breakTime)
    return response.data
  },

  // Remove a break time
  async removeBreakTime(id) {
    const response = await apiClient.delete(`/schedule/break-times/${id}`)
    return response.data
  },

  // [Admin] Get a dermatologist's schedule (for owner/clinic_admin)
  async getDermatologistSchedule(dermatologistId) {
    const response = await apiClient.get(`/admin/dermatologists/${dermatologistId}/schedule`)
    return response.data
  },

  // [Admin] Bulk update a dermatologist's schedule (for owner/clinic_admin)
  async adminBulkUpdateSchedule(dermatologistId, schedules) {
    const response = await apiClient.put(`/admin/dermatologists/${dermatologistId}/schedule/bulk`, { schedules })
    return response.data
  },

  // [Admin] Get a dermatologist's consultations (for owner/clinic_admin calendar view)
  async getDermatologistConsultations(dermatologistId, params = {}) {
    const response = await apiClient.get(`/admin/dermatologists/${dermatologistId}/consultations`, { params })
    return response.data
  },

  // [Admin] Break time management for a specific dermatologist
  async getAdminBreakTimes(dermatologistId) {
    const response = await apiClient.get(`/admin/dermatologists/${dermatologistId}/schedule/break-times`)
    return response.data
  },

  async adminAddBreakTime(dermatologistId, breakTime) {
    const response = await apiClient.post(`/admin/dermatologists/${dermatologistId}/schedule/break-times`, breakTime)
    return response.data
  },

  async adminRemoveBreakTime(dermatologistId, id) {
    const response = await apiClient.delete(`/admin/dermatologists/${dermatologistId}/schedule/break-times/${id}`)
    return response.data
  }
}
