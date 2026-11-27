import apiClient from './api'

// Support Ticket service (API endpoints remain under /hr/helpdesk for backward compatibility)
export const hrHelpdeskService = {
  // ─── Admin / Support Agent endpoints ───────────────────────────────
  async getTickets(params = {}) {
    const response = await apiClient.get('/hr/helpdesk/tickets', { params })
    return response.data
  },

  async getTicket(id) {
    const response = await apiClient.get(`/hr/helpdesk/tickets/${id}`)
    return response.data
  },

  async getTicketMessages(ticketId) {
    const response = await apiClient.get(`/hr/helpdesk/tickets/${ticketId}/messages`)
    return response.data
  },

  async sendManagerMessage(ticketId, data) {
    const isFormData = data instanceof FormData
    const response = await apiClient.post(`/hr/helpdesk/tickets/${ticketId}/messages`, data, {
      headers: isFormData ? { 'Content-Type': 'multipart/form-data' } : {}
    })
    return response.data
  },

  async getAssignableUsers() {
    const response = await apiClient.get('/hr/helpdesk/tickets/assignable-users')
    return response.data
  },

  async assignTicket(id, assignedTo) {
    const response = await apiClient.post(`/hr/helpdesk/tickets/${id}/assign`, { assigned_to: assignedTo })
    return response.data
  },

  async updateTicketStatus(id, status) {
    const response = await apiClient.patch(`/hr/helpdesk/tickets/${id}/status`, { status })
    return response.data
  },

  async updateTicketPriority(id, priority) {
    const response = await apiClient.patch(`/hr/helpdesk/tickets/${id}/priority`, { priority })
    return response.data
  },

  async getTicketStatistics() {
    const response = await apiClient.get('/hr/helpdesk/tickets/statistics')
    return response.data
  },

  async deleteMessage(messageId) {
    const response = await apiClient.delete(`/hr/helpdesk/messages/${messageId}`)
    return response.data
  },

  // ─── User self-service endpoints ────────────────────
  async getMyTickets(params = {}) {
    const response = await apiClient.get('/hr/helpdesk/my-tickets', { params })
    return response.data
  },

  async createTicket(data) {
    const response = await apiClient.post('/hr/helpdesk/my-tickets', data)
    return response.data
  },

  async getMyTicket(id) {
    const response = await apiClient.get(`/hr/helpdesk/my-tickets/${id}`)
    return response.data
  },

  async getMyTicketMessages(id) {
    const response = await apiClient.get(`/hr/helpdesk/my-tickets/${id}/messages`)
    return response.data
  },

  async sendEmployeeMessage(ticketId, data) {
    const isFormData = data instanceof FormData
    const response = await apiClient.post(`/hr/helpdesk/my-tickets/${ticketId}/messages`, data, {
      headers: isFormData ? { 'Content-Type': 'multipart/form-data' } : {}
    })
    return response.data
  },

  async getHelpdeskUnreadCount() {
    const response = await apiClient.get('/hr/helpdesk/my-tickets/unread-count')
    return response.data
  }
}
