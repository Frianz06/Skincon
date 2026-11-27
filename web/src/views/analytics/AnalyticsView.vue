<template>
  <div class="p-6">
    <!-- Header -->
    <div class="flex flex-col sm:flex-row sm:items-center sm:justify-between mb-6">
      <div>
        <h1 class="text-2xl font-bold text-gray-900">Analytics</h1>
        <p class="mt-1 text-sm text-gray-500">View trends and insights for your clinic</p>
      </div>

      <!-- Date Range Picker -->
      <div class="mt-4 sm:mt-0 flex items-center gap-3">
        <select
          v-model="selectedDays"
          @change="fetchAllData"
          class="px-3 py-2 border border-gray-300 rounded-lg text-sm focus:ring-2 focus:ring-blue-500 focus:border-transparent"
        >
          <option :value="7">Last 7 days</option>
          <option :value="14">Last 14 days</option>
          <option :value="30">Last 30 days</option>
          <option :value="60">Last 60 days</option>
          <option :value="90">Last 90 days</option>
        </select>
        <button
          @click="fetchAllData"
          class="p-2 text-gray-600 hover:text-gray-900 hover:bg-gray-100 rounded-lg transition-colors"
          title="Refresh data"
        >
          <svg class="h-5 w-5" :class="{ 'animate-spin': loading }" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 4v5h.582m15.356 2A8.001 8.001 0 004.582 9m0 0H9m11 11v-5h-.581m0 0a8.003 8.003 0 01-15.357-2m15.357 2H15" />
          </svg>
        </button>
      </div>
    </div>

    <!-- Summary Cards -->
    <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-4 mb-8">
      <SummaryCard
        v-for="(stat, key) in summaryStats"
        :key="key"
        :title="formatStatTitle(key)"
        :value="stat.current"
        :change="stat.change"
        :icon="getStatIcon(key)"
        :color="getStatColor(key)"
        :format="key === 'revenue' ? 'currency' : 'number'"
        :loading="summaryLoading"
      />
    </div>

    <!-- Charts Grid -->
    <div class="grid grid-cols-1 lg:grid-cols-2 gap-6 mb-8">
      <!-- Consultation Trends -->
      <div class="bg-white border border-gray-200 rounded-xl shadow-sm p-6">
        <h3 class="text-lg font-semibold text-gray-900 mb-4">Consultation Trends</h3>
        <div v-if="consultationTrendsLoading" class="h-[300px] flex items-center justify-center">
          <div class="animate-spin h-8 w-8 border-4 border-blue-500 rounded-full border-t-transparent"></div>
        </div>
        <LineChart
          v-else-if="consultationTrends.labels?.length"
          :data="consultationTrends"
          height="300px"
        />
        <div v-else class="h-[300px] flex items-center justify-center text-gray-500">
          No consultation data available
        </div>
      </div>

      <!-- Revenue Trends -->
      <div v-if="showRevenue" class="bg-white border border-gray-200 rounded-xl shadow-sm p-6">
        <h3 class="text-lg font-semibold text-gray-900 mb-4">Revenue Trends</h3>
        <div v-if="revenueTrendsLoading" class="h-[300px] flex items-center justify-center">
          <div class="animate-spin h-8 w-8 border-4 border-blue-500 rounded-full border-t-transparent"></div>
        </div>
        <LineChart
          v-else-if="revenueTrends.labels?.length"
          :data="revenueTrends"
          height="300px"
        />
        <div v-else class="h-[300px] flex items-center justify-center text-gray-500">
          No revenue data available
        </div>
      </div>

      <!-- User Growth (Super Admin only) -->
      <div v-if="showUserGrowth" class="bg-white border border-gray-200 rounded-xl shadow-sm p-6">
        <h3 class="text-lg font-semibold text-gray-900 mb-4">User Growth</h3>
        <div v-if="userGrowthLoading" class="h-[300px] flex items-center justify-center">
          <div class="animate-spin h-8 w-8 border-4 border-blue-500 rounded-full border-t-transparent"></div>
        </div>
        <LineChart
          v-else-if="userGrowth.labels?.length"
          :data="userGrowth"
          height="300px"
        />
        <div v-else class="h-[300px] flex items-center justify-center text-gray-500">
          No user growth data available
        </div>
      </div>
    </div>

    <!-- Distribution Charts -->
    <div class="grid grid-cols-1 lg:grid-cols-2 gap-6">
      <!-- Consultation Status Distribution -->
      <div class="bg-white border border-gray-200 rounded-xl shadow-sm p-6">
        <h3 class="text-lg font-semibold text-gray-900 mb-4">Consultation Status</h3>
        <div v-if="consultationDistLoading" class="h-[300px] flex items-center justify-center">
          <div class="animate-spin h-8 w-8 border-4 border-blue-500 rounded-full border-t-transparent"></div>
        </div>
        <DoughnutChart
          v-else-if="consultationDistribution.labels?.length"
          :data="consultationDistribution"
          height="300px"
        />
        <div v-else class="h-[300px] flex items-center justify-center text-gray-500">
          No consultation data available
        </div>
      </div>

      <!-- Order Status Distribution -->
      <div v-if="showOrders" class="bg-white border border-gray-200 rounded-xl shadow-sm p-6">
        <h3 class="text-lg font-semibold text-gray-900 mb-4">Order Status</h3>
        <div v-if="orderDistLoading" class="h-[300px] flex items-center justify-center">
          <div class="animate-spin h-8 w-8 border-4 border-blue-500 rounded-full border-t-transparent"></div>
        </div>
        <DoughnutChart
          v-else-if="orderDistribution.labels?.length"
          :data="orderDistribution"
          height="300px"
        />
        <div v-else class="h-[300px] flex items-center justify-center text-gray-500">
          No order data available
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, computed, onMounted } from 'vue'
import { useAuthStore } from '@/stores/auth'
import { analyticsService } from '@/services'
import LineChart from '@/components/charts/LineChart.vue'
import DoughnutChart from '@/components/charts/DoughnutChart.vue'
import SummaryCard from '@/components/analytics/SummaryCard.vue'

