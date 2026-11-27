<template>
  <div class="p-6">
    <!-- Header -->
    <div class="flex justify-between items-center mb-6">
      <div>
        <h1 class="text-2xl font-bold text-gray-800">Salary Components</h1>
        <p class="text-gray-500 mt-1">Configure earnings and deductions</p>
      </div>
      <button
        v-if="canManage"
        @click="openCreateModal"
        class="bg-blue-600 text-white px-4 py-2 rounded-lg hover:bg-blue-700 transition-colors"
      >
        + Add Component
      </button>
    </div>

    <!-- Filters -->
    <div class="bg-white rounded-lg shadow p-4 mb-6">
      <div class="flex flex-wrap gap-4">
        <select v-model="filters.type" @change="loadData" class="px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500">
          <option value="">All Types</option>
          <option value="earning">Earnings</option>
          <option value="deduction">Deductions</option>
        </select>
        <select v-model="filters.is_mandatory" @change="loadData" class="px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500">
          <option value="">All</option>
          <option value="1">Mandatory</option>
          <option value="0">Optional</option>
        </select>
        <select v-model="filters.is_active" @change="loadData" class="px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500">
          <option value="">All Status</option>
          <option value="1">Active</option>
          <option value="0">Inactive</option>
        </select>
      </div>
    </div>

    <!-- Loading -->
    <div v-if="loading" class="flex justify-center py-12">
      <div class="animate-spin h-8 w-8 border-4 border-blue-500 rounded-full border-t-transparent"></div>
    </div>

    <!-- Empty State -->
    <div v-else-if="components.length === 0" class="bg-white rounded-lg shadow p-12 text-center">
      <h3 class="text-sm font-medium text-gray-900">No salary components found</h3>
      <p class="mt-1 text-sm text-gray-500">Add components to configure payroll computation.</p>
    </div>

    <!-- Table -->
    <div v-else class="bg-white rounded-lg shadow overflow-hidden">
      <table class="min-w-full divide-y divide-gray-200">
        <thead class="bg-gray-50">
          <tr>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Name</th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Code</th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Type</th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Category</th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Computation</th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Frequency</th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Status</th>
            <th class="px-6 py-3 text-right text-xs font-medium text-gray-500 uppercase tracking-wider">Actions</th>
          </tr>
        </thead>
        <tbody class="bg-white divide-y divide-gray-200">
          <tr v-for="comp in components" :key="comp.id" class="hover:bg-gray-50">
            <td class="px-6 py-4 text-sm font-medium text-gray-900">{{ comp.name }}</td>
            <td class="px-6 py-4 text-sm text-gray-500">{{ comp.code }}</td>
            <td class="px-6 py-4">
              <span :class="comp.type === 'earning' ? 'bg-green-100 text-green-800' : 'bg-red-100 text-red-800'" class="px-2 py-1 text-xs font-medium rounded-full">
                {{ comp.type === 'earning' ? 'Earning' : 'Deduction' }}
              </span>
            </td>
            <td class="px-6 py-4 text-sm text-gray-500">{{ formatCategory(comp.category) }}</td>
            <td class="px-6 py-4 text-sm text-gray-500">
              <span v-if="comp.computation_type === 'fixed'">Fixed: {{ formatCurrency(comp.amount) }}</span>
              <span v-else-if="comp.computation_type === 'percentage'">{{ comp.percentage }}% of basic</span>
              <span v-else>{{ comp.computation_type }}</span>
            </td>
            <td class="px-6 py-4 text-xs text-gray-500">
              {{ formatFrequency(comp.apply_frequency) }}
            </td>
            <td class="px-6 py-4">
              <span :class="comp.is_active ? 'bg-green-100 text-green-800' : 'bg-gray-100 text-gray-800'" class="px-2 py-1 text-xs font-medium rounded-full">
                {{ comp.is_active ? 'Active' : 'Inactive' }}
              </span>
            </td>
            <td class="px-6 py-4 whitespace-nowrap text-right text-sm">
              <button v-if="canManage" @click="openEditModal(comp)" class="text-blue-600 hover:text-blue-800 mr-3">Edit</button>
              <button v-if="canManage" @click="openDeleteModal(comp)" class="text-red-600 hover:text-red-800">Delete</button>
            </td>
          </tr>
        </tbody>
      </table>
    </div>

    <!-- Create/Edit Modal -->
    <div v-if="showModal" class="fixed inset-0 z-50 flex items-center justify-center bg-black/50" @click.self="closeModal">
      <div class="bg-white rounded-lg shadow-xl w-full max-w-lg mx-4 max-h-[90vh] overflow-y-auto">
        <div class="px-6 py-4 border-b border-gray-200">
          <h3 class="text-lg font-semibold text-gray-800">{{ editing ? 'Edit Component' : 'Create Component' }}</h3>
        </div>
        <form @submit.prevent="save" class="p-6 space-y-4">
          <div class="grid grid-cols-2 gap-4">
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-1">Name *</label>
              <input v-model="form.name" type="text" required class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent" />
            </div>
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-1">Code *</label>
              <input v-model="form.code" type="text" required class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent" />
            </div>
          </div>
          <div class="grid grid-cols-2 gap-4">
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-1">Type *</label>
              <select v-model="form.type" required class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500">
                <option value="earning">Earning</option>
                <option value="deduction">Deduction</option>
              </select>
            </div>
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-1">Category *</label>
              <select v-model="form.category" required class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500">
                <option value="basic">Basic</option>
                <option value="allowance">Allowance</option>
                <option value="bonus">Bonus</option>
                <option value="overtime">Overtime</option>
                <option value="government">Government</option>
                <option value="tax">Tax</option>
                <option value="loan">Loan</option>
                <option value="other">Other</option>
              </select>
            </div>
          </div>
          <div class="grid grid-cols-2 gap-4">
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-1">Computation Type *</label>
              <select v-model="form.computation_type" required class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500">
                <option value="fixed">Fixed Amount</option>
                <option value="percentage">Percentage of Basic</option>
              </select>
            </div>
            <div v-if="form.computation_type === 'fixed'">
              <label class="block text-sm font-medium text-gray-700 mb-1">Amount *</label>
              <input v-model.number="form.amount" type="number" step="0.01" min="0" class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent" />
            </div>
            <div v-if="form.computation_type === 'percentage'">
              <label class="block text-sm font-medium text-gray-700 mb-1">Percentage *</label>
              <input v-model.number="form.percentage" type="number" step="0.01" min="0" max="100" class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent" />
            </div>
          </div>
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Description</label>
            <textarea v-model="form.description" rows="2" class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent"></textarea>
          </div>
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Apply Frequency</label>
            <select v-model="form.apply_frequency" class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent">
              <option value="every_run">Every Payroll Run</option>
              <option value="first_cutoff">1st Cutoff Only (1st-15th)</option>
              <option value="second_cutoff">2nd Cutoff Only (16th-End)</option>
              <option value="monthly">Once Per Month</option>
            </select>
            <p class="text-xs text-gray-400 mt-1">For gov't deductions (SSS, PhilHealth, Pag-IBIG), use "2nd Cutoff Only" so they're deducted once per month.</p>
          </div>
          <div class="flex flex-wrap gap-6">
            <label class="flex items-center">
              <input v-model="form.is_mandatory" type="checkbox" class="h-4 w-4 text-blue-600 border-gray-300 rounded" />
              <span class="ml-2 text-sm text-gray-700">Mandatory</span>
            </label>
            <label class="flex items-center">
              <input v-model="form.is_active" type="checkbox" class="h-4 w-4 text-blue-600 border-gray-300 rounded" />
              <span class="ml-2 text-sm text-gray-700">Active</span>
            </label>
          </div>
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Sort Order</label>
            <input v-model.number="form.sort_order" type="number" min="0" class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent" />
          </div>
          <div v-if="formError" class="text-red-600 text-sm">{{ formError }}</div>
          <div class="flex justify-end space-x-3 pt-4 border-t">
            <button type="button" @click="closeModal" class="px-4 py-2 text-gray-700 border border-gray-300 rounded-lg hover:bg-gray-50">Cancel</button>
            <button type="submit" :disabled="saving" class="px-4 py-2 bg-blue-600 text-white rounded-lg hover:bg-blue-700 disabled:opacity-50">
              {{ saving ? 'Saving...' : (editing ? 'Update' : 'Create') }}
            </button>
          </div>
        </form>
      </div>
    </div>

    <!-- Delete Confirmation -->
    <div v-if="showDeleteConfirm" class="fixed inset-0 z-50 flex items-center justify-center bg-black/50" @click.self="showDeleteConfirm = false">
      <div class="bg-white rounded-lg shadow-xl w-full max-w-md mx-4 p-6">
        <h3 class="text-lg font-semibold text-gray-800 mb-2">Delete Component</h3>
        <p class="text-gray-600 mb-6">Delete <strong>{{ deletingItem?.name }}</strong>?</p>
        <div v-if="deleteError" class="text-red-600 text-sm mb-4">{{ deleteError }}</div>
        <div class="flex justify-end space-x-3">
          <button @click="showDeleteConfirm = false" class="px-4 py-2 text-gray-700 border border-gray-300 rounded-lg hover:bg-gray-50">Cancel</button>
          <button @click="deleteItem" :disabled="deleting" class="px-4 py-2 bg-red-600 text-white rounded-lg hover:bg-red-700 disabled:opacity-50">
            {{ deleting ? 'Deleting...' : 'Delete' }}
          </button>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, reactive, computed, onMounted } from 'vue'
