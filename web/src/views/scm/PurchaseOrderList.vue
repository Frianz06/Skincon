<template>
  <div class="p-6">
    <div class="flex justify-between items-center mb-6">
      <div>
        <h1 class="text-2xl font-bold text-gray-800">Purchase Orders</h1>
        <p class="text-gray-500 mt-1">Manage procurement orders</p>
      </div>
      <router-link v-if="canManage" to="/scm/purchase-orders/new" class="bg-blue-600 text-white px-4 py-2 rounded-lg hover:bg-blue-700 transition-colors">+ New PO</router-link>
    </div>

    <div class="bg-white rounded-lg shadow p-4 mb-6">
      <div class="flex flex-wrap gap-4">
        <select v-model="filters.status" @change="resetAndLoad" class="px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500">
          <option value="">All Status</option>
          <option value="draft">Draft</option>
          <option value="submitted">Submitted</option>
          <option value="approved">Approved</option>
          <option value="partially_received">Partially Received</option>
          <option value="received">Received</option>
          <option value="cancelled">Cancelled</option>
        </select>
        <input v-model="filters.date_from" @change="resetAndLoad" type="date" class="px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500" />
        <input v-model="filters.date_to" @change="resetAndLoad" type="date" class="px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500" />
      </div>
    </div>

    <div v-if="loading" class="flex justify-center py-12">
      <div class="animate-spin h-8 w-8 border-4 border-blue-500 rounded-full border-t-transparent"></div>
    </div>

    <div v-else-if="orders.length === 0" class="bg-white rounded-lg shadow p-12 text-center">
      <h3 class="mt-2 text-sm font-medium text-gray-900">No purchase orders found</h3>
    </div>

    <div v-else class="bg-white rounded-lg shadow overflow-hidden">
      <table class="min-w-full divide-y divide-gray-200">
        <thead class="bg-gray-50">
          <tr>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">PO Number</th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Supplier</th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Order Date</th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Total</th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Status</th>
            <th class="px-6 py-3 text-right text-xs font-medium text-gray-500 uppercase tracking-wider">Actions</th>
          </tr>
        </thead>
        <tbody class="bg-white divide-y divide-gray-200">
          <tr v-for="po in orders" :key="po.id" class="hover:bg-gray-50">
            <td class="px-6 py-4 whitespace-nowrap text-sm font-medium text-gray-900">{{ po.po_number }}</td>
            <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-500">{{ po.supplier?.name || '-' }}</td>
            <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-500">{{ formatDate(po.order_date) }}</td>
            <td class="px-6 py-4 whitespace-nowrap text-sm font-medium text-gray-900">{{ formatCurrency(po.total_amount) }}</td>
            <td class="px-6 py-4 whitespace-nowrap">
              <span :class="statusBadge(po.status)" class="px-2 py-1 text-xs font-medium rounded-full">{{ formatLabel(po.status) }}</span>
            </td>
            <td class="px-6 py-4 whitespace-nowrap text-right text-sm">
              <router-link :to="`/scm/purchase-orders/${po.id}`" class="text-blue-600 hover:text-blue-800 mr-3">View</router-link>
              <button v-if="po.status === 'draft' && canManage" @click="requestConfirmAction(() => submitPO(po), `Submit PO ${po.po_number} for approval?`)" class="text-green-600 hover:text-green-800 mr-3">Submit</button>
              <button v-if="po.status === 'submitted' && canApprove" @click="requestConfirmAction(() => approvePO(po), `Approve PO ${po.po_number}?`)" class="text-emerald-600 hover:text-emerald-800 mr-3">Approve</button>
            </td>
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

    <!-- Confirm Action Modal -->
    <div v-if="showConfirmAction" class="fixed inset-0 z-50 flex items-center justify-center">
      <div class="absolute inset-0 bg-black/50" @click="showConfirmAction = false"></div>
      <div class="relative bg-white rounded-xl p-6 w-full max-w-sm shadow-xl">
        <p class="text-gray-800 mb-4">{{ pendingActionMessage }}</p>
        <div class="flex justify-end gap-3">
          <button @click="showConfirmAction = false" class="px-4 py-2 text-gray-700 hover:bg-gray-100 rounded-lg">Cancel</button>
          <button @click="executePendingAction" class="px-4 py-2 bg-blue-600 text-white rounded-lg hover:bg-blue-700">Confirm</button>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, reactive, computed, onMounted } from 'vue'
import { useAuthStore } from '@/stores/auth'
import { scmService } from '@/services/scm'
import { useToast } from '@/composables/useToast'

const auth = useAuthStore()
const toast = useToast()
const loading = ref(true)
const showConfirmAction = ref(false)
const pendingAction = ref(null)
const pendingActionMessage = ref('')

function requestConfirmAction(action, message) {
  pendingAction.value = action
  pendingActionMessage.value = message
  showConfirmAction.value = true
}

async function executePendingAction() {
  showConfirmAction.value = false
  if (pendingAction.value) await pendingAction.value()
  pendingAction.value = null
}
const orders = ref([])
const meta = ref({})
const filters = reactive({ status: '', date_from: '', date_to: '', page: 1 })

const canManage = computed(() => auth.bypassesRbac || auth.hasPermission('manage_scm_purchase_orders'))
const canApprove = computed(() => auth.bypassesRbac || auth.hasPermission('approve_scm_purchase_orders'))

const resetAndLoad = () => { filters.page = 1; loadData() }
const changePage = (page) => { filters.page = page; loadData() }

const loadData = async () => {
  loading.value = true
  try {
    const params = { page: filters.page, per_page: 15 }
    if (filters.status) params.status = filters.status
    if (filters.date_from) params.date_from = filters.date_from
    if (filters.date_to) params.date_to = filters.date_to
    const response = await scmService.getPurchaseOrders(params)
    orders.value = response.data || []
    meta.value = response.meta || {}
  } catch (err) { console.error('Failed:', err) } finally { loading.value = false }
}

const submitPO = async (po) => {
  try { await scmService.submitPurchaseOrder(po.id); await loadData() } catch (err) { toast.error(err.response?.data?.message || 'Failed') }
}

const approvePO = async (po) => {
  try { await scmService.approvePurchaseOrder(po.id); await loadData() } catch (err) { toast.error(err.response?.data?.message || 'Failed') }
}

const statusBadge = (s) => ({ draft: 'bg-gray-100 text-gray-800', submitted: 'bg-blue-100 text-blue-800', approved: 'bg-green-100 text-green-800', partially_received: 'bg-yellow-100 text-yellow-800', received: 'bg-emerald-100 text-emerald-800', cancelled: 'bg-red-100 text-red-800' }[s] || 'bg-gray-100 text-gray-800')
const formatLabel = (val) => val?.replace(/_/g, ' ').replace(/\b\w/g, l => l.toUpperCase()) || '-'
const formatDate = (d) => d ? new Date(d).toLocaleDateString('en-US', { month: 'short', day: 'numeric', year: 'numeric' }) : ''
const formatCurrency = (v) => new Intl.NumberFormat('en-PH', { style: 'currency', currency: 'PHP' }).format(parseFloat(v) || 0)

onMounted(loadData)
</script>
