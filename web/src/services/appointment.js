import api from './api'

export const appointmentService = {
  // Get all appointments (admin)
  getAppointments(params = {}) {
    return api.get('/admin/appointments', { params })
  },

  // Get single appointment
  getAppointment(id) {
    return api.get(`/admin/appointments/${id}`)
  },

  // Get statistics
  getStatistics() {
    return api.get('/admin/appointments/statistics')
  },

  // Confirm appointment
  confirm(id) {
    return api.post(`/admin/appointments/${id}/confirm`)
  },

  // Start appointment
  start(id) {
    return api.post(`/admin/appointments/${id}/start`)
  },

  // Complete appointment
  complete(id, clinicNotes = null) {
    return api.post(`/admin/appointments/${id}/complete`, { clinic_notes: clinicNotes })
  },

  // Mark as no-show
  noShow(id) {
    return api.post(`/admin/appointments/${id}/no-show`)
  },

  // Reject appointment
  reject(id, reason) {
    return api.post(`/admin/appointments/${id}/reject`, { cancellation_reason: reason })
  }
}