import { useAuthStore } from '@/stores/auth'
import hrService from '@/services/hr'

const auth = useAuthStore()

const loading = ref(true)
const components = ref([])
const filters = reactive({ type: '', is_mandatory: '', is_active: '' })

const showModal = ref(false)
const editing = ref(null)
const saving = ref(false)
const formError = ref('')
const form = reactive({
  name: '', code: '', type: 'earning', category: 'basic', computation_type: 'fixed',
  amount: 0, percentage: 0, description: '', apply_frequency: 'every_run', is_mandatory: false, is_active: true, sort_order: 0
})

const showDeleteConfirm = ref(false)
const deletingItem = ref(null)
const deleting = ref(false)
const deleteError = ref('')

const canManage = computed(() => auth.bypassesRbac || auth.hasPermission('manage_hr_salary_components'))

const loadData = async () => {
  loading.value = true
  try {
    const params = { per_page: 100 }
    if (filters.type) params.type = filters.type
    if (filters.is_mandatory !== '') params.is_mandatory = filters.is_mandatory
    if (filters.is_active !== '') params.is_active = filters.is_active
    const response = await hrService.getSalaryComponents(params)
    components.value = response.data || []
  } catch (err) {
    console.error('Failed to load salary components:', err)
  } finally {
    loading.value = false
  }
}

