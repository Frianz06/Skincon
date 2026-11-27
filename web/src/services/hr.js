import api from './api'

export default {
  // ─── Positions ──────────────────────────────────────────
  async getPositions(params = {}) {
    const response = await api.get('/hr/positions', { params })
    return response.data
  },

  async getPosition(id) {
    const response = await api.get(`/hr/positions/${id}`)
    return response.data
  },

  async createPosition(data) {
    const response = await api.post('/hr/positions', data)
    return response.data
  },

  async updatePosition(id, data) {
    const response = await api.put(`/hr/positions/${id}`, data)
    return response.data
  },

  async deletePosition(id) {
    const response = await api.delete(`/hr/positions/${id}`)
    return response.data
  },

  // ─── Employees ──────────────────────────────────────────
  async getEmployees(params = {}) {
    const response = await api.get('/hr/employees', { params })
    return response.data
  },

  async getEmployee(id) {
    const response = await api.get(`/hr/employees/${id}`)
    return response.data
  },

  async createEmployee(data) {
    const response = await api.post('/hr/employees', data)
    return response.data
  },

  async updateEmployee(id, data) {
    const response = await api.put(`/hr/employees/${id}`, data)
    return response.data
  },

  async deleteEmployee(id) {
    const response = await api.delete(`/hr/employees/${id}`)
    return response.data
  },

  async getEmployeeSummary() {
    const response = await api.get('/hr/employees/summary')
    return response.data
  },

  async getAvailableUsers() {
    const response = await api.get('/hr/employees/available-users')
    return response.data
  },

  // ─── Work Schedules ────────────────────────────────────
  async getWorkSchedules(params = {}) {
    const response = await api.get('/hr/work-schedules', { params })
    return response.data
  },

  async getWorkSchedule(id) {
    const response = await api.get(`/hr/work-schedules/${id}`)
    return response.data
  },

  async createWorkSchedule(data) {
    const response = await api.post('/hr/work-schedules', data)
    return response.data
  },

  async updateWorkSchedule(id, data) {
    const response = await api.put(`/hr/work-schedules/${id}`, data)
    return response.data
  },

  async deleteWorkSchedule(id) {
    const response = await api.delete(`/hr/work-schedules/${id}`)
    return response.data
  },

  // ─── Payroll Config ───────────────────────────────────
  async getPayrollConfig() {
    const response = await api.get('/hr/payroll-config')
    return response.data
  },

  async updatePayrollConfig(data) {
    const response = await api.put('/hr/payroll-config', data)
    return response.data
  },

  // ─── Employee Schedule ────────────────────────────────
  async assignEmployeeSchedule(id, data) {
    const response = await api.put(`/hr/employees/${id}/schedule`, data)
    return response.data
  },

  // ─── Attendance ─────────────────────────────────────────
  async getAttendance(params = {}) {
    const response = await api.get('/hr/attendance', { params })
    return response.data
  },

  async getAttendanceEntry(id) {
    const response = await api.get(`/hr/attendance/${id}`)
    return response.data
  },

  async clockIn(data = {}) {
    const response = await api.post('/hr/attendance/clock-in', data)
    return response.data
  },

  async clockOut(data = {}) {
    const response = await api.post('/hr/attendance/clock-out', data)
    return response.data
  },

  async adjustAttendance(id, data) {
    const response = await api.put(`/hr/attendance/${id}/adjust`, data)
    return response.data
  },

  async approveOvertime(id, data) {
    const response = await api.post(`/hr/attendance/${id}/overtime/approve`, data)
    return response.data
  },

  async rejectOvertime(id, data = {}) {
    const response = await api.post(`/hr/attendance/${id}/overtime/reject`, data)
    return response.data
  },

  async getAttendanceSummary(employeeId, params = {}) {
    const response = await api.get(`/hr/attendance/employee/${employeeId}/summary`, { params })
    return response.data
  },

  async getMyAttendanceStatus() {
    const response = await api.get('/hr/attendance/my-status')
    return response.data
  },

  // ─── Leave Types ────────────────────────────────────────
  async getLeaveTypes(params = {}) {
    const response = await api.get('/hr/leave-types', { params })
    return response.data
  },

  async createLeaveType(data) {
    const response = await api.post('/hr/leave-types', data)
    return response.data
  },

  async updateLeaveType(id, data) {
    const response = await api.put(`/hr/leave-types/${id}`, data)
    return response.data
  },

  async deleteLeaveType(id) {
    const response = await api.delete(`/hr/leave-types/${id}`)
    return response.data
  },

  // ─── Leave Requests ─────────────────────────────────────
  async getLeaveRequests(params = {}) {
    const response = await api.get('/hr/leaves', { params })
    return response.data
  },

  async getLeaveRequest(id) {
    const response = await api.get(`/hr/leaves/${id}`)
    return response.data
  },

  async createLeaveRequest(data) {
    const response = await api.post('/hr/leaves', data)
    return response.data
  },

  async approveLeave(id, data = {}) {
    const response = await api.post(`/hr/leaves/${id}/approve`, data)
    return response.data
  },

  async rejectLeave(id, data) {
    const response = await api.post(`/hr/leaves/${id}/reject`, data)
    return response.data
  },

  async cancelLeave(id) {
    const response = await api.post(`/hr/leaves/${id}/cancel`)
    return response.data
  },

  async getLeaveBalances(employeeId, params = {}) {
    const response = await api.get(`/hr/leaves/employee/${employeeId}/balances`, { params })
    return response.data
  },

  async initializeLeaveBalances(employeeId, params = {}) {
    const response = await api.post(`/hr/leaves/employee/${employeeId}/initialize-balances`, params)
    return response.data
  },

  async getAllLeaveBalances(params = {}) {
    const response = await api.get('/hr/leave-balances', { params })
    return response.data
  },

  async updateLeaveBalance(id, data) {
    const response = await api.put(`/hr/leave-balances/${id}`, data)
    return response.data
  },

  async getMyLeaves(params = {}) {
    const response = await api.get('/hr/leaves/my-leaves', { params })
    return response.data
  },

  // ─── Salary Components ──────────────────────────────────
  async getSalaryComponents(params = {}) {
    const response = await api.get('/hr/salary-components', { params })
    return response.data
  },

  async createSalaryComponent(data) {
    const response = await api.post('/hr/salary-components', data)
    return response.data
  },

  async updateSalaryComponent(id, data) {
    const response = await api.put(`/hr/salary-components/${id}`, data)
    return response.data
  },

  async deleteSalaryComponent(id) {
    const response = await api.delete(`/hr/salary-components/${id}`)
    return response.data
  },

  // ─── Payroll Runs ───────────────────────────────────────
  async getPayrollRuns(params = {}) {
    const response = await api.get('/hr/payroll', { params })
    return response.data
  },

  async getPayrollRun(id) {
    const response = await api.get(`/hr/payroll/${id}`)
    return response.data
  },

  async createPayrollRun(data) {
    const response = await api.post('/hr/payroll', data)
    return response.data
  },

  async computePayroll(id, employeeIds = null) {
    const data = employeeIds ? { employee_ids: employeeIds } : {}
    const response = await api.post(`/hr/payroll/${id}/compute`, data)
    return response.data
  },

  async submitPayroll(id) {
    const response = await api.post(`/hr/payroll/${id}/submit`)
    return response.data
  },

  // Alias used by PayrollDetail.vue and PayrollRunsList.vue
  async submitPayrollForApproval(id) {
    return this.submitPayroll(id)
  },

  async approvePayroll(id, data = {}) {
    const response = await api.post(`/hr/payroll/${id}/approve`, data)
    return response.data
  },

  async rejectPayroll(id, data) {
    const response = await api.post(`/hr/payroll/${id}/reject`, data)
    return response.data
  },

  async releasePayroll(id) {
    const response = await api.post(`/hr/payroll/${id}/release`)
    return response.data
  },

  async approveAndReleasePayroll(id) {
    const response = await api.post(`/hr/payroll/${id}/approve-and-release`)
    return response.data
  },

  async deletePayrollRun(id) {
    const response = await api.delete(`/hr/payroll/${id}`)
    return response.data
  },

  // ─── Payslips ───────────────────────────────────────────
  async getPayslips(params = {}) {
    const response = await api.get('/hr/payslips', { params })
    return response.data
  },

  async getPayslip(id) {
    const response = await api.get(`/hr/payslips/${id}`)
    return response.data
  },

  async getMyPayslips(params = {}) {
    const response = await api.get('/hr/payslips/my-payslips', { params })
    return response.data
  },
}
