import api from './api'

export default {
  // Get all orders for clinic (admin)
  async getOrders(params = {}) {
    const response = await api.get('/admin/orders', { params })
    return response.data
  },

  // Get order statistics
  async getStatistics() {
    const response = await api.get('/admin/orders/statistics')
    return response.data
  },

  // Get single order details
  async getOrder(orderNumber) {
    const response = await api.get(`/admin/orders/${orderNumber}`)
    return response.data
  },

  // Confirm a pending order
  async confirmOrder(orderNumber) {
    const response = await api.post(`/admin/orders/${orderNumber}/confirm`)
    return response.data
  },

  // Start processing an order
  async processOrder(orderNumber) {
    const response = await api.post(`/admin/orders/${orderNumber}/process`)
    return response.data
  },

  // Ship an order
  async shipOrder(orderNumber, trackingNumber = null) {
    const response = await api.post(`/admin/orders/${orderNumber}/ship`, {
      tracking_number: trackingNumber
    })
    return response.data
  },

  // Mark order as delivered
  async deliverOrder(orderNumber) {
    const response = await api.post(`/admin/orders/${orderNumber}/deliver`)
    return response.data
  },

  // Complete an order
  async completeOrder(orderNumber) {
    const response = await api.post(`/admin/orders/${orderNumber}/complete`)
    return response.data
  },

  // Reject an order
  async rejectOrder(orderNumber, reason) {
    const response = await api.post(`/admin/orders/${orderNumber}/reject`, {
      reason
    })
    return response.data
  },

  // Update payment status
  async updatePaymentStatus(orderNumber, paymentStatus) {
    const response = await api.post(`/admin/orders/${orderNumber}/payment`, {
      payment_status: paymentStatus
    })
    return response.data
  },

  // Direct purchase (Buy Now) - Patient
  async buyNow(data) {
    const response = await api.post('/orders/buy-now', data)
    return response.data
  }
}