const formatCategory = (cat) => cat?.replace(/_/g, ' ').replace(/\b\w/g, l => l.toUpperCase()) || '—'
const formatCurrency = (amount) => amount ? `₱${Number(amount).toLocaleString('en-PH', { minimumFractionDigits: 2 })}` : '₱0.00'
const formatFrequency = (freq) => ({ every_run: 'Every Run', first_cutoff: '1st Cutoff', second_cutoff: '2nd Cutoff', monthly: 'Monthly' }[freq] || freq || 'Every Run')

const openCreateModal = () => {
  editing.value = null
  Object.assign(form, { name: '', code: '', type: 'earning', category: 'basic', computation_type: 'fixed', amount: 0, percentage: 0, description: '', is_mandatory: false, is_active: true, sort_order: 0 })
  formError.value = ''
  showModal.value = true
}

const openEditModal = (comp) => {
  editing.value = comp
  Object.assign(form, {
    name: comp.name, code: comp.code, type: comp.type, category: comp.category,
    computation_type: comp.computation_type, amount: comp.amount || 0, percentage: comp.percentage || 0,
    description: comp.description || '', apply_frequency: comp.apply_frequency || 'every_run', is_mandatory: !!comp.is_mandatory, is_active: !!comp.is_active,
    sort_order: comp.sort_order || 0,
  })
  formError.value = ''
  showModal.value = true
}

const closeModal = () => { showModal.value = false; editing.value = null }

const save = async () => {
  saving.value = true
  formError.value = ''
  try {
    const data = { ...form, is_mandatory: form.is_mandatory ? 1 : 0, is_active: form.is_active ? 1 : 0 }
    if (editing.value) {
      await hrService.updateSalaryComponent(editing.value.id, data)
    } else {
      await hrService.createSalaryComponent(data)
    }
    closeModal()
    loadData()
  } catch (err) {
    formError.value = err.response?.data?.message || 'Failed to save'
  } finally {
    saving.value = false
  }
}

const openDeleteModal = (comp) => { deletingItem.value = comp; deleteError.value = ''; showDeleteConfirm.value = true }

const deleteItem = async () => {
  deleting.value = true
  deleteError.value = ''
  try {
    await hrService.deleteSalaryComponent(deletingItem.value.id)
    showDeleteConfirm.value = false
    loadData()
  } catch (err) {
    deleteError.value = err.response?.data?.message || 'Failed to delete'
  } finally {
    deleting.value = false
  }
}

onMounted(loadData)
</script>
