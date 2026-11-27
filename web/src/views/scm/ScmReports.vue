<template>
  <div class="p-6">
    <div class="mb-6">
      <h1 class="text-2xl font-bold text-gray-800">SCM Reports</h1>
      <p class="text-gray-500 mt-1">Stock valuation, supplier performance, and movement trends</p>
    </div>

    <div v-if="loading" class="flex justify-center py-12">
      <div class="animate-spin h-8 w-8 border-4 border-blue-500 rounded-full border-t-transparent"></div>
    </div>

    <div v-else class="space-y-6">
      <!-- Summary Cards -->
      <div class="grid grid-cols-1 md:grid-cols-3 gap-4">
        <div class="bg-white rounded-lg shadow p-6">
          <p class="text-sm font-medium text-gray-500">Total Stock Value</p>
          <p class="text-2xl font-bold text-blue-600 mt-1">{{ formatCurrency(stockData.total_value) }}</p>
        </div>
        <div class="bg-white rounded-lg shadow p-6">
          <p class="text-sm font-medium text-gray-500">Total Products</p>
          <p class="text-2xl font-bold text-gray-800 mt-1">{{ stockData.total_products }}</p>
        </div>
        <div class="bg-white rounded-lg shadow p-6">
          <p class="text-sm font-medium text-gray-500">Low Stock Items</p>
          <p class="text-2xl font-bold mt-1" :class="stockData.low_stock_count > 0 ? 'text-red-600' : 'text-green-600'">{{ stockData.low_stock_count }}</p>
        </div>
      </div>

      <!-- Charts Row -->
      <div class="grid grid-cols-1 lg:grid-cols-2 gap-6">
        <div class="bg-white rounded-lg shadow p-6">
          <h2 class="text-lg font-semibold text-gray-800 mb-4">Movement Trends (Last 6 Months)</h2>
          <div v-if="movementData.length > 0" class="h-64">
            <Bar :data="movementChartData" :options="barOptions" />
          </div>
          <p v-else class="text-gray-400 text-center py-8">No movement data</p>
        </div>

        <div class="bg-white rounded-lg shadow p-6">
          <h2 class="text-lg font-semibold text-gray-800 mb-4">Top 10 Products by Stock Value</h2>
          <div v-if="topProducts.length > 0" class="h-64">
            <Bar :data="stockValueChartData" :options="horizontalBarOptions" />
          </div>
          <p v-else class="text-gray-400 text-center py-8">No products</p>
        </div>
      </div>

      <!-- Stock Valuation Table -->
      <div class="bg-white rounded-lg shadow p-6">
        <h2 class="text-lg font-semibold text-gray-800 mb-4">Stock Valuation</h2>
        <div class="overflow-x-auto">
          <table class="min-w-full divide-y divide-gray-200">
            <thead class="bg-gray-50">
              <tr>
                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Product</th>
                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">SKU</th>
                <th class="px-6 py-3 text-right text-xs font-medium text-gray-500 uppercase">Stock</th>
                <th class="px-6 py-3 text-right text-xs font-medium text-gray-500 uppercase">Unit Price</th>
                <th class="px-6 py-3 text-right text-xs font-medium text-gray-500 uppercase">Stock Value</th>
                <th class="px-6 py-3 text-center text-xs font-medium text-gray-500 uppercase">Status</th>
              </tr>
            </thead>
            <tbody class="divide-y divide-gray-200">
              <tr v-for="p in stockData.products" :key="p.id" class="hover:bg-gray-50" :class="{ 'bg-red-50': p.is_low_stock }">
                <td class="px-6 py-4 text-sm font-medium text-gray-900">{{ p.name }}</td>
                <td class="px-6 py-4 text-sm text-gray-500">{{ p.sku || '-' }}</td>
                <td class="px-6 py-4 text-sm text-right text-gray-900">{{ p.stock_quantity }}</td>
                <td class="px-6 py-4 text-sm text-right text-gray-500">{{ formatCurrency(p.price) }}</td>
                <td class="px-6 py-4 text-sm text-right font-medium text-gray-900">{{ formatCurrency(p.stock_value) }}</td>
                <td class="px-6 py-4 text-center">
                  <span v-if="p.is_low_stock" class="px-2 py-1 text-xs font-medium bg-red-100 text-red-800 rounded-full">Low Stock</span>
                  <span v-else class="px-2 py-1 text-xs font-medium bg-green-100 text-green-800 rounded-full">OK</span>
                </td>
              </tr>
            </tbody>
          </table>
        </div>
      </div>

      <!-- Supplier Performance -->
      <div class="bg-white rounded-lg shadow p-6">
        <h2 class="text-lg font-semibold text-gray-800 mb-4">Supplier Performance</h2>
        <table class="min-w-full divide-y divide-gray-200">
          <thead class="bg-gray-50">
            <tr>
              <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Supplier</th>
              <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Code</th>
              <th class="px-6 py-3 text-right text-xs font-medium text-gray-500 uppercase">PO Count</th>
              <th class="px-6 py-3 text-right text-xs font-medium text-gray-500 uppercase">Total Spent</th>
              <th class="px-6 py-3 text-right text-xs font-medium text-gray-500 uppercase">Lead Time (days)</th>
              <th class="px-6 py-3 text-center text-xs font-medium text-gray-500 uppercase">Rating</th>
              <th class="px-6 py-3 text-center text-xs font-medium text-gray-500 uppercase">Status</th>
            </tr>
          </thead>
          <tbody class="divide-y divide-gray-200">
            <tr v-for="s in suppliers" :key="s.id" class="hover:bg-gray-50">
              <td class="px-6 py-4 text-sm font-medium text-gray-900">{{ s.name }}</td>
              <td class="px-6 py-4 text-sm text-gray-500">{{ s.code }}</td>
              <td class="px-6 py-4 text-sm text-right text-gray-900">{{ s.po_count }}</td>
              <td class="px-6 py-4 text-sm text-right font-medium text-gray-900">{{ formatCurrency(s.total_spent) }}</td>
              <td class="px-6 py-4 text-sm text-right text-gray-500">{{ s.lead_time_days || '-' }}</td>
              <td class="px-6 py-4 text-sm text-center">
                <span v-if="s.rating" class="text-yellow-500">{{ '★'.repeat(s.rating) }}{{ '☆'.repeat(5 - s.rating) }}</span>
                <span v-else class="text-gray-400">-</span>
              </td>
              <td class="px-6 py-4 text-center">
                <span :class="s.is_active ? 'bg-green-100 text-green-800' : 'bg-gray-100 text-gray-800'" class="px-2 py-1 text-xs font-medium rounded-full">{{ s.is_active ? 'Active' : 'Inactive' }}</span>
              </td>
            </tr>
          </tbody>
        </table>
        <p v-if="suppliers.length === 0" class="text-gray-400 text-center py-4">No suppliers yet</p>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, computed, onMounted } from 'vue'
