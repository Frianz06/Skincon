import api from './api'

export const scmService = {
  // ─── Suppliers ────────────────────────────────────────
  async getSuppliers(params = {}) {
    const response = await api.get('/scm/suppliers', { params })
    return response.data
  },

  async getSupplier(id) {
    const response = await api.get(`/scm/suppliers/${id}`)
    return response.data
  },

  async createSupplier(data) {
    const response = await api.post('/scm/suppliers', data)
    return response.data
  },

  async updateSupplier(id, data) {
    const response = await api.put(`/scm/suppliers/${id}`, data)
    return response.data
  },

  async deleteSupplier(id) {
    const response = await api.delete(`/scm/suppliers/${id}`)
    return response.data
  },

  // ─── Purchase Orders ──────────────────────────────────
  async getPurchaseOrders(params = {}) {
    const response = await api.get('/scm/purchase-orders', { params })
    return response.data
  },

  async getPurchaseOrder(id) {
    const response = await api.get(`/scm/purchase-orders/${id}`)
    return response.data
  },

  async createPurchaseOrder(data) {
    const response = await api.post('/scm/purchase-orders', data)
    return response.data
  },

  async updatePurchaseOrder(id, data) {
    const response = await api.put(`/scm/purchase-orders/${id}`, data)
    return response.data
  },

  async submitPurchaseOrder(id) {
    const response = await api.post(`/scm/purchase-orders/${id}/submit`)
    return response.data
  },

  async approvePurchaseOrder(id) {
    const response = await api.post(`/scm/purchase-orders/${id}/approve`)
    return response.data
  },

  async rejectPurchaseOrder(id, reason) {
    const response = await api.post(`/scm/purchase-orders/${id}/reject`, { rejection_reason: reason })
    return response.data
  },

  async receivePurchaseOrder(id, items) {
    const response = await api.post(`/scm/purchase-orders/${id}/receive`, { items })
    return response.data
  },

  async deletePurchaseOrder(id) {
    const response = await api.delete(`/scm/purchase-orders/${id}`)
    return response.data
  },

  // ─── Stock ────────────────────────────────────────────
  async getStockMovements(params = {}) {
    const response = await api.get('/scm/stock-movements', { params })
    return response.data
  },

  async getProductStockHistory(productId, params = {}) {
    const response = await api.get(`/scm/stock-movements/product/${productId}`, { params })
    return response.data
  },

  async createStockAdjustment(data) {
    const response = await api.post('/scm/stock-adjustments', data)
    return response.data
  },

  // ─── Reports ────────────────────────────────────────
  async getStockValuationReport() {
    const response = await api.get('/scm/reports/stock-valuation')
    return response.data
  },

  async getSupplierSummaryReport() {
    const response = await api.get('/scm/reports/supplier-summary')
    return response.data
  },

  async getMovementSummaryReport(params = {}) {
    const response = await api.get('/scm/reports/movement-summary', { params })
    return response.data
  },
}
