<template>
  <div>
    <!-- Header -->
    <div class="flex flex-col sm:flex-row sm:items-center sm:justify-between mb-6">
      <div>
        <h1 class="text-2xl font-bold text-gray-900">Finance Dashboard</h1>
        <p class="mt-1 text-sm text-gray-500">Your revenue, commissions, and net earnings</p>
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
      <div class="grid grid-cols-1 md:grid-cols-3 gap-4 mb-6">
        <div class="bg-white border border-gray-200 rounded-xl shadow-sm p-5">
          <p class="text-sm font-medium text-gray-500">Gross Revenue</p>
          <p class="text-2xl font-bold text-gray-900 mt-1">{{ formatCurrency(dashboard.total_gross) }}</p>
        </div>
        <div class="bg-white border border-gray-200 rounded-xl shadow-sm p-5">
          <p class="text-sm font-medium text-gray-500">Platform Commission</p>
          <p class="text-2xl font-bold text-red-500 mt-1">-{{ formatCurrency(dashboard.total_commission) }}</p>
        </div>
        <div class="bg-white border border-gray-200 rounded-xl shadow-sm p-5">
          <p class="text-sm font-medium text-gray-500">Net Earnings</p>
          <p class="text-2xl font-bold text-green-600 mt-1">{{ formatCurrency(dashboard.total_net) }}</p>
        </div>
      </div>

      <!-- Current Plan Banner -->
      <div v-if="dashboard.current_plan" class="bg-white border border-gray-200 rounded-xl shadow-sm p-5 mb-6 flex items-center justify-between">
        <div class="flex items-center gap-3">
          <div :class="planBadgeClass" class="px-3 py-1 text-sm font-bold rounded-full capitalize">{{ dashboard.current_plan }}</div>
          <div>
            <p class="text-sm font-medium text-gray-900">Current Subscription Plan</p>
            <p v-if="dashboard.subscription" class="text-xs text-gray-500">{{ dashboard.subscription.days_remaining }} days remaining</p>
            <p v-else class="text-xs text-gray-500">Free plan - no expiry</p>
          </div>
        </div>
        <router-link to="/finance/subscription" class="text-sm font-medium text-blue-600 hover:text-blue-800">Manage Plan</router-link>
      </div>

      <!-- Revenue by Source + Monthly Trend -->
      <div class="grid grid-cols-1 lg:grid-cols-2 gap-6 mb-6">
        <div class="bg-white border border-gray-200 rounded-xl shadow-sm p-6">
          <h3 class="text-lg font-semibold text-gray-900 mb-4">Revenue Breakdown</h3>
          <div v-if="dashboard.by_source?.length" class="space-y-3">
            <div v-for="source in dashboard.by_source" :key="source.source_type" class="flex items-center justify-between p-3 bg-gray-50 rounded-lg">
              <div>
                <p class="text-sm font-medium text-gray-900 capitalize">{{ source.source_type }}s</p>
                <p class="text-xs text-gray-500">{{ source.count }} payments</p>
              </div>
              <div class="text-right">
                <p class="text-sm font-bold text-gray-900">{{ formatCurrency(source.gross) }}</p>
                <p class="text-xs text-red-500">-{{ formatCurrency(source.commission) }} fee</p>
                <p class="text-xs text-green-600 font-medium">{{ formatCurrency(source.net) }} net</p>
              </div>
            </div>
          </div>
          <p v-else class="text-sm text-gray-500 text-center py-4">No revenue data yet</p>
        </div>

        <div class="bg-white border border-gray-200 rounded-xl shadow-sm p-6">
          <h3 class="text-lg font-semibold text-gray-900 mb-4">Monthly Trend</h3>
          <div v-if="dashboard.monthly_trend?.length" class="space-y-3">
            <div v-for="month in dashboard.monthly_trend" :key="month.month" class="flex items-center justify-between p-3 bg-gray-50 rounded-lg">
              <p class="text-sm font-medium text-gray-900">{{ month.month }}</p>
              <div class="text-right">
                <p class="text-sm font-bold text-gray-900">{{ formatCurrency(month.gross) }}</p>
                <p class="text-xs text-green-600">{{ formatCurrency(month.net) }} net</p>
              </div>
            </div>
          </div>
          <p v-else class="text-sm text-gray-500 text-center py-4">No data for recent months</p>
        </div>
      </div>

      <!-- Commission Records -->
      <div class="bg-white border border-gray-200 rounded-xl shadow-sm">
        <div class="px-6 py-4 border-b border-gray-200 flex items-center justify-between">
          <h3 class="text-lg font-semibold text-gray-900">Commission Records</h3>
          <select v-model="commissionFilter" @change="fetchCommissions" class="px-3 py-1.5 border border-gray-300 rounded-lg text-sm">
            <option value="">All Types</option>
            <option value="order">Orders</option>
            <option value="consultation">Consultations</option>
            <option value="appointment">Appointments</option>
          </select>
        </div>
        <div class="overflow-x-auto">
          <table class="w-full">
            <thead class="bg-gray-50">
              <tr>
                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Source</th>
                <th class="px-6 py-3 text-right text-xs font-medium text-gray-500 uppercase">Gross</th>
                <th class="px-6 py-3 text-right text-xs font-medium text-gray-500 uppercase">Rate</th>
                <th class="px-6 py-3 text-right text-xs font-medium text-gray-500 uppercase">Commission</th>
                <th class="px-6 py-3 text-right text-xs font-medium text-gray-500 uppercase">Net</th>
                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Status</th>
                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Date</th>
              </tr>
            </thead>
            <tbody class="divide-y divide-gray-200">
              <tr v-for="c in commissions" :key="c.id" class="hover:bg-gray-50">
                <td class="px-6 py-4 text-sm text-gray-700 capitalize">{{ c.source_type }} #{{ c.source_id }}</td>
                <td class="px-6 py-4 text-sm text-gray-900 text-right">{{ formatCurrency(c.gross_amount) }}</td>
                <td class="px-6 py-4 text-sm text-gray-700 text-right">{{ c.commission_rate }}%</td>
                <td class="px-6 py-4 text-sm text-red-500 text-right">-{{ formatCurrency(c.commission_amount) }}</td>
                <td class="px-6 py-4 text-sm font-medium text-green-600 text-right">{{ formatCurrency(c.net_amount) }}</td>
                <td class="px-6 py-4">
                  <span :class="statusClass(c.status)" class="inline-flex px-2 py-1 text-xs font-medium rounded-full">{{ c.status }}</span>
                </td>
                <td class="px-6 py-4 text-sm text-gray-500">{{ formatDate(c.created_at) }}</td>
              </tr>
              <tr v-if="!commissions.length">
                <td colspan="7" class="px-6 py-8 text-center text-sm text-gray-500">No commission records yet</td>
              </tr>
            </tbody>
          </table>
        </div>
      </div>
    </template>
  </div>
