<template>
  <div class="p-6">
    <div class="flex justify-between items-center mb-6">
      <div>
        <h1 class="text-2xl font-bold text-gray-800">Suppliers</h1>
        <p class="text-gray-500 mt-1">Manage your product suppliers</p>
      </div>
      <button v-if="canManage" @click="openModal()" class="bg-blue-600 text-white px-4 py-2 rounded-lg hover:bg-blue-700 transition-colors">+ Add Supplier</button>
    </div>

    <!-- Filters -->
    <div class="bg-white rounded-lg shadow p-4 mb-6">
      <div class="flex flex-wrap gap-4">
        <input v-model="filters.search" @input="debouncedSearch" type="text" placeholder="Search suppliers..."
          class="flex-1 min-w-[200px] px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent" />
        <select v-model="filters.is_active" @change="resetAndLoad" class="px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500">
          <option value="">All Status</option>
          <option value="1">Active</option>
          <option value="0">Inactive</option>
        </select>
      </div>
    </div>

    <div v-if="loading" class="flex justify-center py-12">
      <div class="animate-spin h-8 w-8 border-4 border-blue-500 rounded-full border-t-transparent"></div>
    </div>

    <div v-else-if="suppliers.length === 0" class="bg-white rounded-lg shadow p-12 text-center">
      <h3 class="mt-2 text-sm font-medium text-gray-900">No suppliers found</h3>
      <p class="mt-1 text-sm text-gray-500">Add your first supplier to get started.</p>
    </div>

    <div v-else class="bg-white rounded-lg shadow overflow-hidden">
      <table class="min-w-full divide-y divide-gray-200">
        <thead class="bg-gray-50">
          <tr>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Supplier</th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Contact</th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Payment Terms</th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Lead Time</th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Status</th>
            <th class="px-6 py-3 text-right text-xs font-medium text-gray-500 uppercase tracking-wider">Actions</th>
          </tr>
        </thead>
        <tbody class="bg-white divide-y divide-gray-200">
          <tr v-for="supplier in suppliers" :key="supplier.id" class="hover:bg-gray-50">
            <td class="px-6 py-4 whitespace-nowrap">
              <div class="text-sm font-medium text-gray-900">{{ supplier.name }}</div>
              <div class="text-xs text-gray-500">{{ supplier.code }}</div>
            </td>
            <td class="px-6 py-4 whitespace-nowrap">
              <div class="text-sm text-gray-900">{{ supplier.contact_person || '-' }}</div>
              <div class="text-xs text-gray-500">{{ supplier.email || '' }} {{ supplier.phone ? `| ${supplier.phone}` : '' }}</div>
            </td>
            <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-500">{{ supplier.payment_terms || '-' }}</td>
            <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-500">{{ supplier.lead_time_days ? `${supplier.lead_time_days} days` : '-' }}</td>
            <td class="px-6 py-4 whitespace-nowrap">
              <span :class="supplier.is_active ? 'bg-green-100 text-green-800' : 'bg-gray-100 text-gray-800'" class="px-2 py-1 text-xs font-medium rounded-full">
                {{ supplier.is_active ? 'Active' : 'Inactive' }}
              </span>
            </td>
            <td class="px-6 py-4 whitespace-nowrap text-right text-sm">
              <router-link :to="`/scm/suppliers/${supplier.id}`" class="text-blue-600 hover:text-blue-800 mr-3">View</router-link>
              <button v-if="canManage" @click="openModal(supplier)" class="text-green-600 hover:text-green-800 mr-3">Edit</button>
              <button v-if="canManage" @click="confirmDeleteSupplier(supplier)" class="text-red-600 hover:text-red-800">Delete</button>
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

    <!-- Modal -->
    <div v-if="showModal" class="fixed inset-0 z-50 overflow-y-auto">
      <div class="fixed inset-0 bg-black/50 backdrop-blur-sm" @click="showModal = false"></div>
      <div class="relative min-h-screen flex items-center justify-center p-4">
      <div class="relative bg-white rounded-lg shadow-xl p-6 w-full max-w-lg">
        <div class="flex justify-between items-center mb-4">
          <h2 class="text-lg font-semibold text-gray-800">{{ editingSupplier ? 'Edit Supplier' : 'Add Supplier' }}</h2>
          <button @click="showModal = false" class="text-gray-400 hover:text-gray-600">
            <svg class="h-6 w-6" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12" /></svg>
          </button>
        </div>
        <div class="space-y-4">
          <div class="grid grid-cols-2 gap-4">
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-1">Name *</label>
              <input v-model="form.name" type="text" class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500" />
            </div>
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-1">Contact Person</label>
              <input v-model="form.contact_person" type="text" class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500" />
            </div>
          </div>
          <div class="grid grid-cols-2 gap-4">
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-1">Email</label>
              <input v-model="form.email" type="email" class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500" />
            </div>
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-1">Phone</label>
              <input v-model="form.phone" type="text" class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500" />
            </div>
          </div>
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Address</label>
            <textarea v-model="form.address" rows="2" class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500"></textarea>
          </div>
          <div class="grid grid-cols-2 gap-4">
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-1">Payment Terms</label>
              <input v-model="form.payment_terms" type="text" placeholder="e.g., Net 30" class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500" />
            </div>
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-1">Lead Time (days)</label>
              <input v-model="form.lead_time_days" type="number" min="0" class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500" />
            </div>
          </div>
          <div>
            <label class="flex items-center space-x-2">
              <input v-model="form.is_vat_registered" type="checkbox" class="rounded border-gray-300 text-blue-600 focus:ring-blue-500" />
              <span class="text-sm font-medium text-gray-700">VAT-registered supplier</span>
            </label>
            <p class="text-xs text-gray-500 mt-1 ml-6">New purchase orders for this supplier will default to VAT (12%).</p>
          </div>
        </div>
        <div class="flex justify-end space-x-3 mt-6">
          <button @click="showModal = false" class="px-4 py-2 text-gray-600 border border-gray-300 rounded-lg hover:bg-gray-50">Cancel</button>
          <button @click="saveSupplier" :disabled="saving" class="px-4 py-2 bg-blue-600 text-white rounded-lg hover:bg-blue-700 disabled:opacity-50">
            {{ saving ? 'Saving...' : 'Save' }}
          </button>
        </div>
      </div>
      </div>
    </div>

    <!-- Delete Confirmation Modal -->
    <div v-if="showDeleteConfirm" class="fixed inset-0 z-50 flex items-center justify-center">
      <div class="absolute inset-0 bg-black/50" @click="showDeleteConfirm = false"></div>
      <div class="relative bg-white rounded-xl p-6 w-full max-w-sm shadow-xl">
        <p class="text-gray-800 mb-4">Delete supplier "{{ supplierToDelete?.name }}"?</p>
        <div class="flex justify-end gap-3">
          <button @click="showDeleteConfirm = false" class="px-4 py-2 text-gray-700 hover:bg-gray-100 rounded-lg">Cancel</button>
          <button @click="deleteSupplier" class="px-4 py-2 bg-red-600 text-white rounded-lg hover:bg-red-700">Delete</button>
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
const supplierToDelete = ref(null)
const showDeleteConfirm = ref(false)
const saving = ref(false)
const suppliers = ref([])
const meta = ref({})
const filters = reactive({ search: '', is_active: '', page: 1 })
const showModal = ref(false)
const editingSupplier = ref(null)
const form = reactive({ name: '', contact_person: '', email: '', phone: '', address: '', payment_terms: '', lead_time_days: '', is_vat_registered: false })

