<template>
  <div class="p-6">
    <div class="flex justify-between items-center mb-6">
      <div>
        <h1 class="text-2xl font-bold text-gray-800">Stock Movements</h1>
        <p class="text-gray-500 mt-1">Track all inventory changes</p>
      </div>
      <div class="flex gap-3">
        <button v-if="canAdjust" @click="showDefectModal = true" class="bg-red-600 text-white px-4 py-2 rounded-lg hover:bg-red-700 transition-colors">Report Defective</button>
        <button v-if="canAdjust" @click="showAdjustModal = true" class="bg-blue-600 text-white px-4 py-2 rounded-lg hover:bg-blue-700 transition-colors">Adjust Stock</button>
      </div>
    </div>

    <div class="bg-white rounded-lg shadow p-4 mb-6">
      <div class="flex flex-wrap gap-4">
        <select v-model="filters.movement_type" @change="resetAndLoad" class="px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500">
          <option value="">All Types</option>
          <option value="received">Received</option>
          <option value="sold">Sold</option>
          <option value="adjusted">Adjusted</option>
          <option value="returned">Returned</option>
          <option value="damaged">Damaged</option>
          <option value="transferred">Transferred</option>
        </select>
        <input v-model="filters.date_from" @change="resetAndLoad" type="date" class="px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500" />
        <input v-model="filters.date_to" @change="resetAndLoad" type="date" class="px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500" />
      </div>
    </div>

    <div v-if="loading" class="flex justify-center py-12">
      <div class="animate-spin h-8 w-8 border-4 border-blue-500 rounded-full border-t-transparent"></div>
    </div>

    <div v-else-if="movements.length === 0" class="bg-white rounded-lg shadow p-12 text-center">
      <h3 class="mt-2 text-sm font-medium text-gray-900">No stock movements found</h3>
    </div>

    <div v-else class="bg-white rounded-lg shadow overflow-hidden">
      <table class="min-w-full divide-y divide-gray-200">
        <thead class="bg-gray-50">
          <tr>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Date</th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Product</th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Type</th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Qty</th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Before / After</th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Performed By</th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Reason</th>
          </tr>
        </thead>
        <tbody class="bg-white divide-y divide-gray-200">
          <tr v-for="m in movements" :key="m.id" class="hover:bg-gray-50">
            <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-500">{{ formatDate(m.created_at) }}</td>
            <td class="px-6 py-4 whitespace-nowrap text-sm font-medium text-gray-900">{{ m.product?.name || '-' }}</td>
            <td class="px-6 py-4 whitespace-nowrap">
              <span :class="typeBadge(m.movement_type)" class="px-2 py-1 text-xs font-medium rounded-full">{{ formatLabel(m.movement_type) }}</span>
            </td>
            <td class="px-6 py-4 whitespace-nowrap text-sm font-bold" :class="m.quantity > 0 ? 'text-green-600' : 'text-red-600'">
              {{ m.quantity > 0 ? '+' : '' }}{{ m.quantity }}
            </td>
            <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-500">{{ m.quantity_before }} → {{ m.quantity_after }}</td>
            <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-500">{{ m.performer?.name || '-' }}</td>
            <td class="px-6 py-4 text-sm text-gray-500 max-w-xs truncate">{{ m.reason || '-' }}</td>
          </tr>
        </tbody>
      </table>
      <div v-if="meta.last_page > 1" class="bg-white px-4 py-3 flex items-center justify-between border-t border-gray-200">
        <div class="text-sm text-gray-500">Showing {{ (meta.current_page - 1) * meta.per_page + 1 }} to {{ Math.min(meta.current_page * meta.per_page, meta.total) }} of {{ meta.total }}</div>
        <div class="flex space-x-2">
          <button @click="changePage(meta.current_page - 1)" :disabled="meta.current_page <= 1" class="px-3 py-1 border rounded text-sm disabled:opacity-50 hover:bg-gray-50">Previous</button>
          <button @click="changePage(meta.current_page + 1)" :disabled="meta.current_page >= meta.last_page" class="px-3 py-1 border rounded text-sm disabled:opacity-50 hover:bg-gray-50">Next</button>
        </div>
      </div>
    </div>

    <!-- Adjust Modal -->
    <div v-if="showAdjustModal" class="fixed inset-0 bg-black/50 backdrop-blur-sm flex items-center justify-center z-50">
      <div class="bg-white rounded-lg shadow-xl p-6 w-full max-w-md mx-4">
        <div class="flex justify-between items-center mb-4">
          <h2 class="text-lg font-semibold text-gray-800">Stock Adjustment</h2>
          <button @click="showAdjustModal = false" class="text-gray-400 hover:text-gray-600">
            <svg class="h-6 w-6" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12" /></svg>
          </button>
        </div>
        <div class="space-y-4">
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Product *</label>
            <select v-model="adjustForm.product_id" class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500">
              <option value="">Select product</option>
              <option v-for="p in products" :key="p.id" :value="p.id">{{ p.name }} (Stock: {{ p.stock_quantity }})</option>
            </select>
          </div>
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Quantity (+/-) *</label>
            <input v-model.number="adjustForm.quantity" type="number" class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500" placeholder="e.g., 10 or -5" />
          </div>
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Reason *</label>
            <textarea v-model="adjustForm.reason" rows="2" class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500" placeholder="Required"></textarea>
          </div>
        </div>
        <div class="flex justify-end space-x-3 mt-6">
          <button @click="showAdjustModal = false" class="px-4 py-2 text-gray-600 border border-gray-300 rounded-lg hover:bg-gray-50">Cancel</button>
          <button @click="submitAdjustment" :disabled="adjusting" class="px-4 py-2 bg-blue-600 text-white rounded-lg hover:bg-blue-700 disabled:opacity-50">
            {{ adjusting ? 'Saving...' : 'Submit' }}
          </button>
        </div>
      </div>
    </div>

    <!-- Report Defective Modal -->
    <div v-if="showDefectModal" class="fixed inset-0 bg-black/50 backdrop-blur-sm flex items-center justify-center z-50">
      <div class="bg-white rounded-lg shadow-xl p-6 w-full max-w-md mx-4">
        <div class="flex justify-between items-center mb-4">
          <h2 class="text-lg font-semibold text-gray-800">Report Defective Stock</h2>
          <button @click="showDefectModal = false" class="text-gray-400 hover:text-gray-600">
            <svg class="h-6 w-6" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12" /></svg>
          </button>
        </div>
        <p class="text-sm text-gray-500 mb-4">Deducts the defective quantity from stock and records it as damaged.</p>
        <div class="space-y-4">
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Product *</label>
            <select v-model="defectForm.product_id" class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-red-500">
              <option value="">Select product</option>
              <option v-for="p in products" :key="p.id" :value="p.id">{{ p.name }} (Stock: {{ p.stock_quantity }})</option>
            </select>
          </div>
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Defective Quantity *</label>
            <input v-model.number="defectForm.quantity" type="number" min="1" class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-red-500" placeholder="e.g., 3" />
          </div>
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Reason *</label>
            <select v-model="defectForm.reasonPreset" class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-red-500 mb-2">
              <option value="">Select reason...</option>
              <option value="Expired product">Expired product</option>
              <option value="Damaged packaging">Damaged packaging</option>
              <option value="Leaking or broken container">Leaking or broken container</option>
              <option value="Product contamination">Product contamination</option>
              <option value="Manufacturer defect">Manufacturer defect</option>
              <option value="other">Other (specify)</option>
            </select>
            <textarea v-if="defectForm.reasonPreset === 'other'" v-model="defectForm.reason" rows="2" class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-red-500" placeholder="Describe the defect..."></textarea>
          </div>
        </div>
        <div class="flex justify-end space-x-3 mt-6">
          <button @click="showDefectModal = false" class="px-4 py-2 text-gray-600 border border-gray-300 rounded-lg hover:bg-gray-50">Cancel</button>
          <button @click="submitDefect" :disabled="reportingDefect" class="px-4 py-2 bg-red-600 text-white rounded-lg hover:bg-red-700 disabled:opacity-50">
            {{ reportingDefect ? 'Saving...' : 'Report Defect' }}
          </button>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, reactive, computed, onMounted } from 'vue'
