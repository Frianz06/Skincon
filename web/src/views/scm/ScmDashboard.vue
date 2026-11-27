<template>
  <div class="p-6">
    <div class="flex justify-between items-center mb-6">
      <div>
        <h1 class="text-2xl font-bold text-gray-800">Supply Chain Dashboard</h1>
        <p class="text-gray-500 mt-1">Inventory and procurement overview</p>
      </div>
    </div>

    <div v-if="loading" class="flex justify-center py-12">
      <div class="animate-spin h-8 w-8 border-4 border-blue-500 rounded-full border-t-transparent"></div>
    </div>

    <template v-else>
      <!-- Stats Cards -->
      <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-6 mb-8">
        <div class="bg-white rounded-lg shadow p-6">
          <div class="flex items-center">
            <div class="p-3 bg-red-100 rounded-full">
              <svg class="h-6 w-6 text-red-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 9v2m0 4h.01m-6.938 4h13.856c1.54 0 2.502-1.667 1.732-2.5L13.732 4c-.77-.833-1.732-.833-2.5 0L4.268 16.5c-.77.833.192 2.5 1.732 2.5z" />
              </svg>
            </div>
            <div class="ml-4">
              <p class="text-sm text-gray-500">Low Stock Items</p>
              <p class="text-2xl font-bold text-red-600">{{ lowStockProducts.length }}</p>
            </div>
          </div>
        </div>
        <div class="bg-white rounded-lg shadow p-6">
          <div class="flex items-center">
            <div class="p-3 bg-blue-100 rounded-full">
              <svg class="h-6 w-6 text-blue-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5H7a2 2 0 00-2 2v12a2 2 0 002 2h10a2 2 0 002-2V7a2 2 0 00-2-2h-2M9 5a2 2 0 002 2h2a2 2 0 002-2M9 5a2 2 0 012-2h2a2 2 0 012 2" />
              </svg>
            </div>
            <div class="ml-4">
              <p class="text-sm text-gray-500">Pending Approval</p>
              <p class="text-2xl font-bold text-blue-600">{{ pendingPOs }}</p>
            </div>
          </div>
        </div>
        <div class="bg-white rounded-lg shadow p-6">
          <div class="flex items-center">
            <div class="p-3 bg-yellow-100 rounded-full">
              <svg class="h-6 w-6 text-yellow-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M20 7l-8-4-8 4m16 0l-8 4m8-4v10l-8 4m0-10L4 7m8 4v10M4 7v10l8 4" />
              </svg>
            </div>
            <div class="ml-4">
              <p class="text-sm text-gray-500">Open POs</p>
              <p class="text-2xl font-bold text-yellow-600">{{ openPOs }}</p>
            </div>
          </div>
        </div>
        <div class="bg-white rounded-lg shadow p-6">
          <div class="flex items-center">
            <div class="p-3 bg-green-100 rounded-full">
              <svg class="h-6 w-6 text-green-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 8h14M5 8a2 2 0 110-4h14a2 2 0 110 4M5 8v10a2 2 0 002 2h10a2 2 0 002-2V8m-9 4h4" />
              </svg>
            </div>
            <div class="ml-4">
              <p class="text-sm text-gray-500">Total Products</p>
              <p class="text-2xl font-bold text-green-600">{{ totalProducts }}</p>
            </div>
          </div>
        </div>
      </div>

      <div class="grid grid-cols-1 lg:grid-cols-2 gap-6">
        <!-- Low Stock Alerts -->
        <div class="bg-white rounded-lg shadow p-6">
          <h2 class="text-lg font-semibold text-gray-800 mb-4">Low Stock Alerts</h2>
          <div v-if="lowStockProducts.length > 0" class="space-y-3">
            <div v-for="product in lowStockProducts.slice(0, 8)" :key="product.id" class="flex items-center justify-between">
              <div>
                <p class="text-sm font-medium text-gray-900">{{ product.name }}</p>
                <p class="text-xs text-gray-500">SKU: {{ product.sku || '-' }}</p>
              </div>
              <div class="text-right">
                <p class="text-sm font-bold" :class="product.stock_quantity <= 0 ? 'text-red-600' : 'text-orange-600'">
                  {{ product.stock_quantity }} / {{ product.low_stock_threshold }}
                </p>
              </div>
            </div>
          </div>
          <p v-else class="text-sm text-gray-400">All products are well stocked</p>
        </div>

        <!-- Recent Movements -->
        <div class="bg-white rounded-lg shadow p-6">
          <h2 class="text-lg font-semibold text-gray-800 mb-4">Recent Stock Movements</h2>
          <div v-if="recentMovements.length > 0" class="space-y-3">
            <div v-for="movement in recentMovements" :key="movement.id" class="flex items-center justify-between border-b border-gray-100 pb-2">
              <div>
                <p class="text-sm font-medium text-gray-900">{{ movement.product?.name || 'Product' }}</p>
                <p class="text-xs text-gray-500">{{ formatDate(movement.created_at) }}</p>
              </div>
              <div class="flex items-center space-x-2">
                <span :class="movementTypeBadge(movement.movement_type)" class="px-2 py-0.5 text-xs font-medium rounded-full">{{ formatLabel(movement.movement_type) }}</span>
                <span class="text-sm font-medium" :class="movement.quantity > 0 ? 'text-green-600' : 'text-red-600'">
                  {{ movement.quantity > 0 ? '+' : '' }}{{ movement.quantity }}
                </span>
              </div>
            </div>
          </div>
          <p v-else class="text-sm text-gray-400">No recent movements</p>
        </div>
      </div>
    </template>
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import { scmService } from '@/services/scm'
import api from '@/services/api'

const loading = ref(true)
const lowStockProducts = ref([])
const pendingPOs = ref(0)
const openPOs = ref(0)
const totalProducts = ref(0)
const recentMovements = ref([])

const loadData = async () => {
  loading.value = true
  try {
    const [productsRes, submittedRes, approvedRes, movementsRes] = await Promise.all([
      api.get('/products', { params: { per_page: 100 } }).then(r => r.data),
      scmService.getPurchaseOrders({ status: 'submitted', per_page: 1 }),
      scmService.getPurchaseOrders({ status: 'approved', per_page: 1 }),
      scmService.getStockMovements({ per_page: 10 }),
    ])

    const products = productsRes.data || []
    totalProducts.value = products.length
    lowStockProducts.value = products.filter(p => p.stock_quantity <= (p.low_stock_threshold || 0))
    pendingPOs.value = submittedRes.meta?.total || 0
    openPOs.value = approvedRes.meta?.total || 0
    recentMovements.value = movementsRes.data || []
  } catch (err) {
    console.error('Failed to load SCM dashboard:', err)
  } finally {
    loading.value = false
  }
}

const movementTypeBadge = (type) => ({
  received: 'bg-green-100 text-green-800',
  sold: 'bg-blue-100 text-blue-800',
  adjusted: 'bg-yellow-100 text-yellow-800',
  returned: 'bg-purple-100 text-purple-800',
  damaged: 'bg-red-100 text-red-800',
  transferred: 'bg-cyan-100 text-cyan-800',
}[type] || 'bg-gray-100 text-gray-800')

const formatLabel = (val) => val?.replace(/_/g, ' ').replace(/\b\w/g, l => l.toUpperCase()) || ''
const formatDate = (d) => d ? new Date(d).toLocaleDateString('en-US', { month: 'short', day: 'numeric', hour: '2-digit', minute: '2-digit' }) : ''

onMounted(loadData)
</script>
