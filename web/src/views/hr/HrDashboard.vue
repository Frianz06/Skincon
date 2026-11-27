<template>
  <div class="p-6">
    <!-- Header -->
    <div class="mb-6">
      <h1 class="text-2xl font-bold text-gray-800">HR Dashboard</h1>
      <p class="text-gray-500 mt-1">Human Resources overview and quick actions</p>
    </div>

    <!-- Loading -->
    <div v-if="loading" class="flex justify-center py-12">
      <div class="animate-spin h-8 w-8 border-4 border-blue-500 rounded-full border-t-transparent"></div>
    </div>

    <!-- Content -->
    <div v-else>
      <!-- Stats Cards -->
      <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-6 mb-8">
        <div class="bg-white rounded-lg shadow p-6">
          <div class="flex items-center">
            <div class="p-3 bg-blue-100 rounded-full">
              <svg class="h-6 w-6 text-blue-600" fill="none" viewBox="0 0 24 24" stroke="currentColor"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17 20h5v-2a3 3 0 00-5.356-1.857M17 20H7m10 0v-2c0-.656-.126-1.283-.356-1.857M7 20H2v-2a3 3 0 015.356-1.857M7 20v-2c0-.656.126-1.283.356-1.857m0 0a5.002 5.002 0 019.288 0M15 7a3 3 0 11-6 0 3 3 0 016 0zm6 3a2 2 0 11-4 0 2 2 0 014 0zM7 10a2 2 0 11-4 0 2 2 0 014 0z" /></svg>
            </div>
            <div class="ml-4">
              <p class="text-sm text-gray-500">Active Employees</p>
              <p class="text-2xl font-bold text-gray-800">{{ summary.total_active || 0 }}</p>
            </div>
          </div>
        </div>

        <div class="bg-white rounded-lg shadow p-6">
          <div class="flex items-center">
            <div class="p-3 bg-yellow-100 rounded-full">
              <svg class="h-6 w-6 text-yellow-600" fill="none" viewBox="0 0 24 24" stroke="currentColor"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8v4l3 3m6-3a9 9 0 11-18 0 9 9 0 0118 0z" /></svg>
            </div>
            <div class="ml-4">
              <p class="text-sm text-gray-500">On Leave</p>
              <p class="text-2xl font-bold text-gray-800">{{ summary.total_on_leave || 0 }}</p>
            </div>
          </div>
        </div>

        <div class="bg-white rounded-lg shadow p-6">
          <div class="flex items-center">
            <div class="p-3 bg-green-100 rounded-full">
              <svg class="h-6 w-6 text-green-600" fill="none" viewBox="0 0 24 24" stroke="currentColor"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M18 9v3m0 0v3m0-3h3m-3 0h-3m-2-5a4 4 0 11-8 0 4 4 0 018 0zM3 20a6 6 0 0112 0v1H3v-1z" /></svg>
            </div>
            <div class="ml-4">
              <p class="text-sm text-gray-500">New Hires (Month)</p>
              <p class="text-2xl font-bold text-gray-800">{{ summary.new_hires_this_month || 0 }}</p>
            </div>
          </div>
        </div>

        <div class="bg-white rounded-lg shadow p-6">
          <div class="flex items-center">
            <div class="p-3 bg-red-100 rounded-full">
              <svg class="h-6 w-6 text-red-600" fill="none" viewBox="0 0 24 24" stroke="currentColor"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 9v2m0 4h.01m-6.938 4h13.856c1.54 0 2.502-1.667 1.732-2.5L13.732 4c-.77-.833-1.964-.833-2.732 0L4.082 16.5c-.77.833.192 2.5 1.732 2.5z" /></svg>
            </div>
            <div class="ml-4">
              <p class="text-sm text-gray-500">Suspended</p>
              <p class="text-2xl font-bold text-gray-800">{{ summary.total_suspended || 0 }}</p>
            </div>
          </div>
        </div>
      </div>

      <!-- Quick Links -->
      <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6 mb-8">
        <router-link to="/hr/employees" class="bg-white rounded-lg shadow p-6 hover:shadow-md transition-shadow group">
          <h3 class="text-lg font-semibold text-gray-800 group-hover:text-blue-600">Employees</h3>
          <p class="text-gray-500 text-sm mt-1">Manage employee records & positions</p>
        </router-link>

        <router-link to="/hr/attendance" class="bg-white rounded-lg shadow p-6 hover:shadow-md transition-shadow group">
          <h3 class="text-lg font-semibold text-gray-800 group-hover:text-blue-600">Attendance</h3>
          <p class="text-gray-500 text-sm mt-1">Track time entries, clock in/out, adjustments</p>
        </router-link>

        <router-link to="/hr/leaves" class="bg-white rounded-lg shadow p-6 hover:shadow-md transition-shadow group">
          <h3 class="text-lg font-semibold text-gray-800 group-hover:text-blue-600">Leave Management</h3>
          <p class="text-gray-500 text-sm mt-1">Leave requests, balances, and approval</p>
        </router-link>

        <router-link to="/hr/payroll" class="bg-white rounded-lg shadow p-6 hover:shadow-md transition-shadow group">
          <h3 class="text-lg font-semibold text-gray-800 group-hover:text-blue-600">Payroll</h3>
          <p class="text-gray-500 text-sm mt-1">Payroll runs, computation, and payslips</p>
        </router-link>

        <router-link to="/hr/salary-components" class="bg-white rounded-lg shadow p-6 hover:shadow-md transition-shadow group">
          <h3 class="text-lg font-semibold text-gray-800 group-hover:text-blue-600">Salary Components</h3>
          <p class="text-gray-500 text-sm mt-1">Configure earnings and deductions</p>
        </router-link>
      </div>

    </div>
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import hrService from '@/services/hr'

const loading = ref(true)
const summary = ref({})

const loadData = async () => {
  loading.value = true
  try {
    const response = await hrService.getEmployeeSummary()
    summary.value = response.data || {}
  } catch (err) {
    console.error('Failed to load HR summary:', err)
  } finally {
    loading.value = false
  }
}

onMounted(loadData)
</script>
