<template>
  <div class="p-6">
    <div class="mb-6">
      <router-link to="/scm/suppliers" class="text-blue-600 hover:text-blue-800 text-sm mb-2 inline-flex items-center">
        <svg class="h-4 w-4 mr-1" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 19l-7-7 7-7" /></svg>
        Back to Suppliers
      </router-link>
    </div>

    <div v-if="loading" class="flex justify-center py-12">
      <div class="animate-spin h-8 w-8 border-4 border-blue-500 rounded-full border-t-transparent"></div>
    </div>

    <div v-else-if="error" class="bg-red-50 text-red-600 p-4 rounded-lg">{{ error }}</div>

    <template v-else-if="supplier">
      <div class="bg-white rounded-lg shadow p-6 mb-6">
        <div class="flex justify-between items-start">
          <div>
            <h1 class="text-2xl font-bold text-gray-800">{{ supplier.name }}</h1>
            <p class="text-gray-500 mt-1">{{ supplier.code }}</p>
          </div>
          <span :class="supplier.is_active ? 'bg-green-100 text-green-800' : 'bg-gray-100 text-gray-800'" class="px-3 py-1 text-sm font-medium rounded-full">
            {{ supplier.is_active ? 'Active' : 'Inactive' }}
          </span>
        </div>
        <div class="grid grid-cols-2 md:grid-cols-4 gap-4 mt-6">
          <div><label class="text-xs text-gray-500 uppercase">Contact</label><p class="text-sm font-medium text-gray-800">{{ supplier.contact_person || '-' }}</p></div>
          <div><label class="text-xs text-gray-500 uppercase">Email</label><p class="text-sm font-medium text-gray-800">{{ supplier.email || '-' }}</p></div>
          <div><label class="text-xs text-gray-500 uppercase">Phone</label><p class="text-sm font-medium text-gray-800">{{ supplier.phone || '-' }}</p></div>
          <div><label class="text-xs text-gray-500 uppercase">Payment Terms</label><p class="text-sm font-medium text-gray-800">{{ supplier.payment_terms || '-' }}</p></div>
          <div><label class="text-xs text-gray-500 uppercase">Lead Time</label><p class="text-sm font-medium text-gray-800">{{ supplier.lead_time_days ? `${supplier.lead_time_days} days` : '-' }}</p></div>
          <div><label class="text-xs text-gray-500 uppercase">Rating</label><p class="text-sm font-medium text-gray-800">{{ supplier.rating || '-' }}</p></div>
          <div><label class="text-xs text-gray-500 uppercase">Address</label><p class="text-sm font-medium text-gray-800">{{ supplier.address || '-' }}</p></div>
          <div><label class="text-xs text-gray-500 uppercase">PO Count</label><p class="text-sm font-medium text-gray-800">{{ supplier.purchase_orders_count || 0 }}</p></div>
        </div>
      </div>

      <!-- Purchase Orders -->
      <div class="bg-white rounded-lg shadow p-6">
        <h2 class="text-lg font-semibold text-gray-800 mb-4">Purchase Orders</h2>
        <div v-if="loadingPOs" class="flex justify-center py-8">
          <div class="animate-spin h-6 w-6 border-4 border-blue-500 rounded-full border-t-transparent"></div>
        </div>
        <div v-else-if="purchaseOrders.length === 0" class="text-center py-6 text-gray-500 text-sm">No purchase orders for this supplier.</div>
        <div v-else class="overflow-hidden">
          <table class="min-w-full divide-y divide-gray-200">
            <thead class="bg-gray-50">
              <tr>
                <th class="px-4 py-2 text-left text-xs font-medium text-gray-500 uppercase">PO #</th>
                <th class="px-4 py-2 text-left text-xs font-medium text-gray-500 uppercase">Date</th>
                <th class="px-4 py-2 text-left text-xs font-medium text-gray-500 uppercase">Total</th>
                <th class="px-4 py-2 text-left text-xs font-medium text-gray-500 uppercase">Status</th>
                <th class="px-4 py-2 text-right text-xs font-medium text-gray-500 uppercase">Actions</th>
              </tr>
            </thead>
            <tbody class="divide-y divide-gray-200">
              <tr v-for="po in purchaseOrders" :key="po.id" class="hover:bg-gray-50">
                <td class="px-4 py-2 text-sm font-medium text-gray-900">{{ po.po_number }}</td>
                <td class="px-4 py-2 text-sm text-gray-500">{{ formatDate(po.order_date) }}</td>
                <td class="px-4 py-2 text-sm text-gray-900">{{ formatCurrency(po.total_amount) }}</td>
                <td class="px-4 py-2"><span :class="statusBadge(po.status)" class="px-2 py-0.5 text-xs font-medium rounded-full">{{ formatLabel(po.status) }}</span></td>
                <td class="px-4 py-2 text-right"><router-link :to="`/scm/purchase-orders/${po.id}`" class="text-blue-600 hover:text-blue-800 text-sm">View</router-link></td>
              </tr>
            </tbody>
          </table>
        </div>
      </div>
    </template>
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import { useRoute } from 'vue-router'
import { scmService } from '@/services/scm'

const route = useRoute()
const loading = ref(true)
const loadingPOs = ref(false)
const error = ref(null)
const supplier = ref(null)
const purchaseOrders = ref([])

const loadSupplier = async () => {
  loading.value = true
  try {
    const response = await scmService.getSupplier(route.params.id)
    supplier.value = response.data
    await loadPOs()
  } catch (err) { error.value = err.response?.data?.message || 'Failed to load supplier' } finally { loading.value = false }
}

const loadPOs = async () => {
  loadingPOs.value = true
  try {
    const response = await scmService.getPurchaseOrders({ supplier_id: route.params.id, per_page: 20 })
    purchaseOrders.value = response.data || []
  } catch (err) { console.error('Failed to load POs:', err) } finally { loadingPOs.value = false }
}

const statusBadge = (s) => ({ draft: 'bg-gray-100 text-gray-800', submitted: 'bg-blue-100 text-blue-800', approved: 'bg-green-100 text-green-800', partially_received: 'bg-yellow-100 text-yellow-800', received: 'bg-emerald-100 text-emerald-800', cancelled: 'bg-red-100 text-red-800' }[s] || 'bg-gray-100 text-gray-800')
const formatLabel = (val) => val?.replace(/_/g, ' ').replace(/\b\w/g, l => l.toUpperCase()) || '-'
const formatDate = (d) => d ? new Date(d).toLocaleDateString('en-US', { month: 'short', day: 'numeric', year: 'numeric' }) : ''
const formatCurrency = (v) => new Intl.NumberFormat('en-PH', { style: 'currency', currency: 'PHP' }).format(parseFloat(v) || 0)

onMounted(loadSupplier)
</script>
