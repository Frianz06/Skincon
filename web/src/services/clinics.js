import apiClient from './api';

export default {
  /**
   * Get paginated list of clinics
   */
  getClinics(params = {}) {
    return apiClient.get('/clinics', { params });
  },

  /**
   * Get single clinic details
   */
  getClinic(id) {
    return apiClient.get(`/clinics/${id}`);
  },

  /**
   * Get active clinics for dropdown
   */
  getActiveClinics() {
    return apiClient.get('/clinics/active');
  },

  /**
   * Get list of cities
   */
  getCities() {
    return apiClient.get('/clinics/cities');
  },

  /**
   * Get list of provinces
   */
  getProvinces() {
    return apiClient.get('/clinics/provinces');
  },

  /**
   * Create new clinic
   */
  createClinic(data) {
    return apiClient.post('/clinics', data, {
      headers: { 'Content-Type': 'multipart/form-data' },
    });
  },

  /**
   * Update existing clinic (using POST with _method=PUT for multipart/form-data compatibility)
   */
  updateClinic(id, data) {
    return apiClient.post(`/clinics/${id}`, data, {
      headers: { 'Content-Type': 'multipart/form-data' },
    });
  },

  /**
   * Delete clinic
   */
  deleteClinic(id) {
    return apiClient.delete(`/clinics/${id}`);
  },
};
