<template>
  <div class="p-6">
    <div class="flex justify-between items-start mb-6">
      <div>
        <h1 class="text-2xl font-bold text-gray-800">Low Stock Summary</h1>
        <p class="text-gray-500 mt-1">Review everything that needs restocking and raise one purchase order for all of it.</p>
      </div>
      <button
        v-if="canOrder && selectedItems.length"
        @click="showOrderModal = true"
        class="bg-blue-600 text-white px-4 py-2 rounded-lg hover:bg-blue-700 transition-colors"
      >
        Create Purchase Order ({{ selectedItems.length }})
      </button>
    </div>

    <!-- Summary cards -->
    <div v-if="!loading" class="grid grid-cols-1 sm:grid-cols-3 gap-4 mb-6">
      <div class="bg-white rounded-lg shadow p-4">
        <p class="text-sm text-gray-500">Products Below Threshold</p>
        <p class="text-2xl font-bold text-gray-800">{{ summary.total_products || 0 }}</p>
      </div>
      <div class="bg-white rounded-lg shadow p-4">
        <p class="text-sm text-gray-500">Out of Stock</p>
        <p class="text-2xl font-bold text-red-600">{{ summary.out_of_stock_count || 0 }}</p>
      </div>
      <div class="bg-white rounded-lg shadow p-4">
        <p class="text-sm text-gray-500">Estimated Restock Cost</p>
        <p class="text-2xl font-bold text-gray-800">₱{{ formatPrice(summary.estimated_total_cost) }}</p>
      </div>
    </div>

    <div v-if="loading" class="flex justify-center py-12">
      <div class="animate-spin h-8 w-8 border-4 border-blue-500 rounded-full border-t-transparent"></div>
    </div>

    <div v-else-if="!items.length" class="bg-white rounded-lg shadow p-12 text-center">
      <svg class="h-12 w-12 text-green-400 mx-auto mb-3" fill="none" stroke="currentColor" viewBox="0 0 24 24">
        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="1.5" d="M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z" />
      </svg>
      <h3 class="text-sm font-medium text-gray-900">All products are above their low-stock threshold</h3>
    </div>

    <div v-else class="bg-white rounded-lg shadow overflow-hidden">
      <table class="min-w-full divide-y divide-gray-200">
        <thead class="bg-gray-50">
          <tr>
            <th class="px-4 py-3 text-left">
              <input
                type="checkbox"
                :checked="allSelected"
                @change="toggleAll"
                class="h-4 w-4 rounded border-gray-300 text-blue-600 focus:ring-blue-500"
              />
            </th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Product</th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Stock</th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Threshold</th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Reorder Qty</th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Unit Cost</th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Est. Cost</th>
          </tr>
        </thead>
        <tbody class="bg-white divide-y divide-gray-200">
          <tr v-for="item in items" :key="item.product_id" class="hover:bg-gray-50">
            <td class="px-4 py-4">
              <input
                type="checkbox"
                :checked="isSelected(item.product_id)"
                @change="toggleItem(item.product_id)"
                class="h-4 w-4 rounded border-gray-300 text-blue-600 focus:ring-blue-500"
              />
            </td>
            <td class="px-6 py-4">
              <p class="text-sm font-medium text-gray-900">{{ item.name }}</p>
              <p class="text-xs text-gray-500">{{ item.sku || '—' }}</p>
            </td>
            <td class="px-6 py-4 whitespace-nowrap">
              <span
                class="px-2 py-1 text-xs font-medium rounded-full"
                :class="item.is_out_of_stock ? 'bg-red-100 text-red-800' : 'bg-amber-100 text-amber-800'"
              >
                {{ item.stock_quantity }} {{ item.unit_of_measure || '' }}
              </span>
            </td>
            <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-500">{{ item.low_stock_threshold }}</td>
            <td class="px-6 py-4 whitespace-nowrap">
              <input
                v-model.number="quantities[item.product_id]"
                type="number"
                min="1"
                class="w-24 px-2 py-1 border border-gray-300 rounded focus:ring-2 focus:ring-blue-500 text-sm"
              />
            </td>
            <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-500">₱{{ formatPrice(item.last_unit_cost) }}</td>
            <td class="px-6 py-4 whitespace-nowrap text-sm font-medium text-gray-900">
              ₱{{ formatPrice((quantities[item.product_id] || 0) * item.last_unit_cost) }}
            </td>
          </tr>
        </tbody>
      </table>
    </div>

    <!-- Create PO Modal -->
    <div v-if="showOrderModal" class="fixed inset-0 bg-black/50 backdrop-blur-sm flex items-center justify-center z-50">
      <div class="bg-white rounded-lg shadow-xl p-6 w-full max-w-md mx-4">
        <div class="flex justify-between items-center mb-4">
          <h2 class="text-lg font-semibold text-gray-800">Create Purchase Order</h2>
          <button @click="showOrderModal = false" class="text-gray-400 hover:text-gray-600">
            <svg class="h-6 w-6" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12" /></svg>
          </button>
        </div>

        <p class="text-sm text-gray-500 mb-4">
          A draft purchase order will be created for {{ selectedItems.length }} product(s),
          totalling ₱{{ formatPrice(selectedTotal) }}.
        </p>

        <div class="space-y-4">
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Supplier *</label>
            <select v-model="orderForm.supplier_id" class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500">
              <option value="">Select supplier</option>
              <option v-for="s in suppliers" :key="s.id" :value="s.id">{{ s.name }}</option>
            </select>
          </div>
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Expected Delivery Date</label>
            <input v-model="orderForm.expected_delivery_date" type="date" class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500" />
          </div>
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Notes</label>
            <textarea v-model="orderForm.notes" rows="2" class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500" placeholder="Auto-generated from low stock summary"></textarea>
          </div>
        </div>

        <div class="flex justify-end space-x-3 mt-6">
          <button @click="showOrderModal = false" class="px-4 py-2 text-gray-600 border border-gray-300 rounded-lg hover:bg-gray-50">Cancel</button>
          <button @click="createOrder" :disabled="creating || !orderForm.supplier_id" class="px-4 py-2 bg-blue-600 text-white rounded-lg hover:bg-blue-700 disabled:opacity-50">
            {{ creating ? 'Creating...' : 'Create Draft PO' }}
          </button>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, reactive, computed, onMounted } from 'vue'
