import apiClient from './api'

export const consultationService = {
  // Get all consultations (with filters)
  async getConsultations(params = {}) {
    const response = await apiClient.get('/consultations', { params })
    return response.data
  },

  // Get dermatologist's consultations
  async getDermatologistConsultations(params = {}) {
    const response = await apiClient.get('/consultations/as-dermatologist', { params })
    return response.data
  },

  // Get single consultation
  async getConsultation(id) {
    const response = await apiClient.get(`/consultations/${id}`)
    return response.data
  },

  // Create consultation
  async createConsultation(formData) {
    const response = await apiClient.post('/consultations', formData, {
      headers: {
        'Content-Type': 'multipart/form-data'
      }
    })
    return response.data
  },

  // Update consultation
  async updateConsultation(id, data) {
    const response = await apiClient.put(`/consultations/${id}`, data)
    return response.data
  },

  // Delete consultation
  async deleteConsultation(id) {
    const response = await apiClient.delete(`/consultations/${id}`)
    return response.data
  },

  // Assign to dermatologist (Accept consultation)
  // dermatologistId is optional - backend will use pre-selected or current user
  async assignConsultation(id, dermatologistId = null) {
    const payload = dermatologistId ? { dermatologist_id: dermatologistId } : {}
    const response = await apiClient.post(`/consultations/${id}/assign`, payload)
    return response.data
  },

  // Reject consultation (Dermatologist declines)
  async rejectConsultation(id, reason) {
    const response = await apiClient.post(`/consultations/${id}/reject`, { reason })
    return response.data
  },

  // Start consultation
  async startConsultation(id) {
    const response = await apiClient.post(`/consultations/${id}/start`)
    return response.data
  },

  // Complete consultation
  async completeConsultation(id) {
    const response = await apiClient.post(`/consultations/${id}/complete`)
    return response.data
  },

  // Close consultation chat
  async closeConsultation(id) {
    const response = await apiClient.post(`/consultations/${id}/close`)
    return response.data
  },

  // Reopen completed consultation
  async reopenConsultation(id) {
    const response = await apiClient.post(`/consultations/${id}/reopen`)
    return response.data
  },

  // Get new (unseen) consultation count for sidebar badge
  async getNewCount() {
    const response = await apiClient.get('/consultations/new-count')
    return response.data
  },

  // Mark consultations as seen (clears the badge)
  async markSeen() {
    const response = await apiClient.post('/consultations/mark-seen')
    return response.data
  },

  // Cancel consultation
  async cancelConsultation(id, reason) {
    const response = await apiClient.post(`/consultations/${id}/cancel`, { reason })
    return response.data
  },

  // Collect payment for pay-later consultation (dermatologist action)
  async collectPayment(id, paymentReference = null) {
    const payload = paymentReference ? { payment_reference: paymentReference } : {}
    const response = await apiClient.post(`/consultations/${id}/collect-payment`, payload)
    return response.data
  },

  // =====================
  // MESSAGE METHODS
  // =====================

  // Get messages for a consultation
  async getMessages(consultationId) {
    const response = await apiClient.get(`/consultations/${consultationId}/messages`)
    return response.data
  },

  // Send text message
  async sendMessage(consultationId, message) {
    const response = await apiClient.post(`/consultations/${consultationId}/messages`, {
      message
    })
    return response.data
  },

  // Send image message
  async sendImageMessage(consultationId, imageFile) {
    const formData = new FormData()
    formData.append('image', imageFile)
    const response = await apiClient.post(`/consultations/${consultationId}/messages`, formData, {
      headers: {
        'Content-Type': 'multipart/form-data'
      }
    })
    return response.data
  },

  // Send product/service recommendation
  async sendRecommendation(consultationId, { productId, serviceId, message }) {
    const payload = { message }
    if (productId) payload.product_id = productId
    if (serviceId) payload.service_id = serviceId
    const response = await apiClient.post(`/consultations/${consultationId}/messages/recommendation`, payload)
    return response.data
  },

  // Get unread count for a consultation
  async getUnreadCount(consultationId) {
    const response = await apiClient.get(`/consultations/${consultationId}/messages/unread-count`)
    return response.data
  },

  // Get total unread across all consultations
  async getTotalUnread() {
    const response = await apiClient.get('/messages/unread-total')
    return response.data
  },

  // Mark message as read
  async markMessageAsRead(messageId) {
    const response = await apiClient.patch(`/messages/${messageId}/read`)
    return response.data
  },

  // Delete message
  async deleteMessage(messageId) {
    const response = await apiClient.delete(`/messages/${messageId}`)
    return response.data
  },

  // =====================
  // DIAGNOSIS METHODS
  // =====================

  // Get diagnosis for a consultation
  async getDiagnosis(consultationId) {
    const response = await apiClient.get(`/consultations/${consultationId}/diagnosis`)
    return response.data
  },

  // Create or update diagnosis
  async saveDiagnosis(consultationId, diagnosisData) {
    const response = await apiClient.post(`/consultations/${consultationId}/diagnosis`, diagnosisData)
    return response.data
  },

  // Update existing diagnosis
  async updateDiagnosis(diagnosisId, diagnosisData) {
    const response = await apiClient.put(`/diagnoses/${diagnosisId}`, diagnosisData)
    return response.data
  },

  // Add prescription to diagnosis
  async addPrescription(diagnosisId, prescriptionData) {
    const response = await apiClient.post(`/diagnoses/${diagnosisId}/prescription`, prescriptionData)
    return response.data
  },

  // Get patient's diagnosis history
  async getPatientDiagnoses(params = {}) {
    const response = await apiClient.get('/patients/diagnoses', { params })
    return response.data
  },

  // Get dermatologist's diagnosis history
  async getDermatologistDiagnoses(params = {}) {
    const response = await apiClient.get('/dermatologists/diagnoses', { params })
    return response.data
  }
}
