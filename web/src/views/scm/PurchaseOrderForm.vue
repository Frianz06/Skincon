<template>
  <div class="p-6">
    <div class="mb-6">
      <router-link to="/scm/purchase-orders" class="text-blue-600 hover:text-blue-800 text-sm mb-2 inline-flex items-center">
        <svg class="h-4 w-4 mr-1" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 19l-7-7 7-7" /></svg>
        Back to Purchase Orders
      </router-link>
      <h1 class="text-2xl font-bold text-gray-800 mt-2">{{ isEdit ? 'Edit Purchase Order' : 'New Purchase Order' }}</h1>
    </div>

    <div v-if="loading" class="flex justify-center py-12">
      <div class="animate-spin h-8 w-8 border-4 border-blue-500 rounded-full border-t-transparent"></div>
    </div>

    <div v-else class="space-y-6">
      <!-- Header -->
      <div class="bg-white rounded-lg shadow p-6">
        <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-4">
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Supplier *</label>
            <select v-model="form.supplier_id" class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500">
              <option value="">Select supplier</option>
              <option v-for="s in suppliers" :key="s.id" :value="s.id">{{ s.name }} ({{ s.code }})</option>
            </select>
          </div>
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Order Date *</label>
            <input v-model="form.order_date" type="date" class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500" />
          </div>
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Expected Delivery</label>
            <input v-model="form.expected_delivery_date" type="date" class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500" />
          </div>
        </div>
        <div class="mt-4">
          <label class="block text-sm font-medium text-gray-700 mb-1">Notes</label>
          <textarea v-model="form.notes" rows="2" class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500"></textarea>
        </div>
      </div>

      <!-- Line Items -->
      <div class="bg-white rounded-lg shadow p-6">
        <div class="flex justify-between items-center mb-4">
          <h2 class="text-lg font-semibold text-gray-800">Line Items</h2>
          <button @click="addItem" class="text-sm text-blue-600 hover:text-blue-800 font-medium">+ Add Item</button>
        </div>
        <table class="min-w-full divide-y divide-gray-200">
          <thead class="bg-gray-50">
            <tr>
              <th class="px-4 py-2 text-left text-xs font-medium text-gray-500 uppercase">Product</th>
              <th class="px-4 py-2 text-left text-xs font-medium text-gray-500 uppercase">Qty</th>
              <th class="px-4 py-2 text-left text-xs font-medium text-gray-500 uppercase">Unit Cost</th>
              <th class="px-4 py-2 text-left text-xs font-medium text-gray-500 uppercase">Total</th>
              <th class="px-4 py-2"></th>
            </tr>
          </thead>
          <tbody class="divide-y divide-gray-200">
            <tr v-for="(item, idx) in form.items" :key="idx">
              <td class="px-4 py-2">
                <select v-model="item.product_id" class="w-full px-2 py-1.5 border border-gray-300 rounded text-sm focus:ring-2 focus:ring-blue-500">
                  <option value="">Select product</option>
                  <option v-for="p in products" :key="p.id" :value="p.id">{{ p.name }} ({{ p.sku || 'N/A' }})</option>
                </select>
              </td>
              <td class="px-4 py-2">
                <input v-model.number="item.quantity_ordered" type="number" min="1" class="w-20 px-2 py-1.5 border border-gray-300 rounded text-sm focus:ring-2 focus:ring-blue-500" />
              </td>
              <td class="px-4 py-2">
                <input v-model.number="item.unit_cost" type="number" min="0" step="0.01" class="w-28 px-2 py-1.5 border border-gray-300 rounded text-sm focus:ring-2 focus:ring-blue-500" />
              </td>
              <td class="px-4 py-2 text-sm font-medium text-gray-900">{{ formatCurrency((item.quantity_ordered || 0) * (item.unit_cost || 0)) }}</td>
              <td class="px-4 py-2">
                <button @click="removeItem(idx)" class="text-red-500 hover:text-red-700 text-sm">Remove</button>
              </td>
            </tr>
          </tbody>
        </table>
        <div v-if="form.items.length === 0" class="text-center py-4 text-gray-400 text-sm">No items added yet.</div>
      </div>

      <!-- Totals -->
      <div class="bg-white rounded-lg shadow p-6">
        <div class="grid grid-cols-2 md:grid-cols-4 gap-4">
          <div><label class="text-xs text-gray-500 uppercase">Subtotal</label><p class="text-lg font-bold text-gray-800">{{ formatCurrency(subtotal) }}</p></div>
          <div>
            <label class="text-xs text-gray-500 uppercase">Tax</label>
            <select v-model="form.tax_type" class="w-full px-2 py-1 border border-gray-300 rounded text-sm">
              <option value="none">Non-VAT</option>
              <option value="vat_12">VAT (12%)</option>
            </select>
            <p class="text-sm font-semibold text-gray-800 mt-1">{{ formatCurrency(taxAmount) }}</p>
          </div>
          <div>
            <label class="text-xs text-gray-500 uppercase">Shipping</label>
            <input v-model.number="form.shipping_cost" type="number" min="0" step="0.01" class="w-full px-2 py-1 border border-gray-300 rounded text-sm" />
          </div>
          <div><label class="text-xs text-gray-500 uppercase">Total</label><p class="text-lg font-bold text-blue-600">{{ formatCurrency(total) }}</p></div>
        </div>
      </div>

      <!-- Actions -->
      <div class="flex justify-end space-x-3">
        <router-link to="/scm/purchase-orders" class="px-4 py-2 text-gray-600 border border-gray-300 rounded-lg hover:bg-gray-50">Cancel</router-link>
        <button @click="save('draft')" :disabled="saving" class="px-4 py-2 bg-gray-600 text-white rounded-lg hover:bg-gray-700 disabled:opacity-50">
          {{ saving ? 'Saving...' : 'Save Draft' }}
        </button>
        <button @click="save('submit')" :disabled="saving" class="px-4 py-2 bg-blue-600 text-white rounded-lg hover:bg-blue-700 disabled:opacity-50">
          {{ saving ? 'Saving...' : 'Save & Submit' }}
        </button>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, reactive, computed, watch, onMounted } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import { scmService } from '@/services/scm'
