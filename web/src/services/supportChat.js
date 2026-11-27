import apiClient from './api'

// Staff-side support conversation service
export const supportChatService = {
  // Staff endpoints
  async getConversations(params = {}) {
    const response = await apiClient.get('/crm/conversations', { params })
    return response.data
  },

  async getConversation(id) {
    const response = await apiClient.get(`/crm/conversations/${id}`)
    return response.data
  },

  async getConversationMessages(conversationId) {
    const response = await apiClient.get(`/crm/conversations/${conversationId}/messages`)
    return response.data
  },

  async sendStaffMessage(conversationId, data) {
    const isFormData = data instanceof FormData
    const response = await apiClient.post(`/crm/conversations/${conversationId}/messages`, data, {
      headers: isFormData ? { 'Content-Type': 'multipart/form-data' } : {}
    })
    return response.data
  },

  async assignConversation(id, assignedTo) {
    const response = await apiClient.post(`/crm/conversations/${id}/assign`, { assigned_to: assignedTo })
    return response.data
  },

  async updateConversationStatus(id, status) {
    const response = await apiClient.patch(`/crm/conversations/${id}/status`, { status })
    return response.data
  },

  async updateConversationPriority(id, priority) {
    const response = await apiClient.patch(`/crm/conversations/${id}/priority`, { priority })
    return response.data
  },

  async getConversationStatistics() {
    const response = await apiClient.get('/crm/conversations/statistics')
    return response.data
  },

  async deleteMessage(messageId) {
    const response = await apiClient.delete(`/crm/messages/${messageId}`)
    return response.data
  },

  // Patient endpoints
  async getMyConversations(params = {}) {
    const response = await apiClient.get('/patient/support/conversations', { params })
    return response.data
  },

  async createConversation(data) {
    const response = await apiClient.post('/patient/support/conversations', data)
    return response.data
  },

  async getMyConversation(id) {
    const response = await apiClient.get(`/patient/support/conversations/${id}`)
    return response.data
  },

  async getMyConversationMessages(id) {
    const response = await apiClient.get(`/patient/support/conversations/${id}/messages`)
    return response.data
  },

  async sendPatientMessage(conversationId, data) {
    const isFormData = data instanceof FormData
    const response = await apiClient.post(`/patient/support/conversations/${conversationId}/messages`, data, {
      headers: isFormData ? { 'Content-Type': 'multipart/form-data' } : {}
    })
    return response.data
  },

  async getSupportUnreadCount() {
    const response = await apiClient.get('/patient/support/conversations/unread-count')
    return response.data
  }
}
