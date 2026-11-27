import apiClient from './api'

export const productsApi = {
  // Get all products with filters
  getProducts(params = {}) {
    return apiClient.get('/products', { params })
  },

  // Get single product
  getProduct(id) {
    return apiClient.get(`/products/${id}`)
  },

  // Get product categories
  getCategories() {
    return apiClient.get('/products/categories')
  },

  // Create new product
  createProduct(data) {
    return apiClient.post('/products', data, {
      headers: {
        'Content-Type': 'multipart/form-data'
      }
    })
  },

  // Update product (using POST with _method=PUT for multipart/form-data compatibility)
  updateProduct(id, data) {
    return apiClient.post(`/products/${id}`, data, {
      headers: {
        'Content-Type': 'multipart/form-data'
      }
    })
  },

  // Delete product
  deleteProduct(id) {
    return apiClient.delete(`/products/${id}`)
  }
}