</template>

<script setup>
import { ref, computed, onMounted } from 'vue'
import { tenantFinanceService } from '@/services/tenantFinance'

const loading = ref(true)
const dashboard = ref({})
const commissions = ref([])
const commissionFilter = ref('')

const planBadgeClass = computed(() => {
  const plan = dashboard.value.current_plan
  return {
    'bg-gray-100 text-gray-800': plan === 'free' || plan === 'basic',
    'bg-purple-100 text-purple-800': plan === 'premium',
    'bg-indigo-100 text-indigo-800': plan === 'enterprise',
  }
})

const fetchData = async () => {
  loading.value = true
  try {
    const res = await tenantFinanceService.getDashboard()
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
    const params = commissionFilter.value ? { source_type: commissionFilter.value } : {}
    const res = await tenantFinanceService.getCommissions(params)
    if (res.success) commissions.value = res.data
  } catch (e) {
    console.error(e)
  }
}

const formatCurrency = (val) => new Intl.NumberFormat('en-PH', { style: 'currency', currency: 'PHP' }).format(parseFloat(val) || 0)
const formatDate = (d) => d ? new Date(d).toLocaleDateString('en-PH', { month: 'short', day: 'numeric', year: 'numeric' }) : ''

const statusClass = (status) => ({
  'bg-yellow-100 text-yellow-800': status === 'pending',
  'bg-blue-100 text-blue-800': status === 'collected',
  'bg-green-100 text-green-800': status === 'settled',
  'bg-red-100 text-red-800': status === 'refunded',
})

onMounted(fetchData)
</script>
