<template>
  <div class="p-6">
    <div class="mb-6">
      <h1 class="text-2xl font-bold text-gray-800">CRM Reports</h1>
      <p class="text-gray-500 mt-1">Customer analytics and insights</p>
    </div>

    <div v-if="loading" class="flex justify-center py-12">
      <div class="animate-spin h-8 w-8 border-4 border-blue-500 rounded-full border-t-transparent"></div>
    </div>

    <div v-else class="space-y-6">
      <!-- Segment Breakdown -->
      <div class="grid grid-cols-1 lg:grid-cols-2 gap-6">
        <div class="bg-white rounded-lg shadow p-6">
          <h2 class="text-lg font-semibold text-gray-800 mb-4">Customer Segments</h2>
          <div v-if="segments.length > 0" class="h-64 flex items-center justify-center">
            <Doughnut :data="segmentChartData" :options="doughnutOptions" />
          </div>
          <p v-else class="text-gray-400 text-center py-8">No data available</p>
        </div>

        <div class="bg-white rounded-lg shadow p-6">
          <h2 class="text-lg font-semibold text-gray-800 mb-4">Customer Acquisition</h2>
          <div v-if="acquisitionData.length > 0" class="h-64">
            <Line :data="acquisitionChartData" :options="lineOptions" />
          </div>
          <p v-else class="text-gray-400 text-center py-8">No data available</p>
        </div>
      </div>

      <!-- Segment Table -->
      <div class="bg-white rounded-lg shadow p-6">
        <h2 class="text-lg font-semibold text-gray-800 mb-4">Segment Breakdown</h2>
        <table class="min-w-full divide-y divide-gray-200">
          <thead class="bg-gray-50">
            <tr>
              <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Segment</th>
              <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Customers</th>
              <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Total Lifetime Value</th>
              <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Avg Lifetime Value</th>
            </tr>
          </thead>
          <tbody class="divide-y divide-gray-200">
            <tr v-for="s in segments" :key="s.segment" class="hover:bg-gray-50">
              <td class="px-6 py-4">
                <span :class="segmentBadge(s.segment)" class="px-2 py-1 text-xs font-medium rounded-full">{{ formatLabel(s.segment) }}</span>
              </td>
              <td class="px-6 py-4 text-sm text-gray-900">{{ s.customer_count }}</td>
              <td class="px-6 py-4 text-sm font-medium text-gray-900">{{ formatCurrency(s.total_lifetime_value) }}</td>
              <td class="px-6 py-4 text-sm text-gray-500">{{ formatCurrency(s.avg_lifetime_value) }}</td>
            </tr>
          </tbody>
        </table>
      </div>

      <!-- Top Customers -->
      <div class="bg-white rounded-lg shadow p-6">
        <h2 class="text-lg font-semibold text-gray-800 mb-4">Top Customers by Lifetime Value</h2>
        <table class="min-w-full divide-y divide-gray-200">
          <thead class="bg-gray-50">
            <tr>
              <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Customer</th>
              <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Segment</th>
              <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Lifetime Value</th>
              <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Orders</th>
              <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Consultations</th>
              <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Last Purchase</th>
            </tr>
          </thead>
          <tbody class="divide-y divide-gray-200">
            <tr v-for="c in topCustomers" :key="c.id" class="hover:bg-gray-50">
              <td class="px-6 py-4">
                <div class="text-sm font-medium text-gray-900">{{ c.first_name }} {{ c.last_name }}</div>
                <div class="text-xs text-gray-500">{{ c.email }}</div>
              </td>
              <td class="px-6 py-4">
                <span :class="segmentBadge(c.segment)" class="px-2 py-1 text-xs font-medium rounded-full">{{ formatLabel(c.segment) }}</span>
              </td>
              <td class="px-6 py-4 text-sm font-bold text-green-600">{{ formatCurrency(c.lifetime_value) }}</td>
              <td class="px-6 py-4 text-sm text-gray-900">{{ c.total_orders }}</td>
              <td class="px-6 py-4 text-sm text-gray-900">{{ c.total_consultations }}</td>
              <td class="px-6 py-4 text-sm text-gray-500">{{ c.last_purchase_at ? formatDate(c.last_purchase_at) : '-' }}</td>
            </tr>
          </tbody>
        </table>
        <p v-if="topCustomers.length === 0" class="text-gray-400 text-center py-4">No customers yet</p>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, computed, onMounted } from 'vue'