const canManage = computed(() => auth.bypassesRbac || auth.hasPermission('manage_scm_suppliers'))

let searchTimeout = null
const debouncedSearch = () => { clearTimeout(searchTimeout); searchTimeout = setTimeout(() => { filters.page = 1; loadData() }, 300) }
const resetAndLoad = () => { filters.page = 1; loadData() }
const changePage = (page) => { filters.page = page; loadData() }

const loadData = async () => {
  loading.value = true
  try {
    const params = { page: filters.page, per_page: 15 }
    if (filters.search) params.search = filters.search
    if (filters.is_active !== '') params.is_active = filters.is_active
    const response = await scmService.getSuppliers(params)
    suppliers.value = response.data || []
    meta.value = response.meta || {}
  } catch (err) { console.error('Failed:', err) } finally { loading.value = false }
}

const openModal = (supplier = null) => {
  editingSupplier.value = supplier
  if (supplier) {
    Object.assign(form, { name: supplier.name, contact_person: supplier.contact_person || '', email: supplier.email || '', phone: supplier.phone || '', address: supplier.address || '', payment_terms: supplier.payment_terms || '', lead_time_days: supplier.lead_time_days || '', is_vat_registered: !!supplier.is_vat_registered })
  } else {
    Object.assign(form, { name: '', contact_person: '', email: '', phone: '', address: '', payment_terms: '', lead_time_days: '', is_vat_registered: false })
  }
  showModal.value = true
}

const saveSupplier = async () => {
  if (!form.name?.trim()) return
  saving.value = true
  try {
    if (editingSupplier.value) {
      await scmService.updateSupplier(editingSupplier.value.id, form)
    } else {
      await scmService.createSupplier(form)
    }
    showModal.value = false
    await loadData()
  } catch (err) { toast.error(err.response?.data?.message || 'Failed to save') } finally { saving.value = false }
}

const confirmDeleteSupplier = (supplier) => {
  supplierToDelete.value = supplier
  showDeleteConfirm.value = true
}

const deleteSupplier = async () => {
  const supplier = supplierToDelete.value
  showDeleteConfirm.value = false
  try { await scmService.deleteSupplier(supplier.id); await loadData() } catch (err) { toast.error(err.response?.data?.message || 'Failed to delete') }
}

onMounted(loadData)
</script>