import { useAuthStore } from '@/stores/auth'
import { scmService } from '@/services/scm'
import api from '@/services/api'
import { useToast } from '@/composables/useToast'

const auth = useAuthStore()
const toast = useToast()
const loading = ref(true)
const adjusting = ref(false)
const movements = ref([])
const meta = ref({})
const products = ref([])
const filters = reactive({ movement_type: '', date_from: '', date_to: '', page: 1 })
const showAdjustModal = ref(false)
const adjustForm = reactive({ product_id: '', quantity: 0, reason: '' })
const showDefectModal = ref(false)
const reportingDefect = ref(false)
const defectForm = reactive({ product_id: '', quantity: null, reasonPreset: '', reason: '' })

const canAdjust = computed(() => auth.bypassesRbac || auth.hasPermission('manage_scm_stock_adjustments'))

const resetAndLoad = () => { filters.page = 1; loadData() }
const changePage = (page) => { filters.page = page; loadData() }

const loadData = async () => {
  loading.value = true
  try {
    const params = { page: filters.page, per_page: 15 }
    if (filters.movement_type) params.movement_type = filters.movement_type
    if (filters.date_from) params.date_from = filters.date_from
    if (filters.date_to) params.date_to = filters.date_to
    const response = await scmService.getStockMovements(params)
    movements.value = response.data || []
    meta.value = response.meta || {}
  } catch (err) { console.error('Failed:', err) } finally { loading.value = false }
}

