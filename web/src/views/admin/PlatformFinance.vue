<template>
  <div>
    <!-- Header -->
    <div class="flex flex-col sm:flex-row sm:items-center sm:justify-between mb-6">
      <div>
        <h1 class="text-2xl font-bold text-gray-900">Platform Finance</h1>
        <p class="mt-1 text-sm text-gray-500">Commission revenue, trends, and settlement</p>
      </div>
      <button @click="fetchData" class="mt-4 sm:mt-0 p-2 text-gray-600 hover:text-gray-900 hover:bg-gray-100 rounded-lg transition-colors" title="Refresh">
        <svg class="h-5 w-5" :class="{ 'animate-spin': loading }" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 4v5h.582m15.356 2A8.001 8.001 0 004.582 9m0 0H9m11 11v-5h-.581m0 0a8.003 8.003 0 01-15.357-2m15.357 2H15" />
        </svg>
      </button>
    </div>

    <!-- Loading -->
    <div v-if="loading" class="flex items-center justify-center py-12">
      <div class="animate-spin h-8 w-8 border-4 border-blue-500 rounded-full border-t-transparent"></div>
    </div>

    <template v-else>
      <!-- Stats Cards -->
      <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-4 mb-6">
        <div class="bg-white border border-gray-200 rounded-xl shadow-sm p-5">
          <p class="text-sm font-medium text-gray-500">Total Gross</p>
          <p class="text-2xl font-bold text-gray-900 mt-1">{{ formatCurrency(dashboard.total_gross) }}</p>
        </div>
        <div class="bg-white border border-gray-200 rounded-xl shadow-sm p-5">
          <p class="text-sm font-medium text-gray-500">Total Commissions</p>
          <p class="text-2xl font-bold text-green-600 mt-1">{{ formatCurrency(dashboard.total_commissions) }}</p>
        </div>
        <div class="bg-white border border-gray-200 rounded-xl shadow-sm p-5">
          <p class="text-sm font-medium text-gray-500">Pending Settlement</p>
          <p class="text-2xl font-bold text-amber-600 mt-1">{{ formatCurrency(dashboard.pending_commissions) }}</p>
        </div>
        <div class="bg-white border border-gray-200 rounded-xl shadow-sm p-5">
          <p class="text-sm font-medium text-gray-500">Active Subscriptions</p>
          <p class="text-2xl font-bold text-blue-600 mt-1">{{ dashboard.active_subscriptions }}</p>
          <p class="text-xs text-gray-500 mt-1">{{ formatCurrency(dashboard.subscription_revenue) }} revenue</p>
        </div>
      </div>

      <!-- Revenue by Source -->
      <div class="grid grid-cols-1 lg:grid-cols-2 gap-6 mb-6">
        <div class="bg-white border border-gray-200 rounded-xl shadow-sm p-6">
          <h3 class="text-lg font-semibold text-gray-900 mb-4">Commission by Source</h3>
          <div v-if="dashboard.by_source?.length" class="space-y-3">
            <div v-for="source in dashboard.by_source" :key="source.source_type" class="flex items-center justify-between p-3 bg-gray-50 rounded-lg">
              <div>
                <p class="text-sm font-medium text-gray-900 capitalize">{{ source.source_type }}s</p>
                <p class="text-xs text-gray-500">{{ source.count }} transactions</p>
              </div>
              <p class="text-sm font-bold text-green-600">{{ formatCurrency(source.total) }}</p>
            </div>
          </div>
          <p v-else class="text-sm text-gray-500 text-center py-4">No commission data yet</p>
        </div>

        <div class="bg-white border border-gray-200 rounded-xl shadow-sm p-6">
          <h3 class="text-lg font-semibold text-gray-900 mb-4">Monthly Trend</h3>
          <div v-if="dashboard.monthly_trend?.length" class="space-y-3">
            <div v-for="month in dashboard.monthly_trend" :key="month.month" class="flex items-center justify-between p-3 bg-gray-50 rounded-lg">
              <div>
                <p class="text-sm font-medium text-gray-900">{{ month.month }}</p>
                <p class="text-xs text-gray-500">{{ month.count }} transactions</p>
              </div>
              <div class="text-right">
                <p class="text-sm font-bold text-gray-900">{{ formatCurrency(month.gross) }}</p>
                <p class="text-xs text-green-600">{{ formatCurrency(month.commission) }} commission</p>
              </div>
            </div>
          </div>
          <p v-else class="text-sm text-gray-500 text-center py-4">No data for recent months</p>
        </div>
      </div>

      <!-- Commissions Table -->
      <div class="bg-white border border-gray-200 rounded-xl shadow-sm">
        <div class="px-6 py-4 border-b border-gray-200 flex items-center justify-between">
          <h3 class="text-lg font-semibold text-gray-900">Commissions</h3>
          <div class="flex items-center gap-2">
            <select v-model="filters.status" @change="fetchCommissions" class="px-3 py-1.5 border border-gray-300 rounded-lg text-sm">
              <option value="">All Status</option>
              <option value="pending">Pending</option>
              <option value="collected">Collected</option>
              <option value="settled">Settled</option>
              <option value="refunded">Refunded</option>
            </select>
            <select v-model="filters.source_type" @change="fetchCommissions" class="px-3 py-1.5 border border-gray-300 rounded-lg text-sm">
              <option value="">All Types</option>
              <option value="order">Orders</option>
              <option value="consultation">Consultations</option>
              <option value="appointment">Appointments</option>
            </select>
          </div>
        </div>
        <div class="overflow-x-auto">
          <table class="w-full">
            <thead class="bg-gray-50">
              <tr>
                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">ID</th>
                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Tenant</th>
                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Source</th>
                <th class="px-6 py-3 text-right text-xs font-medium text-gray-500 uppercase">Gross</th>
                <th class="px-6 py-3 text-right text-xs font-medium text-gray-500 uppercase">Rate</th>
                <th class="px-6 py-3 text-right text-xs font-medium text-gray-500 uppercase">Commission</th>
                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Status</th>
                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Date</th>
                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Actions</th>
              </tr>
            </thead>
            <tbody class="divide-y divide-gray-200">
              <tr v-for="commission in commissions" :key="commission.id" class="hover:bg-gray-50">
                <td class="px-6 py-4 text-sm text-gray-900">#{{ commission.id }}</td>
                <td class="px-6 py-4 text-sm text-gray-900">{{ commission.tenant?.name || 'N/A' }}</td>
                <td class="px-6 py-4 text-sm text-gray-700 capitalize">{{ commission.source_type }} #{{ commission.source_id }}</td>
                <td class="px-6 py-4 text-sm text-gray-900 text-right">{{ formatCurrency(commission.gross_amount) }}</td>
                <td class="px-6 py-4 text-sm text-gray-700 text-right">{{ commission.commission_rate }}%</td>
                <td class="px-6 py-4 text-sm font-medium text-green-600 text-right">{{ formatCurrency(commission.commission_amount) }}</td>
                <td class="px-6 py-4">
                  <span :class="statusClass(commission.status)" class="inline-flex px-2 py-1 text-xs font-medium rounded-full">{{ commission.status }}</span>
                </td>
                <td class="px-6 py-4 text-sm text-gray-500">{{ formatDate(commission.created_at) }}</td>
                <td class="px-6 py-4">
                  <button
                    v-if="commission.status === 'pending'"
                    @click="settleCommission(commission.id)"
                    class="text-sm text-blue-600 hover:text-blue-800 font-medium"
                  >
                    Settle
                  </button>
                </td>
              </tr>
              <tr v-if="!commissions.length">
                <td colspan="9" class="px-6 py-8 text-center text-sm text-gray-500">No commissions found</td>
              </tr>
            </tbody>
          </table>
        </div>
        <!-- Pagination -->
        <div v-if="meta.last_page > 1" class="px-6 py-3 border-t border-gray-200 flex items-center justify-between">
          <p class="text-sm text-gray-500">Page {{ meta.current_page }} of {{ meta.last_page }} ({{ meta.total }} total)</p>
          <div class="flex gap-2">
            <button @click="changePage(meta.current_page - 1)" :disabled="meta.current_page === 1" class="px-3 py-1.5 text-sm border border-gray-300 rounded-lg disabled:opacity-50">Previous</button>
            <button @click="changePage(meta.current_page + 1)" :disabled="meta.current_page === meta.last_page" class="px-3 py-1.5 text-sm border border-gray-300 rounded-lg disabled:opacity-50">Next</button>
          </div>
        </div>
      </div>
    </template>
  </div>
