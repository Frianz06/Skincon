<template>
  <div class="p-6">
    <div class="mb-6">
      <router-link to="/scm/purchase-orders" class="text-blue-600 hover:text-blue-800 text-sm mb-2 inline-flex items-center">
        <svg class="h-4 w-4 mr-1" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 19l-7-7 7-7" /></svg>
        Back to Purchase Orders
      </router-link>
    </div>

    <div v-if="loading" class="flex justify-center py-12">
      <div class="animate-spin h-8 w-8 border-4 border-blue-500 rounded-full border-t-transparent"></div>
    </div>
    <div v-else-if="error" class="bg-red-50 text-red-600 p-4 rounded-lg">{{ error }}</div>

    <template v-else-if="po">
      <!-- Header -->
      <div class="bg-white rounded-lg shadow p-6 mb-6">
        <div class="flex justify-between items-start">
          <div>
            <h1 class="text-2xl font-bold text-gray-800">{{ po.po_number }}</h1>
            <p class="text-gray-500 mt-1">{{ po.supplier?.name }}</p>
          </div>
          <span :class="statusBadge(po.status)" class="px-3 py-1 text-sm font-medium rounded-full">{{ formatLabel(po.status) }}</span>
        </div>
        <div class="grid grid-cols-2 md:grid-cols-4 gap-4 mt-6">
          <div><label class="text-xs text-gray-500 uppercase">Order Date</label><p class="text-sm font-medium text-gray-800">{{ formatDate(po.order_date) }}</p></div>
          <div><label class="text-xs text-gray-500 uppercase">Expected Delivery</label><p class="text-sm font-medium text-gray-800">{{ formatDate(po.expected_delivery_date) || '-' }}</p></div>
          <div><label class="text-xs text-gray-500 uppercase">Created By</label><p class="text-sm font-medium text-gray-800">{{ po.creator?.name || '-' }}</p></div>
          <div><label class="text-xs text-gray-500 uppercase">Total Amount</label><p class="text-lg font-bold text-blue-600">{{ formatCurrency(po.total_amount) }}</p></div>
        </div>
        <div v-if="po.approved_by" class="mt-4 pt-4 border-t">
          <p class="text-sm text-gray-500">Approved by <span class="font-medium text-gray-800">{{ po.approver?.name }}</span> on {{ formatDate(po.approved_at) }}</p>
        </div>
        <div v-if="po.rejection_reason" class="mt-4 p-3 bg-red-50 rounded-lg">
          <p class="text-sm text-red-600"><strong>Rejection Reason:</strong> {{ po.rejection_reason }}</p>
        </div>

        <!-- Actions -->
        <!-- Approval chain (finance sign-off / multi-level procurement approval) -->
        <div v-if="approvalChain.length" class="mt-6 pt-4 border-t">
          <p class="text-xs font-semibold text-gray-500 uppercase tracking-wide mb-3">Approval Chain</p>
          <div class="flex flex-wrap gap-3">
            <div
              v-for="step in approvalChain"
              :key="step.level"
              class="flex items-center gap-2 px-3 py-2 rounded-lg border text-sm"
              :class="step.is_completed ? 'border-green-200 bg-green-50 text-green-800'
                : step.is_current ? 'border-amber-300 bg-amber-50 text-amber-800'
                : 'border-gray-200 bg-gray-50 text-gray-500'"
            >
              <span class="h-5 w-5 rounded-full flex items-center justify-center text-xs font-bold"
                :class="step.is_completed ? 'bg-green-600 text-white' : step.is_current ? 'bg-amber-500 text-white' : 'bg-gray-300 text-white'">
                {{ step.level }}
              </span>
              <span class="font-medium">{{ step.approver_name || 'Unassigned' }}</span>
              <span v-if="step.is_completed" class="text-xs">✓ Approved</span>
              <span v-else-if="step.is_current" class="text-xs">Awaiting</span>
            </div>
          </div>
        </div>

        <div class="flex space-x-3 mt-6 pt-4 border-t">
          <router-link v-if="po.status === 'draft'" :to="`/scm/purchase-orders/${po.id}/edit`" class="px-4 py-2 bg-gray-600 text-white rounded-lg hover:bg-gray-700 text-sm">Edit</router-link>
          <button v-if="po.status === 'draft'" @click="submitPO" :disabled="actionLoading" class="px-4 py-2 bg-blue-600 text-white rounded-lg hover:bg-blue-700 disabled:opacity-50 text-sm">Submit</button>
          <button v-if="po.status === 'submitted' && canApprove" @click="showApproveConfirm = true" :disabled="actionLoading" class="px-4 py-2 bg-green-600 text-white rounded-lg hover:bg-green-700 disabled:opacity-50 text-sm">Approve</button>
          <button v-if="po.status === 'submitted' && canApprove" @click="rejectPO" :disabled="actionLoading" class="px-4 py-2 bg-red-600 text-white rounded-lg hover:bg-red-700 disabled:opacity-50 text-sm">Reject</button>
        </div>
      </div>

      <!-- Items -->
      <div class="bg-white rounded-lg shadow p-6 mb-6">
        <h2 class="text-lg font-semibold text-gray-800 mb-4">Items</h2>
        <table class="min-w-full divide-y divide-gray-200">
          <thead class="bg-gray-50">
            <tr>
              <th class="px-4 py-2 text-left text-xs font-medium text-gray-500 uppercase">Product</th>
              <th class="px-4 py-2 text-left text-xs font-medium text-gray-500 uppercase">Ordered</th>
              <th class="px-4 py-2 text-left text-xs font-medium text-gray-500 uppercase">Received</th>
              <th class="px-4 py-2 text-left text-xs font-medium text-gray-500 uppercase">Remaining</th>
              <th class="px-4 py-2 text-left text-xs font-medium text-gray-500 uppercase">Unit Cost</th>
              <th class="px-4 py-2 text-left text-xs font-medium text-gray-500 uppercase">Total</th>
              <th v-if="canReceive" class="px-4 py-2 text-left text-xs font-medium text-gray-500 uppercase">Receive Qty</th>
              <th v-if="canReceive" class="px-4 py-2 text-left text-xs font-medium text-gray-500 uppercase">Reason (if partial)</th>
              <th v-if="!canReceive" class="px-4 py-2 text-left text-xs font-medium text-gray-500 uppercase">Remarks</th>
            </tr>
          </thead>
          <tbody class="divide-y divide-gray-200">
            <tr v-for="item in po.items" :key="item.id" :class="{ 'bg-green-50': item.quantity_received >= item.quantity_ordered }">
              <td class="px-4 py-2">
                <div class="text-sm font-medium text-gray-900">{{ item.product?.name || 'Product' }}</div>
                <div class="text-xs text-gray-500">{{ item.product?.sku || '' }}</div>
              </td>
              <td class="px-4 py-2 text-sm text-gray-900">{{ item.quantity_ordered }}</td>
              <td class="px-4 py-2 text-sm text-gray-900">{{ item.quantity_received }}</td>
              <td class="px-4 py-2 text-sm" :class="(item.quantity_ordered - item.quantity_received) > 0 ? 'text-orange-600 font-medium' : 'text-green-600'">
                {{ item.quantity_ordered - item.quantity_received }}
              </td>
              <td class="px-4 py-2 text-sm text-gray-500">{{ formatCurrency(item.unit_cost) }}</td>
              <td class="px-4 py-2 text-sm font-medium text-gray-900">{{ formatCurrency(item.total_cost) }}</td>
              <td v-if="canReceive" class="px-4 py-2">
                <input v-if="item.quantity_ordered - item.quantity_received > 0" v-model.number="receiveQty[item.id]" type="number" min="0"
                  :max="item.quantity_ordered - item.quantity_received" class="w-20 px-2 py-1 border border-gray-300 rounded text-sm" />
                <span v-else class="text-green-600 text-xs font-medium">Complete</span>
              </td>
              <td v-if="canReceive" class="px-4 py-2">
                <div v-if="item.quantity_ordered - item.quantity_received > 0 && receiveQty[item.id] < (item.quantity_ordered - item.quantity_received)" class="space-y-1">
                  <select v-model="receiveReasons[item.id]" class="w-36 px-2 py-1 border border-gray-300 rounded text-xs">
                    <option value="">Select reason</option>
                    <option value="short_delivery">Short Delivery</option>
                    <option value="damaged">Damaged</option>
                    <option value="expired">Expired</option>
                    <option value="defective">Defective</option>
                    <option value="wrong_item">Wrong Item</option>
                    <option value="other">Other</option>
                  </select>
                  <input v-if="receiveReasons[item.id] === 'other'" v-model="receiveOtherReasons[item.id]" type="text" placeholder="Specify reason..." class="w-36 px-2 py-1 border border-gray-300 rounded text-xs" />
                </div>
              </td>
              <td v-if="!canReceive" class="px-4 py-2 text-xs text-gray-500">
                <span v-if="item.discrepancy_reason" class="inline-flex items-center px-2 py-0.5 rounded-full text-xs font-medium bg-amber-100 text-amber-800">
                  {{ formatReason(item.discrepancy_reason) }}
                </span>
              </td>
            </tr>
          </tbody>
        </table>

        <!-- Receive Button -->
        <div v-if="canReceive" class="flex justify-end mt-4 pt-4 border-t">
          <button @click="receiveStock" :disabled="actionLoading" class="px-4 py-2 bg-emerald-600 text-white rounded-lg hover:bg-emerald-700 disabled:opacity-50 text-sm">
            {{ actionLoading ? 'Receiving...' : 'Receive Selected Items' }}
          </button>
        </div>
      </div>

      <!-- Totals -->
      <div class="bg-white rounded-lg shadow p-6">
        <div class="grid grid-cols-4 gap-4">
          <div><label class="text-xs text-gray-500">Subtotal</label><p class="font-medium">{{ formatCurrency(po.subtotal) }}</p></div>
          <div>
            <label class="text-xs text-gray-500">{{ po.tax_type === 'vat_12' ? 'VAT (12%)' : 'Tax (Non-VAT)' }}</label>
            <p class="font-medium">{{ formatCurrency(po.tax_amount) }}</p>
          </div>
          <div><label class="text-xs text-gray-500">Shipping</label><p class="font-medium">{{ formatCurrency(po.shipping_cost) }}</p></div>
          <div><label class="text-xs text-gray-500">Total</label><p class="text-lg font-bold text-blue-600">{{ formatCurrency(po.total_amount) }}</p></div>
        </div>
      </div>
    </template>

    <!-- Approve Confirmation Modal -->
    <div v-if="showApproveConfirm" class="fixed inset-0 z-50 flex items-center justify-center">
      <div class="absolute inset-0 bg-black/50" @click="showApproveConfirm = false"></div>
      <div class="relative bg-white rounded-xl p-6 w-full max-w-sm shadow-xl">
        <p class="text-gray-800 mb-4">Approve this purchase order?</p>
        <div class="flex justify-end gap-3">
          <button @click="showApproveConfirm = false" class="px-4 py-2 text-gray-700 hover:bg-gray-100 rounded-lg">Cancel</button>
          <button @click="approvePO" class="px-4 py-2 bg-green-600 text-white rounded-lg hover:bg-green-700">Approve</button>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, reactive, computed, onMounted } from 'vue'