import { useRouter } from 'vue-router'
import { useAuthStore } from '@/stores/auth'
import { scmService } from '@/services/scm'
import api from '@/services/api'
import { useToast } from '@/composables/useToast'

const router = useRouter()
const auth = useAuthStore()
const toast = useToast()

const loading = ref(true)
const creating = ref(false)
const items = ref([])
const summary = ref({})
const suppliers = ref([])
const selectedIds = ref([])
const quantities = reactive({})
const showOrderModal = ref(false)

const orderForm = reactive({
  supplier_id: '',
  expected_delivery_date: '',
  notes: '',
})

const canOrder = computed(() => auth.bypassesRbac || auth.hasPermission('manage_scm_purchase_orders'))

const selectedItems = computed(() => items.value.filter(i => selectedIds.value.includes(i.product_id)))

const selectedTotal = computed(() =>
  selectedItems.value.reduce((sum, i) => sum + (quantities[i.product_id] || 0) * i.last_unit_cost, 0)
)

const allSelected = computed(() => items.value.length > 0 && selectedIds.value.length === items.value.length)

const isSelected = (id) => selectedIds.value.includes(id)

const toggleItem = (id) => {
  const idx = selectedIds.value.indexOf(id)
  if (idx > -1) selectedIds.value.splice(idx, 1)
  else selectedIds.value.push(id)
}

const toggleAll = () => {
  selectedIds.value = allSelected.value ? [] : items.value.map(i => i.product_id)
}

const formatPrice = (v) => Number(v || 0).toLocaleString('en-PH', { minimumFractionDigits: 2 })

const loadData = async () => {
  loading.value = true
  try {
    const res = await api.get('/scm/reports/low-stock-summary')
    const data = res.data.data || {}
    items.value = data.items || []
    summary.value = data
    // Preselect everything with its suggested quantity — this is the "one click" path
    selectedIds.value = items.value.map(i => i.product_id)
    items.value.forEach(i => { quantities[i.product_id] = i.suggested_quantity })
    // Prefill supplier from the most common suggestion
    const suggested = items.value.map(i => i.suggested_supplier_id).filter(Boolean)
    if (suggested.length) orderForm.supplier_id = suggested[0]
  } catch (err) {
    console.error('Failed to load low stock summary:', err)
  } finally {
    loading.value = false
  }
}

const loadSuppliers = async () => {
  try {
    const res = await scmService.getSuppliers({ per_page: 100 })
    suppliers.value = res.data || []
  } catch (err) {
    console.error('Failed to load suppliers:', err)
  }
}

const createOrder = async () => {
  if (!orderForm.supplier_id || !selectedItems.value.length) return
  creating.value = true
  try {
    const payload = {
      supplier_id: orderForm.supplier_id,
      order_date: new Date().toISOString().slice(0, 10),
      expected_delivery_date: orderForm.expected_delivery_date || null,
      notes: orderForm.notes || 'Auto-generated from low stock summary',
      items: selectedItems.value.map(i => ({
        product_id: i.product_id,
        quantity_ordered: quantities[i.product_id] || i.suggested_quantity,
        unit_cost: i.last_unit_cost,
      })),
    }
    const res = await scmService.createPurchaseOrder(payload)
    showOrderModal.value = false
    toast.success('Draft purchase order created.')
    const poId = res.data?.id
    if (poId) router.push(`/scm/purchase-orders/${poId}`)
    else await loadData()
  } catch (err) {
    toast.error(err.response?.data?.message || 'Failed to create purchase order')
  } finally {
    creating.value = false
  }
}

onMounted(() => {
  loadData()
  loadSuppliers()
})
</script>