</template>

<script setup>
import { ref, reactive, onMounted } from 'vue'
import { platformFinanceService } from '@/services/platformFinance'

const loading = ref(true)
const dashboard = ref({})
const commissions = ref([])
const meta = ref({})
const filters = reactive({ status: '', source_type: '', page: 1 })

const fetchData = async () => {
  loading.value = true
  try {
    const res = await platformFinanceService.getDashboard()
    if (res.success) dashboard.value = res.data
    await fetchCommissions()
  } catch (e) {
    console.error(e)
  } finally {
    loading.value = false
  }
}

const fetchCommissions = async () => {
  try {
    const params = { ...filters, per_page: 15 }
    Object.keys(params).forEach(k => { if (!params[k]) delete params[k] })
    const res = await platformFinanceService.getCommissions(params)
    if (res.success) {
      commissions.value = res.data
      meta.value = res.meta || {}
    }
  } catch (e) {
    console.error(e)
  }
}

const settleCommission = async (id) => {
  try {
    await platformFinanceService.settleCommission(id)
    await fetchCommissions()
    await fetchData()
  } catch (e) {
    console.error(e)
  }
}

const changePage = (page) => {
  filters.page = page
  fetchCommissions()
}

const formatCurrency = (val) => {
  const num = parseFloat(val) || 0
  return new Intl.NumberFormat('en-PH', { style: 'currency', currency: 'PHP' }).format(num)
}

const formatDate = (d) => d ? new Date(d).toLocaleDateString('en-PH', { month: 'short', day: 'numeric', year: 'numeric' }) : ''

const statusClass = (status) => ({
  'bg-yellow-100 text-yellow-800': status === 'pending',
  'bg-blue-100 text-blue-800': status === 'collected',
  'bg-green-100 text-green-800': status === 'settled',
  'bg-red-100 text-red-800': status === 'refunded',
})

onMounted(fetchData)
</script>
