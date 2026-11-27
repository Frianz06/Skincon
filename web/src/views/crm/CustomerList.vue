<template>
  <div class="p-6">
    <div class="flex justify-between items-center mb-6">
      <div>
        <h1 class="text-2xl font-bold text-gray-800">Customers</h1>
        <p class="text-gray-500 mt-1">Manage your customer relationships</p>
      </div>
      <router-link v-if="canManage" to="/crm/customers/new"
        class="bg-blue-600 text-white px-4 py-2 rounded-lg hover:bg-blue-700 transition-colors">
        + Add Customer
      </router-link>
    </div>

    <!-- Filters -->
    <div class="bg-white rounded-lg shadow p-4 mb-6">
      <div class="flex flex-wrap gap-4">
        <input v-model="filters.search" @input="debouncedSearch" type="text" placeholder="Search name, email, phone..."
          class="flex-1 min-w-[200px] px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent" />
        <select v-model="filters.status" @change="resetAndLoad" class="px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500">
          <option value="">All Status</option>
          <option value="active">Active</option>
          <option value="inactive">Inactive</option>
          <option value="churned">Churned</option>
        </select>
        <select v-model="filters.segment" @change="resetAndLoad" class="px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500">
          <option value="">All Segments</option>
          <option value="new">New</option>
          <option value="regular">Regular</option>
          <option value="loyal">Loyal</option>
          <option value="vip">VIP</option>
        </select>
        <select v-model="filters.source" @change="resetAndLoad" class="px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500">
          <option value="">All Sources</option>
          <option value="walk_in">Walk In</option>
          <option value="online">Online</option>
          <option value="referral">Referral</option>
          <option value="social_media">Social Media</option>
          <option value="imported">Imported</option>
          <option value="other">Other</option>
        </select>
        <select v-if="tags.length > 0" v-model="filters.tag_id" @change="resetAndLoad" class="px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500">
          <option value="">All Tags</option>
          <option v-for="tag in tags" :key="tag.id" :value="tag.id">{{ tag.name }}</option>
        </select>
      </div>
    </div>

    <!-- Loading -->
    <div v-if="loading" class="flex justify-center py-12">
      <div class="animate-spin h-8 w-8 border-4 border-blue-500 rounded-full border-t-transparent"></div>
    </div>

    <!-- Empty -->
    <div v-else-if="customers.length === 0" class="bg-white rounded-lg shadow p-12 text-center">
      <svg class="mx-auto h-12 w-12 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17 20h5v-2a3 3 0 00-5.356-1.857M17 20H7m10 0v-2c0-.656-.126-1.283-.356-1.857M7 20H2v-2a3 3 0 015.356-1.857M7 20v-2c0-.656.126-1.283.356-1.857m0 0a5.002 5.002 0 019.288 0M15 7a3 3 0 11-6 0 3 3 0 016 0z" />
      </svg>
      <h3 class="mt-2 text-sm font-medium text-gray-900">No customers found</h3>
      <p class="mt-1 text-sm text-gray-500">Get started by adding a customer or importing patients.</p>
    </div>

    <!-- Table -->
    <div v-else class="bg-white rounded-lg shadow overflow-hidden">
      <table class="min-w-full divide-y divide-gray-200">
        <thead class="bg-gray-50">
          <tr>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Customer</th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Contact</th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Segment</th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Source</th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Lifetime Value</th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Status</th>
            <th class="px-6 py-3 text-right text-xs font-medium text-gray-500 uppercase tracking-wider">Actions</th>
          </tr>
        </thead>
        <tbody class="bg-white divide-y divide-gray-200">
          <tr v-for="customer in customers" :key="customer.id" class="hover:bg-gray-50">
            <td class="px-6 py-4 whitespace-nowrap">
              <div class="flex items-center">
                <div class="h-10 w-10 flex-shrink-0 bg-blue-100 rounded-full flex items-center justify-center">
                  <span class="text-blue-600 font-medium text-sm">{{ getInitials(customer) }}</span>
                </div>
                <div class="ml-4">
                  <div class="text-sm font-medium text-gray-900">{{ customer.first_name }} {{ customer.last_name || '' }}</div>
                  <div v-if="customer.tags && customer.tags.length" class="flex flex-wrap gap-1 mt-0.5">
                    <span v-for="tag in customer.tags" :key="tag.id" class="px-1.5 py-0.5 text-xs rounded"
                      :style="{ backgroundColor: (tag.color || '#e5e7eb') + '20', color: tag.color || '#6b7280' }">
                      {{ tag.name }}
                    </span>
                  </div>
                </div>
              </div>
            </td>
            <td class="px-6 py-4 whitespace-nowrap">
              <div class="text-sm text-gray-900">{{ customer.email || '-' }}</div>
              <div class="text-sm text-gray-500">{{ customer.phone || '' }}</div>
            </td>
            <td class="px-6 py-4 whitespace-nowrap">
              <span :class="segmentBadgeClass(customer.segment)" class="px-2 py-1 text-xs font-medium rounded-full">
                {{ formatLabel(customer.segment) }}
              </span>
            </td>
            <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-500">{{ formatLabel(customer.source) }}</td>
            <td class="px-6 py-4 whitespace-nowrap text-sm font-medium text-gray-900">{{ formatCurrency(customer.lifetime_value) }}</td>
            <td class="px-6 py-4 whitespace-nowrap">
              <span :class="statusBadgeClass(customer.status)" class="px-2 py-1 text-xs font-medium rounded-full">
                {{ formatLabel(customer.status) }}
              </span>
            </td>
            <td class="px-6 py-4 whitespace-nowrap text-right text-sm">
              <router-link :to="`/crm/customers/${customer.id}`" class="text-blue-600 hover:text-blue-800 mr-3">View</router-link>
              <router-link v-if="canManage" :to="`/crm/customers/${customer.id}/edit`" class="text-green-600 hover:text-green-800 mr-3">Edit</router-link>
              <button v-if="canManage" @click="confirmDeleteCustomer(customer)" class="text-red-600 hover:text-red-800">Delete</button>
            </td>
          </tr>
        </tbody>
      </table>

      <!-- Pagination -->
      <div v-if="meta.last_page > 1" class="bg-white px-4 py-3 flex items-center justify-between border-t border-gray-200">
        <div class="text-sm text-gray-500">
          Showing {{ (meta.current_page - 1) * meta.per_page + 1 }}
          to {{ Math.min(meta.current_page * meta.per_page, meta.total) }}
          of {{ meta.total }}
        </div>
        <div class="flex space-x-2">
          <button @click="changePage(meta.current_page - 1)" :disabled="meta.current_page <= 1"
            class="px-3 py-1 border rounded text-sm disabled:opacity-50 hover:bg-gray-50">Previous</button>
          <button @click="changePage(meta.current_page + 1)" :disabled="meta.current_page >= meta.last_page"
            class="px-3 py-1 border rounded text-sm disabled:opacity-50 hover:bg-gray-50">Next</button>
        </div>
      </div>
    </div>

    <!-- Delete Confirmation Modal -->
    <div v-if="showDeleteConfirm" class="fixed inset-0 z-50 flex items-center justify-center">
      <div class="absolute inset-0 bg-black/50" @click="showDeleteConfirm = false"></div>
      <div class="relative bg-white rounded-xl p-6 w-full max-w-sm shadow-xl">
        <p class="text-gray-800 mb-4">Delete {{ customerToDelete?.first_name }} {{ customerToDelete?.last_name || '' }}?</p>
        <div class="flex justify-end gap-3">
          <button @click="showDeleteConfirm = false" class="px-4 py-2 text-gray-700 hover:bg-gray-100 rounded-lg">Cancel</button>
          <button @click="deleteCustomer" class="px-4 py-2 bg-red-600 text-white rounded-lg hover:bg-red-700">Delete</button>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, reactive, computed, onMounted } from 'vue'