import { scmService } from '@/services/scm'
import { Bar } from 'vue-chartjs'
import { Chart as ChartJS, CategoryScale, LinearScale, BarElement, Tooltip, Legend } from 'chart.js'

ChartJS.register(CategoryScale, LinearScale, BarElement, Tooltip, Legend)

const loading = ref(true)
const stockData = ref({ products: [], total_value: 0, low_stock_count: 0, total_products: 0 })
const suppliers = ref([])
const movementData = ref([])

const topProducts = computed(() =>
  [...(stockData.value.products || [])]
    .sort((a, b) => b.stock_value - a.stock_value)
    .slice(0, 10)
)

const typeColors = {
  received: '#10B981',
  sold: '#3B82F6',
  adjusted: '#F59E0B',
  returned: '#8B5CF6',
  damaged: '#EF4444',
  transferred: '#06B6D4',
}

const movementChartData = computed(() => {
  const months = [...new Set(movementData.value.map(d => d.month))].sort()
  const types = [...new Set(movementData.value.map(d => d.movement_type))]

  return {
    labels: months.map(m => {
      const [y, mo] = m.split('-')
      return new Date(y, mo - 1).toLocaleDateString('en-US', { month: 'short', year: '2-digit' })
    }),
    datasets: types.map(type => ({
      label: type.charAt(0).toUpperCase() + type.slice(1),
      data: months.map(m => {
        const entry = movementData.value.find(d => d.month === m && d.movement_type === type)
        return entry ? entry.total_quantity : 0
      }),
      backgroundColor: typeColors[type] || '#6B7280',
    })),
  }
})

const stockValueChartData = computed(() => ({
  labels: topProducts.value.map(p => p.name.length > 20 ? p.name.substring(0, 20) + '...' : p.name),
  datasets: [{
    label: 'Stock Value',
    data: topProducts.value.map(p => p.stock_value),
    backgroundColor: '#3B82F6',
  }],
}))

const barOptions = {
  responsive: true,
  maintainAspectRatio: false,
  plugins: { legend: { position: 'top' } },
  scales: { y: { beginAtZero: true }, x: { stacked: false } },
}

const horizontalBarOptions = {
  responsive: true,
  maintainAspectRatio: false,
  indexAxis: 'y',
  plugins: { legend: { display: false } },
  scales: { x: { beginAtZero: true } },
}

const loadData = async () => {
  loading.value = true
  try {
    const [stockRes, supRes, movRes] = await Promise.all([
      scmService.getStockValuationReport(),
      scmService.getSupplierSummaryReport(),
      scmService.getMovementSummaryReport(),
    ])
    stockData.value = stockRes.data || { products: [], total_value: 0, low_stock_count: 0, total_products: 0 }
    suppliers.value = supRes.data || []
    movementData.value = movRes.data || []
  } catch (err) { console.error('Failed to load reports:', err) } finally { loading.value = false }
}

const formatCurrency = (v) => new Intl.NumberFormat('en-PH', { style: 'currency', currency: 'PHP' }).format(parseFloat(v) || 0)

onMounted(loadData)
</script>