const loadProducts = async () => {
  try {
    const res = await api.get('/products', { params: { per_page: 200 } })
    products.value = res.data.data || []
  } catch (err) { console.error('Failed to load products:', err) }
}

const submitAdjustment = async () => {
  if (!adjustForm.product_id || !adjustForm.quantity || !adjustForm.reason?.trim()) {
    toast.warning('All fields are required.')
    return
  }
  adjusting.value = true
  try {
    await scmService.createStockAdjustment(adjustForm)
    showAdjustModal.value = false
    Object.assign(adjustForm, { product_id: '', quantity: 0, reason: '' })
    await loadData()
  } catch (err) { toast.error(err.response?.data?.message || 'Failed') } finally { adjusting.value = false }
}

const submitDefect = async () => {
  const reason = defectForm.reasonPreset === 'other' ? defectForm.reason?.trim() : defectForm.reasonPreset
  if (!defectForm.product_id || !defectForm.quantity || defectForm.quantity < 1 || !reason) {
    toast.warning('All fields are required.')
    return
  }
  reportingDefect.value = true
  try {
    await api.post('/scm/stock-defects', {
      product_id: defectForm.product_id,
      quantity: defectForm.quantity,
      reason,
    })
    showDefectModal.value = false
    Object.assign(defectForm, { product_id: '', quantity: null, reasonPreset: '', reason: '' })
    toast.success('Defective stock recorded.')
    await loadData()
    await loadProducts()
  } catch (err) { toast.error(err.response?.data?.message || 'Failed') } finally { reportingDefect.value = false }
}

const typeBadge = (type) => ({
  received: 'bg-green-100 text-green-800',
  sold: 'bg-blue-100 text-blue-800',
  adjusted: 'bg-yellow-100 text-yellow-800',
  returned: 'bg-purple-100 text-purple-800',
  damaged: 'bg-red-100 text-red-800',
  transferred: 'bg-cyan-100 text-cyan-800',
}[type] || 'bg-gray-100 text-gray-800')

const formatLabel = (val) => val?.replace(/_/g, ' ').replace(/\b\w/g, l => l.toUpperCase()) || '-'
const formatDate = (d) => d ? new Date(d).toLocaleDateString('en-US', { month: 'short', day: 'numeric', hour: '2-digit', minute: '2-digit' }) : ''

onMounted(() => { loadData(); loadProducts() })
</script>
