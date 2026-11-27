import axios from 'axios'
import { redactCredentials } from './sanitizeError'

const apiClient = axios.create({
  baseURL: import.meta.env.VITE_API_BASE_URL || 'http://127.0.0.1:8000/api',
  headers: {
    'Content-Type': 'application/json',
    'Accept': 'application/json'
  }
})

// Request interceptor - add auth token and tenant context
apiClient.interceptors.request.use(
  (config) => {
    // Add auth token
    const token = localStorage.getItem('auth_token')
    if (token) {
      config.headers.Authorization = `Bearer ${token}`
    }
    
    // Add X-Tenant-ID header for super admin tenant context switching
    // Only add if a specific tenant is selected (super admin viewing specific tenant)
    const selectedTenantId = localStorage.getItem('selected_tenant_id')
    if (selectedTenantId) {
      config.headers['X-Tenant-ID'] = selectedTenantId
    }
    
    return config
  },
  (error) => {
    return Promise.reject(error)
  }
)

// Response interceptor - handle errors
apiClient.interceptors.response.use(
  (response) => response,
  (error) => {
    const status = error.response?.status
    const message = error.response?.data?.message

    // Handle different error types
    if (status === 401) {
      // Unauthorized - clear token and redirect to login
      // But skip redirect if we're already on a login/register/auth endpoint
      const isAuthRequest = error.config?.url?.includes('/auth/')
      if (!isAuthRequest) {
        localStorage.removeItem('auth_token')
        localStorage.removeItem('user')
        window.location.href = '/login'
      }
    } else if (status === 403) {
      // Forbidden - user doesn't have permission
      error.friendlyMessage = message || 'You do not have permission to access this resource. Please contact your administrator.'
      error.friendlyTitle = 'Access Denied'
    } else if (status === 404) {
      // Not found
      error.friendlyMessage = message || 'The requested resource was not found.'
      error.friendlyTitle = 'Not Found'
    } else if (status === 422) {
      // Validation error
      error.friendlyMessage = message || 'Please check your input and try again.'
      error.friendlyTitle = 'Validation Error'
    } else if (status >= 500) {
      // Server error
      error.friendlyMessage = 'An unexpected server error occurred. Please try again later.'
      error.friendlyTitle = 'Server Error'
    } else if (!error.response) {
      // Network error
      error.friendlyMessage = 'Unable to connect to the server. Please check your internet connection.'
      error.friendlyTitle = 'Connection Error'
    }

    // Strip the bearer token and request body before this error can reach
    // any console, logger or error-reporting service.
    return Promise.reject(redactCredentials(error))
  }
)

export default apiClient
