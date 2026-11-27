import api from './api'

export const crmService = {
  // ─── Customers ────────────────────────────────────────
  async getCustomers(params = {}) {
    const response = await api.get('/crm/customers', { params })
    return response.data
  },

  async getCustomer(id) {
    const response = await api.get(`/crm/customers/${id}`)
    return response.data
  },

  async createCustomer(data) {
    const response = await api.post('/crm/customers', data)
    return response.data
  },

  async updateCustomer(id, data) {
    const response = await api.put(`/crm/customers/${id}`, data)
    return response.data
  },

  async deleteCustomer(id) {
    const response = await api.delete(`/crm/customers/${id}`)
    return response.data
  },

  async getCustomerTimeline(id, params = {}) {
    const response = await api.get(`/crm/customers/${id}/timeline`, { params })
    return response.data
  },

  async getCustomerMedicalRecords(id) {
    const response = await api.get(`/crm/customers/${id}/medical-records`)
    return response.data
  },

  async getCustomerStatistics() {
    const response = await api.get('/crm/customers/statistics')
    return response.data
  },

  async importPatients() {
    const response = await api.post('/crm/customers/import-patients')
    return response.data
  },

  // ─── Tags ─────────────────────────────────────────────
  async getTags() {
    const response = await api.get('/crm/tags')
    return response.data
  },

  async createTag(data) {
    const response = await api.post('/crm/tags', data)
    return response.data
  },

  async updateTag(id, data) {
    const response = await api.put(`/crm/tags/${id}`, data)
    return response.data
  },

  async deleteTag(id) {
    const response = await api.delete(`/crm/tags/${id}`)
    return response.data
  },

  // ─── Interactions ─────────────────────────────────────
  async getInteractions(params = {}) {
    const response = await api.get('/crm/interactions', { params })
    return response.data
  },

  async createInteraction(data) {
    const response = await api.post('/crm/interactions', data)
    return response.data
  },

  async updateInteraction(id, data) {
    const response = await api.put(`/crm/interactions/${id}`, data)
    return response.data
  },

  async deleteInteraction(id) {
    const response = await api.delete(`/crm/interactions/${id}`)
    return response.data
  },

  // ─── Tasks ────────────────────────────────────────────
  async getTasks(params = {}) {
    const response = await api.get('/crm/tasks', { params })
    return response.data
  },

  async createTask(data) {
    const response = await api.post('/crm/tasks', data)
    return response.data
  },

  async updateTask(id, data) {
    const response = await api.put(`/crm/tasks/${id}`, data)
    return response.data
  },

  async completeTask(id) {
    const response = await api.post(`/crm/tasks/${id}/complete`)
    return response.data
  },

  async deleteTask(id) {
    const response = await api.delete(`/crm/tasks/${id}`)
    return response.data
  },

  // ─── Reports ────────────────────────────────────────
  async getAcquisitionReport(params = {}) {
    const response = await api.get('/crm/reports/acquisition', { params })
    return response.data
  },

  async getSegmentsReport() {
    const response = await api.get('/crm/reports/segments')
    return response.data
  },

  async getTopCustomers(params = {}) {
    const response = await api.get('/crm/reports/top-customers', { params })
    return response.data
  },
}
