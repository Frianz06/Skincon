import api from './api'

export const notificationService = {
  // Get notifications with optional filtering
  async getNotifications({ unreadOnly = false, page = 1, perPage = 20 } = {}) {
    try {
      const params = {
        page,
        per_page: perPage,
        ...(unreadOnly && { unread_only: true })
      }
      
      const response = await api.get('/notifications', { params })
      return response.data
    } catch (error) {
      console.error('Error fetching notifications:', error)
      throw error
    }
  },

  // Get unread notification count
  async getUnreadCount() {
    try {
      const response = await api.get('/notifications/unread-count')
      return response.data
    } catch (error) {
      console.error('Error fetching unread count:', error)
      return { success: false, data: { count: 0 } }
    }
  },

  // Mark a notification as read
  async markAsRead(notificationId) {
    try {
      const response = await api.post(`/notifications/${notificationId}/read`)
      return response.data
    } catch (error) {
      console.error('Error marking notification as read:', error)
      throw error
    }
  },

  // Mark all notifications as read
  async markAllAsRead() {
    try {
      const response = await api.post('/notifications/mark-all-read')
      return response.data
    } catch (error) {
      console.error('Error marking all notifications as read:', error)
      throw error
    }
  },

  // Delete a notification
  async deleteNotification(notificationId) {
    try {
      const response = await api.delete(`/notifications/${notificationId}`)
      return response.data
    } catch (error) {
      console.error('Error deleting notification:', error)
      throw error
    }
  },

  // Clear all notifications
  async clearAll() {
    try {
      const response = await api.delete('/notifications')
      return response.data
    } catch (error) {
      console.error('Error clearing notifications:', error)
      throw error
    }
  }
}

export default notificationService
