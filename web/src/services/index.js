import apiClient from './api'

export const authService = {
  async login(email, password) {
    const response = await apiClient.post('/auth/login', { email, password })
    return response.data
  },

  async register(data) {
    const response = await apiClient.post('/auth/register', data)
    return response.data
  },

  async logout() {
    const response = await apiClient.post('/auth/logout')
    return response.data
  },

  async getCurrentUser() {
    const response = await apiClient.get('/auth/me')
    return response.data
  },

  async resendEmailVerification() {
    const response = await apiClient.post('/auth/email/resend-verification')
    return response.data
  },

  async verifyEmail(verificationUrl) {
    const response = await apiClient.get(verificationUrl)
    return response.data
  }
}

export const credentialService = {
  async getSubmissions(params = {}) {
    const response = await apiClient.get('/admin/credentials', { params })
    return response.data
  },

  async getSubmissionById(id) {
    const response = await apiClient.get(`/admin/credentials/${id}`)
    return response.data
  },

  async approveSubmission(id, adminNotes = '') {
    const response = await apiClient.post(`/admin/credentials/${id}/approve`, {
      admin_notes: adminNotes
    })
    return response.data
  },

  async rejectSubmission(id, rejectionReason) {
    const response = await apiClient.post(`/admin/credentials/${id}/reject`, {
      rejection_reason: rejectionReason
    })
    return response.data
  }
}

export const dashboardService = {
  // Get RBAC-controlled dashboard widgets
  async getDashboard() {
    const response = await apiClient.get('/dashboard')
    return response.data
  },

  // Get dashboard widget visibility (DERIVED from permissions)
  async getWidgets() {
    const response = await apiClient.get('/dashboard/widgets')
    return response.data
  },

  // Legacy method for backwards compatibility
  async getStats() {
    const response = await apiClient.get('/dashboard')
    return response.data
  }
}

// Product service wrapper for marketplace
export const productService = {
  async getProducts(params = {}) {
    const response = await apiClient.get('/products', { params })
    return response.data
  },

  async getProduct(id) {
    const response = await apiClient.get(`/products/${id}`)
    return response.data
  }
}

// Service service wrapper for marketplace
export const serviceService = {
  async getServices(params = {}) {
    const response = await apiClient.get('/services', { params })
    return response.data
  },

  async getService(id) {
    const response = await apiClient.get(`/services/${id}`)
    return response.data
  },

  async getAvailableSlots(id, date) {
    const response = await apiClient.get(`/services/${id}/available-slots`, {
      params: { date }
    })
    return response.data
  }
}

// Import and re-export consultation service
import { consultationService } from './consultations'
export { consultationService }

// Import and re-export schedule service
import { scheduleService } from './schedule'
export { scheduleService }

// Import and re-export dermatologist service
import { dermatologistService } from './dermatologist'
export { dermatologistService }

// Import and re-export notification service
import { notificationService } from './notification'
export { notificationService }

// Import and re-export roles service
import { rolesService } from './roles'
export { rolesService }

// Import and re-export analytics service
import { analyticsService } from './analytics'
export { analyticsService }

// Import and re-export finance services
import { platformFinanceService } from './platformFinance'
export { platformFinanceService }

import { tenantFinanceService } from './tenantFinance'
export { tenantFinanceService }

// Import and re-export CRM service
import { crmService } from './crm'
export { crmService }

// Import and re-export SCM service
import { scmService } from './scm'
export { scmService }

// Import and re-export support chat service
import { supportChatService } from './supportChat'
export { supportChatService }
