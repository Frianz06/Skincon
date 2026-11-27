<template>
  <div class="p-6">
    <div class="mb-6">
      <h1 class="text-2xl font-bold text-gray-800">My Payslips</h1>
      <p class="text-gray-500 mt-1">View your payslip history</p>
    </div>

    <!-- Loading -->
    <div v-if="loading" class="flex justify-center py-12">
      <div class="animate-spin h-8 w-8 border-4 border-blue-500 rounded-full border-t-transparent"></div>
    </div>

    <!-- Empty State -->
    <div v-else-if="payslips.length === 0" class="bg-white rounded-lg shadow p-12 text-center">
      <svg class="mx-auto h-12 w-12 text-gray-400" fill="none" viewBox="0 0 24 24" stroke="currentColor"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z" /></svg>
      <h3 class="mt-2 text-sm font-medium text-gray-900">No payslips yet</h3>
      <p class="mt-1 text-sm text-gray-500">Your payslips will appear here once payroll is processed.</p>
    </div>

    <!-- Payslips List -->
    <div v-else class="space-y-4">
      <div v-for="ps in payslips" :key="ps.id" class="bg-white rounded-lg shadow overflow-hidden">
        <div class="p-6 cursor-pointer" @click="togglePayslip(ps.id)">
          <div class="flex justify-between items-center">
            <div>
              <h3 class="text-lg font-medium text-gray-800">{{ ps.payslip_number }}</h3>
              <p class="text-sm text-gray-500">Pay Date: {{ formatDate(ps.payroll_item?.payroll_run?.pay_date) }}</p>
            </div>
            <div class="text-right">
              <p class="text-xl font-bold text-blue-600">{{ formatCurrency(ps.payroll_item?.net_pay) }}</p>
              <div class="flex items-center space-x-2 mt-1">
                <span v-if="ps.is_viewed" class="text-xs text-gray-400">Viewed</span>
                <span v-if="ps.is_sent" class="text-xs bg-green-100 text-green-600 px-2 py-0.5 rounded-full">Sent</span>
              </div>
            </div>
          </div>
        </div>

        <!-- Expanded Detail -->
        <div v-if="expandedId === ps.id" class="border-t bg-gray-50 p-6">
          <div class="grid grid-cols-2 md:grid-cols-4 gap-4 mb-4">
            <div>
              <label class="text-xs text-gray-500 uppercase">Basic Salary</label>
              <p class="text-sm font-medium">{{ formatCurrency(ps.payroll_item?.basic_salary) }}</p>
            </div>
            <div>
              <label class="text-xs text-gray-500 uppercase">Gross Pay</label>
              <p class="text-sm font-medium text-green-600">{{ formatCurrency(ps.payroll_item?.gross_pay) }}</p>
            </div>
            <div>
              <label class="text-xs text-gray-500 uppercase">Total Deductions</label>
              <p class="text-sm font-medium text-red-600">{{ formatCurrency(ps.payroll_item?.total_deductions) }}</p>
            </div>
            <div>
              <label class="text-xs text-gray-500 uppercase">Net Pay</label>
              <p class="text-sm font-bold text-blue-600">{{ formatCurrency(ps.payroll_item?.net_pay) }}</p>
            </div>
          </div>

          <!-- Earnings Breakdown -->
          <div v-if="ps.payroll_item?.earnings_breakdown" class="mb-4">
            <h4 class="text-sm font-medium text-gray-700 mb-2">Earnings</h4>
            <div class="space-y-1">
              <div v-for="(amount, label) in parseBreakdown(ps.payroll_item.earnings_breakdown)" :key="label" class="flex justify-between text-sm">
                <span class="text-gray-600">{{ label }}</span>
                <span class="text-green-600">{{ formatCurrency(amount) }}</span>
              </div>
            </div>
          </div>

          <!-- Deductions Breakdown -->
          <div v-if="ps.payroll_item?.deductions_breakdown">
            <h4 class="text-sm font-medium text-gray-700 mb-2">Deductions</h4>
            <div class="space-y-1">
              <div v-for="(amount, label) in parseBreakdown(ps.payroll_item.deductions_breakdown)" :key="label" class="flex justify-between text-sm">
                <span class="text-gray-600">{{ label }}</span>
                <span class="text-red-600">-{{ formatCurrency(amount) }}</span>
              </div>
            </div>
          </div>
        </div>
      </div>

      <!-- Pagination -->
      <div v-if="meta.last_page > 1" class="flex justify-center space-x-2 mt-6">
        <button @click="changePage(meta.current_page - 1)" :disabled="meta.current_page <= 1" class="px-3 py-1 border rounded text-sm disabled:opacity-50 hover:bg-gray-50">Previous</button>
        <span class="px-3 py-1 text-sm text-gray-500">Page {{ meta.current_page }} of {{ meta.last_page }}</span>
        <button @click="changePage(meta.current_page + 1)" :disabled="meta.current_page >= meta.last_page" class="px-3 py-1 border rounded text-sm disabled:opacity-50 hover:bg-gray-50">Next</button>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import hrService from '@/services/hr'
import { formatDate } from '@/utils/formatters'

const loading = ref(true)
const payslips = ref([])
const meta = ref({})
const expandedId = ref(null)
const page = ref(1)

const loadData = async () => {
  loading.value = true
  try {
    const response = await hrService.getMyPayslips({ page: page.value, per_page: 10 })
    payslips.value = response.data || []
    meta.value = response.meta || {}
  } catch (err) {
    console.error('Failed to load payslips:', err)
  } finally {
    loading.value = false
  }
}

const changePage = (p) => { page.value = p; loadData() }

const togglePayslip = (id) => {
  expandedId.value = expandedId.value === id ? null : id
}

const parseBreakdown = (breakdown) => {
  let data = breakdown
  if (typeof data === 'string') {
    try { data = JSON.parse(data) } catch { return {} }
  }
  if (!data) return {}
  // Convert array of {code, name, amount} to {name: amount} object
  if (Array.isArray(data)) {
    const result = {}
    data.forEach(item => { result[item.name || item.code] = item.amount })
    return result
  }
  return data
}

const formatCurrency = (amount) => amount ? `₱${Number(amount).toLocaleString('en-PH', { minimumFractionDigits: 2 })}` : '₱0.00'

onMounted(loadData)
</script>
