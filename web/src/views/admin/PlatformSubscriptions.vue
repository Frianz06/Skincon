<template>
  <div>
    <!-- Header -->
    <div class="flex flex-col sm:flex-row sm:items-center sm:justify-between mb-6">
      <div>
        <h1 class="text-2xl font-bold text-gray-900">Tenant Subscriptions</h1>
        <p class="mt-1 text-sm text-gray-500">View and manage all tenant subscription plans</p>
      </div>
    </div>

    <!-- Filters -->
    <div class="bg-white border border-gray-200 rounded-xl shadow-sm p-4 mb-6 flex flex-wrap gap-3">
      <select v-model="filters.status" @change="fetchSubscriptions" class="px-3 py-2 border border-gray-300 rounded-lg text-sm">
        <option value="">All Status</option>
        <option value="active">Active</option>
        <option value="expired">Expired</option>
        <option value="cancelled">Cancelled</option>
      </select>
      <select v-model="filters.plan" @change="fetchSubscriptions" class="px-3 py-2 border border-gray-300 rounded-lg text-sm">
        <option value="">All Plans</option>
        <option value="basic">Basic</option>
        <option value="premium">Premium</option>
        <option value="enterprise">Enterprise</option>
      </select>
    </div>

    <!-- Loading -->
    <div v-if="loading" class="flex items-center justify-center py-12">
      <div class="animate-spin h-8 w-8 border-4 border-blue-500 rounded-full border-t-transparent"></div>
    </div>

    <!-- Table -->
    <div v-else class="bg-white border border-gray-200 rounded-xl shadow-sm overflow-hidden">
      <div class="overflow-x-auto">
        <table class="w-full">
          <thead class="bg-gray-50">
            <tr>
              <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Tenant</th>
              <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Plan</th>
              <th class="px-6 py-3 text-right text-xs font-medium text-gray-500 uppercase">Price</th>
              <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Status</th>
              <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Started</th>
              <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Expires</th>
              <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Auto-Renew</th>
            </tr>
          </thead>
          <tbody class="divide-y divide-gray-200">
            <tr v-for="sub in subscriptions" :key="sub.id" class="hover:bg-gray-50">
              <td class="px-6 py-4 text-sm font-medium text-gray-900">{{ sub.tenant?.name || 'N/A' }}</td>
              <td class="px-6 py-4">
                <span :class="planClass(sub.plan)" class="inline-flex px-2 py-1 text-xs font-medium rounded-full capitalize">{{ sub.plan }}</span>
              </td>
              <td class="px-6 py-4 text-sm text-gray-900 text-right">{{ formatCurrency(sub.price_at_purchase) }}</td>
              <td class="px-6 py-4">
                <span :class="statusClass(sub.status)" class="inline-flex px-2 py-1 text-xs font-medium rounded-full capitalize">{{ sub.status }}</span>
              </td>
              <td class="px-6 py-4 text-sm text-gray-500">{{ formatDate(sub.starts_at) }}</td>
              <td class="px-6 py-4 text-sm text-gray-500">{{ formatDate(sub.ends_at) }}</td>
              <td class="px-6 py-4 text-sm text-gray-500">{{ sub.auto_renew ? 'Yes' : 'No' }}</td>
            </tr>
            <tr v-if="!subscriptions.length">
              <td colspan="7" class="px-6 py-8 text-center text-sm text-gray-500">No subscriptions found</td>
            </tr>
          </tbody>
        </table>
      </div>
      <!-- Pagination -->
      <div v-if="meta.last_page > 1" class="px-6 py-3 border-t border-gray-200 flex items-center justify-between">
        <p class="text-sm text-gray-500">Page {{ meta.current_page }} of {{ meta.last_page }}</p>
        <div class="flex gap-2">
          <button @click="changePage(meta.current_page - 1)" :disabled="meta.current_page === 1" class="px-3 py-1.5 text-sm border border-gray-300 rounded-lg disabled:opacity-50">Previous</button>
          <button @click="changePage(meta.current_page + 1)" :disabled="meta.current_page === meta.last_page" class="px-3 py-1.5 text-sm border border-gray-300 rounded-lg disabled:opacity-50">Next</button>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, reactive, onMounted } from 'vue'
import { platformFinanceService } from '@/services/platformFinance'

const loading = ref(true)
const subscriptions = ref([])
const meta = ref({})
const filters = reactive({ status: '', plan: '', page: 1 })

const fetchSubscriptions = async () => {
  loading.value = true
  try {
    const params = { ...filters, per_page: 15 }
    Object.keys(params).forEach(k => { if (!params[k]) delete params[k] })
    const res = await platformFinanceService.getSubscriptions(params)
    if (res.success) {
      subscriptions.value = res.data
      meta.value = res.meta || {}
    }
  } catch (e) {
    console.error(e)
  } finally {
    loading.value = false
  }
}

const changePage = (page) => {
  filters.page = page
  fetchSubscriptions()
}

const formatCurrency = (val) => new Intl.NumberFormat('en-PH', { style: 'currency', currency: 'PHP' }).format(parseFloat(val) || 0)
const formatDate = (d) => d ? new Date(d).toLocaleDateString('en-PH', { month: 'short', day: 'numeric', year: 'numeric' }) : ''

const planClass = (plan) => ({
  'bg-gray-100 text-gray-800': plan === 'basic',
  'bg-purple-100 text-purple-800': plan === 'premium',
  'bg-indigo-100 text-indigo-800': plan === 'enterprise',
})

const statusClass = (status) => ({
  'bg-green-100 text-green-800': status === 'active',
  'bg-red-100 text-red-800': status === 'expired',
  'bg-gray-100 text-gray-800': status === 'cancelled',
})

onMounted(fetchSubscriptions)
</script>