import { useRoute } from 'vue-router'
import { useAuthStore } from '@/stores/auth'
import { scmService } from '@/services/scm'
import { useToast } from '@/composables/useToast'

const route = useRoute()
const auth = useAuthStore()
const toast = useToast()
const loading = ref(true)
const actionLoading = ref(false)
const showApproveConfirm = ref(false)
const error = ref(null)
const po = ref(null)
const receiveQty = reactive({})
const receiveReasons = reactive({})
const receiveOtherReasons = reactive({})

// The backend also enforces the approval chain; when one is configured only the
// approver for the current level may act.
const canApprove = computed(() => {
  const hasPermission = auth.bypassesRbac || auth.hasPermission('approve_scm_purchase_orders')
  if (!hasPermission) return false
  if (po.value?.can_current_user_approve === undefined) return true
  return po.value.can_current_user_approve
})

const approvalChain = computed(() => po.value?.approval_chain || [])
const canReceive = computed(() => po.value && ['approved', 'partially_received'].includes(po.value.status) && (auth.bypassesRbac || auth.hasPermission('receive_scm_stock')))

const loadPO = async () => {
  loading.value = true
  error.value = null
  try {
    const response = await scmService.getPurchaseOrder(route.params.id)
    po.value = response.data
    // Pre-fill receive quantities with remaining
    po.value.items?.forEach(item => {
      const remaining = item.quantity_ordered - item.quantity_received
      receiveQty[item.id] = remaining > 0 ? remaining : 0
    })
  } catch (err) { error.value = err.response?.data?.message || 'Failed to load' } finally { loading.value = false }
}