const auth = useAuthStore()

// State
const selectedDays = ref(30)
const loading = ref(false)

// Summary
const summaryStats = ref({})
const summaryLoading = ref(true)

// Charts data
const consultationTrends = ref({ labels: [], datasets: [] })
const consultationTrendsLoading = ref(true)

const revenueTrends = ref({ labels: [], datasets: [] })
const revenueTrendsLoading = ref(true)

const userGrowth = ref({ labels: [], datasets: [] })
const userGrowthLoading = ref(true)

const consultationDistribution = ref({ labels: [], datasets: [] })
const consultationDistLoading = ref(true)

const orderDistribution = ref({ labels: [], datasets: [] })
const orderDistLoading = ref(true)

// Computed visibility based on permissions
const showRevenue = computed(() => {
  return auth.bypassesRbac || auth.hasPermission('revenue.view.tenant') || auth.hasRole(['owner', 'branch_manager'])
})

const showUserGrowth = computed(() => {
  return auth.bypassesRbac || auth.hasRole('platform_admin')
})

const showOrders = computed(() => {
  return auth.bypassesRbac || auth.hasPermission('order.view.tenant') || auth.hasRole(['owner', 'branch_manager'])
})

// Methods
const fetchAllData = async () => {
  loading.value = true
  await Promise.all([
    fetchSummary(),
    fetchConsultationTrends(),
    fetchConsultationDistribution(),
    showRevenue.value && fetchRevenueTrends(),
    showUserGrowth.value && fetchUserGrowth(),
    showOrders.value && fetchOrderDistribution(),
  ])
  loading.value = false
}