import { useAuthStore } from '@/stores/auth'
import { crmService } from '@/services/crm'
import { useToast } from '@/composables/useToast'

const auth = useAuthStore()
const toast = useToast()
const loading = ref(true)
const customers = ref([])
const tags = ref([])
const meta = ref({})
const filters = reactive({ search: '', status: '', segment: '', source: '', tag_id: '', page: 1 })

const canManage = computed(() => auth.bypassesRbac || auth.hasPermission('manage_crm_customers'))

let searchTimeout = null
const debouncedSearch = () => {
  clearTimeout(searchTimeout)
  searchTimeout = setTimeout(() => { filters.page = 1; loadData() }, 300)
}
const resetAndLoad = () => { filters.page = 1; loadData() }
const changePage = (page) => { filters.page = page; loadData() }

const loadData = async () => {
  loading.value = true
  try {
    const params = { page: filters.page, per_page: 15 }
    if (filters.search) params.search = filters.search
    if (filters.status) params.status = filters.status
    if (filters.segment) params.segment = filters.segment
    if (filters.source) params.source = filters.source
    if (filters.tag_id) params.tag_id = filters.tag_id

    const response = await crmService.getCustomers(params)
    customers.value = response.data || []
    meta.value = response.meta || {}
  } catch (err) {
    console.error('Failed to load customers:', err)
  } finally {
    loading.value = false
  }
}

const loadTags = async () => {
  try {
    const response = await crmService.getTags()
    tags.value = response.data || []
  } catch (err) {
    console.error('Failed to load tags:', err)
  }
}

const customerToDelete = ref(null)
const showDeleteConfirm = ref(false)

const confirmDeleteCustomer = (customer) => {
  customerToDelete.value = customer
  showDeleteConfirm.value = true
}

const deleteCustomer = async () => {
  const customer = customerToDelete.value
  showDeleteConfirm.value = false
  try {
    await crmService.deleteCustomer(customer.id)
    await loadData()
  } catch (err) {
    toast.error(err.response?.data?.message || 'Failed to delete')
  }
}

const getInitials = (customer) => {
  const first = customer.first_name?.[0] || ''
  const last = customer.last_name?.[0] || ''
  return (first + last).toUpperCase() || '?'
}

const segmentBadgeClass = (segment) => ({
  new: 'bg-blue-100 text-blue-800',
  regular: 'bg-gray-100 text-gray-800',
  loyal: 'bg-green-100 text-green-800',
  vip: 'bg-yellow-100 text-yellow-800',
}[segment] || 'bg-gray-100 text-gray-800')

const statusBadgeClass = (status) => ({
  active: 'bg-green-100 text-green-800',
  inactive: 'bg-gray-100 text-gray-800',
  churned: 'bg-red-100 text-red-800',
}[status] || 'bg-gray-100 text-gray-800')

const formatLabel = (val) => val?.replace(/_/g, ' ').replace(/\b\w/g, l => l.toUpperCase()) || '-'
const formatCurrency = (value) => {
  const num = parseFloat(value) || 0
  return new Intl.NumberFormat('en-PH', { style: 'currency', currency: 'PHP' }).format(num)
}

onMounted(() => { loadData(); loadTags() })
</script>