import { crmService } from '@/services/crm'
import { Doughnut, Line } from 'vue-chartjs'
import { Chart as ChartJS, ArcElement, Tooltip, Legend, CategoryScale, LinearScale, PointElement, LineElement, Filler } from 'chart.js'

ChartJS.register(ArcElement, Tooltip, Legend, CategoryScale, LinearScale, PointElement, LineElement, Filler)

const loading = ref(true)
const segments = ref([])
const acquisitionData = ref([])
const topCustomers = ref([])

const segmentColors = {
  new: '#3B82F6',
  active: '#10B981',
  regular: '#8B5CF6',
  loyal: '#F59E0B',
  vip: '#EF4444',
  inactive: '#6B7280',
  churned: '#374151',
}

const segmentChartData = computed(() => ({
  labels: segments.value.map(s => formatLabel(s.segment)),
  datasets: [{
    data: segments.value.map(s => s.customer_count),
    backgroundColor: segments.value.map(s => segmentColors[s.segment] || '#6B7280'),
  }],
}))

const acquisitionChartData = computed(() => {
  const months = [...new Set(acquisitionData.value.map(d => d.month))].sort()
  const sources = [...new Set(acquisitionData.value.map(d => d.source))]
  const colors = ['#3B82F6', '#10B981', '#F59E0B', '#EF4444', '#8B5CF6', '#EC4899']

  return {
    labels: months.map(m => {
      const [y, mo] = m.split('-')
      return new Date(y, mo - 1).toLocaleDateString('en-US', { month: 'short', year: '2-digit' })
    }),
    datasets: sources.map((source, i) => ({
      label: formatLabel(source),
      data: months.map(m => {
        const entry = acquisitionData.value.find(d => d.month === m && d.source === source)
        return entry ? entry.count : 0
      }),
      borderColor: colors[i % colors.length],
      backgroundColor: colors[i % colors.length] + '20',
      fill: true,
      tension: 0.3,
    })),
  }
})

const doughnutOptions = { responsive: true, maintainAspectRatio: false, plugins: { legend: { position: 'right' } } }
const lineOptions = { responsive: true, maintainAspectRatio: false, plugins: { legend: { position: 'top' } }, scales: { y: { beginAtZero: true } } }

const loadData = async () => {
  loading.value = true
  try {
    const [segRes, acqRes, topRes] = await Promise.all([
      crmService.getSegmentsReport(),
      crmService.getAcquisitionReport(),
      crmService.getTopCustomers({ limit: 10 }),
    ])
    segments.value = segRes.data || []
    acquisitionData.value = acqRes.data || []
    topCustomers.value = topRes.data || []
  } catch (err) { console.error('Failed to load reports:', err) } finally { loading.value = false }
}

const segmentBadge = (seg) => ({
  new: 'bg-blue-100 text-blue-800',
  active: 'bg-green-100 text-green-800',
  regular: 'bg-purple-100 text-purple-800',
  loyal: 'bg-yellow-100 text-yellow-800',
  vip: 'bg-red-100 text-red-800',
  inactive: 'bg-gray-100 text-gray-800',
  churned: 'bg-gray-200 text-gray-600',
}[seg] || 'bg-gray-100 text-gray-800')

const formatLabel = (val) => val?.replace(/_/g, ' ').replace(/\b\w/g, l => l.toUpperCase()) || '-'
const formatCurrency = (v) => new Intl.NumberFormat('en-PH', { style: 'currency', currency: 'PHP' }).format(parseFloat(v) || 0)
const formatDate = (d) => d ? new Date(d).toLocaleDateString('en-US', { month: 'short', day: 'numeric', year: 'numeric' }) : ''

onMounted(loadData)
</script>