import api from '@/services/api'
import { useToast } from '@/composables/useToast'

const route = useRoute()
const router = useRouter()
const toast = useToast()
const loading = ref(false)
const saving = ref(false)
const suppliers = ref([])
const products = ref([])

const isEdit = computed(() => !!route.params.id)

const form = reactive({
  supplier_id: '',
  order_date: new Date().toISOString().split('T')[0],
  expected_delivery_date: '',
  tax_type: 'none',
  shipping_cost: 0,
  notes: '',
  items: [{ product_id: '', quantity_ordered: 1, unit_cost: 0 }],
})

const subtotal = computed(() => form.items.reduce((sum, i) => sum + (i.quantity_ordered || 0) * (i.unit_cost || 0), 0))
// Mirrors ScmPurchaseOrder::taxFor() — the server recomputes this on save.
const taxAmount = computed(() => form.tax_type === 'vat_12' ? Math.round(subtotal.value * 0.12 * 100) / 100 : 0)
const total = computed(() => subtotal.value + taxAmount.value + (form.shipping_cost || 0))

// Default the tax type from the chosen supplier; still overridable per PO.
watch(() => form.supplier_id, (supplierId, previous) => {
  if (!supplierId || supplierId === previous) return
  const supplier = suppliers.value.find(s => s.id === Number(supplierId))
  if (supplier) {
    form.tax_type = supplier.is_vat_registered ? 'vat_12' : 'none'
  }
})

const addItem = () => form.items.push({ product_id: '', quantity_ordered: 1, unit_cost: 0 })
const removeItem = (idx) => form.items.splice(idx, 1)

const loadData = async () => {
  loading.value = true
  try {
    const [supRes, prodRes] = await Promise.all([
      scmService.getSuppliers({ is_active: 1, per_page: 100 }),
      api.get('/products', { params: { per_page: 200 } }).then(r => r.data),
    ])
    suppliers.value = supRes.data || []
    products.value = prodRes.data || []

    if (isEdit.value) {
      const poRes = await scmService.getPurchaseOrder(route.params.id)
      const po = poRes.data
      Object.assign(form, {
        supplier_id: po.supplier_id,
        order_date: po.order_date,
        expected_delivery_date: po.expected_delivery_date || '',
        tax_type: po.tax_type || 'none',
        shipping_cost: parseFloat(po.shipping_cost) || 0,
        notes: po.notes || '',
        items: po.items.map(i => ({ product_id: i.product_id, quantity_ordered: i.quantity_ordered, unit_cost: parseFloat(i.unit_cost) })),
      })
    }
  } catch (err) { console.error('Failed:', err) } finally { loading.value = false }
}

const save = async (action) => {
  if (!form.supplier_id || !form.order_date || form.items.length === 0) {
    toast.warning('Please fill in supplier, date, and at least one item.')
    return
  }
  saving.value = true
  try {
    let po
    if (isEdit.value) {
      const res = await scmService.updatePurchaseOrder(route.params.id, form)
      po = res.data
    } else {
      const res = await scmService.createPurchaseOrder(form)
      po = res.data
    }
    if (action === 'submit') {
      await scmService.submitPurchaseOrder(po.id)
    }
    router.push('/scm/purchase-orders')
  } catch (err) { toast.error(err.response?.data?.message || 'Failed to save') } finally { saving.value = false }
}

const formatCurrency = (v) => new Intl.NumberFormat('en-PH', { style: 'currency', currency: 'PHP' }).format(v || 0)

onMounted(loadData)
</script>