const submitPO = async () => {
  actionLoading.value = true
  try { await scmService.submitPurchaseOrder(po.value.id); await loadPO() } catch (err) { toast.error(err.response?.data?.message || 'Failed') } finally { actionLoading.value = false }
}

const approvePO = async () => {
  showApproveConfirm.value = false
  actionLoading.value = true
  try { await scmService.approvePurchaseOrder(po.value.id); await loadPO() } catch (err) { toast.error(err.response?.data?.message || 'Failed') } finally { actionLoading.value = false }
}

const rejectPO = async () => {
  const reason = prompt('Enter rejection reason:')
  if (!reason) return
  actionLoading.value = true
  try { await scmService.rejectPurchaseOrder(po.value.id, reason); await loadPO() } catch (err) { toast.error(err.response?.data?.message || 'Failed') } finally { actionLoading.value = false }
}

const receiveStock = async () => {
  const items = Object.entries(receiveQty)
    .filter(([, qty]) => qty > 0)
    .map(([itemId, qty]) => {
      const item = { item_id: parseInt(itemId), quantity_received: qty }
      if (receiveReasons[itemId]) {
        item.discrepancy_reason = receiveReasons[itemId] === 'other' && receiveOtherReasons[itemId]
          ? receiveOtherReasons[itemId]
          : receiveReasons[itemId]
      }
      return item
    })
  if (items.length === 0) { toast.warning('No items to receive.'); return }
  actionLoading.value = true
  try { await scmService.receivePurchaseOrder(po.value.id, items); await loadPO() } catch (err) { toast.error(err.response?.data?.message || 'Failed') } finally { actionLoading.value = false }
}

const formatReason = (reason) => {
  if (!reason) return ''
  return reason.replace(/_/g, ' ').replace(/\b\w/g, l => l.toUpperCase())
}

const statusBadge = (s) => ({ draft: 'bg-gray-100 text-gray-800', submitted: 'bg-blue-100 text-blue-800', approved: 'bg-green-100 text-green-800', partially_received: 'bg-yellow-100 text-yellow-800', received: 'bg-emerald-100 text-emerald-800', cancelled: 'bg-red-100 text-red-800' }[s] || 'bg-gray-100 text-gray-800')
const formatLabel = (val) => val?.replace(/_/g, ' ').replace(/\b\w/g, l => l.toUpperCase()) || '-'
const formatDate = (d) => d ? new Date(d).toLocaleDateString('en-US', { month: 'short', day: 'numeric', year: 'numeric' }) : ''
const formatCurrency = (v) => new Intl.NumberFormat('en-PH', { style: 'currency', currency: 'PHP' }).format(parseFloat(v) || 0)

onMounted(loadPO)
</script>