const fetchSummary = async () => {
  summaryLoading.value = true
  try {
    const response = await analyticsService.getSummary(selectedDays.value)
    summaryStats.value = response.data?.summary || {}
  } catch (err) {
    console.error('Failed to fetch summary:', err)
  } finally {
    summaryLoading.value = false
  }
}

const fetchConsultationTrends = async () => {
  consultationTrendsLoading.value = true
  try {
    const response = await analyticsService.getConsultationTrends(selectedDays.value)
    consultationTrends.value = response.data || { labels: [], datasets: [] }
  } catch (err) {
    console.error('Failed to fetch consultation trends:', err)
  } finally {
    consultationTrendsLoading.value = false
  }
}

const fetchRevenueTrends = async () => {
  revenueTrendsLoading.value = true
  try {
    const response = await analyticsService.getRevenueTrends(selectedDays.value)
    revenueTrends.value = response.data || { labels: [], datasets: [] }
  } catch (err) {
    console.error('Failed to fetch revenue trends:', err)
  } finally {
    revenueTrendsLoading.value = false
  }
}

const fetchUserGrowth = async () => {
  userGrowthLoading.value = true
  try {
    const response = await analyticsService.getUserGrowth(selectedDays.value)
    userGrowth.value = response.data || { labels: [], datasets: [] }
  } catch (err) {
    console.error('Failed to fetch user growth:', err)
  } finally {
    userGrowthLoading.value = false
  }
}

const fetchConsultationDistribution = async () => {
  consultationDistLoading.value = true
  try {
    const response = await analyticsService.getConsultationDistribution()
    consultationDistribution.value = response.data || { labels: [], datasets: [] }
  } catch (err) {
    console.error('Failed to fetch consultation distribution:', err)
  } finally {
    consultationDistLoading.value = false
  }
}

const fetchOrderDistribution = async () => {
  orderDistLoading.value = true
  try {
    const response = await analyticsService.getOrderDistribution()
    orderDistribution.value = response.data || { labels: [], datasets: [] }
  } catch (err) {
    console.error('Failed to fetch order distribution:', err)
  } finally {
    orderDistLoading.value = false
  }
}

const formatStatTitle = (key) => {
  const titles = {
    consultations: 'Consultations',
    revenue: 'Revenue',
    orders: 'Orders',
    users: 'New Users',
  }
  return titles[key] || key
}

const getStatIcon = (key) => {
  const icons = {
    consultations: 'M9 5H7a2 2 0 00-2 2v12a2 2 0 002 2h10a2 2 0 002-2V7a2 2 0 00-2-2h-2M9 5a2 2 0 002 2h2a2 2 0 002-2M9 5a2 2 0 012-2h2a2 2 0 012 2',
    revenue: 'M12 8c-1.657 0-3 .895-3 2s1.343 2 3 2 3 .895 3 2-1.343 2-3 2m0-8c1.11 0 2.08.402 2.599 1M12 8V7m0 1v8m0 0v1m0-1c-1.11 0-2.08-.402-2.599-1M21 12a9 9 0 11-18 0 9 9 0 0118 0z',
    orders: 'M16 11V7a4 4 0 00-8 0v4M5 9h14l1 12H4L5 9z',
    users: 'M12 4.354a4 4 0 110 5.292M15 21H3v-1a6 6 0 0112 0v1zm0 0h6v-1a6 6 0 00-9-5.197M13 7a4 4 0 11-8 0 4 4 0 018 0z',
  }
  return icons[key] || 'M13 16h-1v-4h-1m1-4h.01M21 12a9 9 0 11-18 0 9 9 0 0118 0z'
}

const getStatColor = (key) => {
  const colors = {
    consultations: 'blue',
    revenue: 'green',
    orders: 'purple',
    users: 'orange',
  }
  return colors[key] || 'gray'
}

// Lifecycle
onMounted(() => {
  fetchAllData()
})
</script>
