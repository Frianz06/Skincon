<template>
  <div class="p-6">
    <!-- Header -->
    <div class="flex justify-between items-center mb-6">
      <div>
        <h1 class="text-2xl font-bold text-gray-800">Departments</h1>
        <p class="text-gray-500 mt-1">Manage organizational departments</p>
      </div>
      <button
        v-if="canManage"
        @click="openCreateModal"
        class="bg-blue-600 text-white px-4 py-2 rounded-lg hover:bg-blue-700 transition-colors"
      >
        + Add Department
      </button>
    </div>

    <!-- Filters -->
    <div class="bg-white rounded-lg shadow p-4 mb-6">
      <div class="flex flex-wrap gap-4">
        <input
          v-model="filters.search"
          @input="debouncedSearch"
          type="text"
          placeholder="Search departments..."
          class="flex-1 min-w-[200px] px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent"
        />
        <select
          v-model="filters.is_active"
          @change="loadData"
          class="px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500"
        >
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
    <div v-else-if="departments.length === 0" class="bg-white rounded-lg shadow p-12 text-center">
      <svg class="mx-auto h-12 w-12 text-gray-400" fill="none" viewBox="0 0 24 24" stroke="currentColor"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 21V5a2 2 0 00-2-2H7a2 2 0 00-2 2v16m14 0h2m-2 0h-5m-9 0H3m2 0h5M9 7h1m-1 4h1m4-4h1m-1 4h1m-5 10v-5a1 1 0 011-1h2a1 1 0 011 1v5m-4 0h4" /></svg>
      <h3 class="mt-2 text-sm font-medium text-gray-900">No departments found</h3>
      <p class="mt-1 text-sm text-gray-500">Get started by creating a new department.</p>
    </div>

    <!-- Table -->
    <div v-else class="bg-white rounded-lg shadow overflow-hidden">
      <table class="min-w-full divide-y divide-gray-200">
        <thead class="bg-gray-50">
          <tr>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Name</th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Code</th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Head</th>
            <th class="px-6 py-3 text-center text-xs font-medium text-gray-500 uppercase tracking-wider">Positions</th>
            <th class="px-6 py-3 text-center text-xs font-medium text-gray-500 uppercase tracking-wider">Employees</th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Status</th>
            <th class="px-6 py-3 text-right text-xs font-medium text-gray-500 uppercase tracking-wider">Actions</th>
          </tr>
        </thead>
        <tbody class="bg-white divide-y divide-gray-200">
          <tr v-for="dept in departments" :key="dept.id" class="hover:bg-gray-50">
            <td class="px-6 py-4 whitespace-nowrap">
              <div class="text-sm font-medium text-gray-900">{{ dept.name }}</div>
              <div v-if="dept.description" class="text-sm text-gray-500 truncate max-w-xs">{{ dept.description }}</div>
            </td>
            <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-500">{{ dept.code }}</td>
            <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-500">
              {{ dept.head_employee?.user?.name || '—' }}
            </td>
            <td class="px-6 py-4 whitespace-nowrap text-center text-sm text-gray-500">{{ dept.positions_count ?? 0 }}</td>
            <td class="px-6 py-4 whitespace-nowrap text-center text-sm text-gray-500">{{ dept.employees_count ?? 0 }}</td>
            <td class="px-6 py-4 whitespace-nowrap">
              <span :class="dept.is_active ? 'bg-green-100 text-green-800' : 'bg-gray-100 text-gray-800'" class="px-2 py-1 text-xs font-medium rounded-full">
                {{ dept.is_active ? 'Active' : 'Inactive' }}
              </span>
            </td>
            <td class="px-6 py-4 whitespace-nowrap text-right text-sm">
              <button v-if="canManage" @click="openEditModal(dept)" class="text-blue-600 hover:text-blue-800 mr-3">Edit</button>
              <button v-if="canManage" @click="openDeleteModal(dept)" class="text-red-600 hover:text-red-800">Delete</button>
            </td>
          </tr>
        </tbody>
      </table>

      <!-- Pagination -->
      <div v-if="meta.last_page > 1" class="bg-white px-4 py-3 flex items-center justify-between border-t border-gray-200">
        <div class="text-sm text-gray-500">
          Showing {{ (meta.current_page - 1) * meta.per_page + 1 }} to {{ Math.min(meta.current_page * meta.per_page, meta.total) }} of {{ meta.total }}
        </div>
        <div class="flex space-x-2">
          <button @click="changePage(meta.current_page - 1)" :disabled="meta.current_page <= 1" class="px-3 py-1 border rounded text-sm disabled:opacity-50 hover:bg-gray-50">Previous</button>
          <button @click="changePage(meta.current_page + 1)" :disabled="meta.current_page >= meta.last_page" class="px-3 py-1 border rounded text-sm disabled:opacity-50 hover:bg-gray-50">Next</button>
        </div>
      </div>
    </div>

    <!-- Create/Edit Modal -->
    <div v-if="showModal" class="fixed inset-0 z-50 flex items-center justify-center bg-black/50" @click.self="closeModal">
      <div class="bg-white rounded-lg shadow-xl w-full max-w-lg mx-4">
        <div class="px-6 py-4 border-b border-gray-200">
          <h3 class="text-lg font-semibold text-gray-800">{{ editingDept ? 'Edit Department' : 'Create Department' }}</h3>
        </div>
        <form @submit.prevent="saveDepartment" class="p-6 space-y-4">
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Name *</label>
            <input v-model="form.name" type="text" required class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent" />
          </div>
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Code *</label>
            <input v-model="form.code" type="text" required class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent" placeholder="e.g. HR, IT, FIN" />
          </div>
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Description</label>
            <textarea v-model="form.description" rows="3" class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent"></textarea>
          </div>
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Department Head</label>
            <select v-model="form.head_employee_id" class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500">
              <option value="">None</option>
              <option v-for="emp in employeeOptions" :key="emp.id" :value="emp.id">{{ emp.user?.name || emp.employee_code }}</option>
            </select>
          </div>
          <div class="flex items-center">
            <input v-model="form.is_active" type="checkbox" id="is_active" class="h-4 w-4 text-blue-600 border-gray-300 rounded" />
            <label for="is_active" class="ml-2 text-sm text-gray-700">Active</label>
          </div>
          <div v-if="formError" class="text-red-600 text-sm">{{ formError }}</div>
          <div class="flex justify-end space-x-3 pt-4 border-t">
            <button type="button" @click="closeModal" class="px-4 py-2 text-gray-700 border border-gray-300 rounded-lg hover:bg-gray-50">Cancel</button>
            <button type="submit" :disabled="saving" class="px-4 py-2 bg-blue-600 text-white rounded-lg hover:bg-blue-700 disabled:opacity-50">
              {{ saving ? 'Saving...' : (editingDept ? 'Update' : 'Create') }}
            </button>
          </div>
        </form>
      </div>
    </div>

    <!-- Delete Confirmation Modal -->
    <div v-if="showDeleteConfirm" class="fixed inset-0 z-50 flex items-center justify-center bg-black/50" @click.self="showDeleteConfirm = false">
      <div class="bg-white rounded-lg shadow-xl w-full max-w-md mx-4 p-6">
        <h3 class="text-lg font-semibold text-gray-800 mb-2">Delete Department</h3>
        <p class="text-gray-600 mb-6">Are you sure you want to delete <strong>{{ deletingDept?.name }}</strong>? This action cannot be undone.</p>
        <div v-if="deleteError" class="text-red-600 text-sm mb-4">{{ deleteError }}</div>
        <div class="flex justify-end space-x-3">
          <button @click="showDeleteConfirm = false" class="px-4 py-2 text-gray-700 border border-gray-300 rounded-lg hover:bg-gray-50">Cancel</button>
          <button @click="deleteDepartment" :disabled="deleting" class="px-4 py-2 bg-red-600 text-white rounded-lg hover:bg-red-700 disabled:opacity-50">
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
const departments = ref([])
const employeeOptions = ref([])
const meta = ref({})
const filters = reactive({ search: '', is_active: '', page: 1 })

const showModal = ref(false)
const editingDept = ref(null)
const saving = ref(false)
const formError = ref('')
const form = reactive({ name: '', code: '', description: '', head_employee_id: '', is_active: true })

const showDeleteConfirm = ref(false)
const deletingDept = ref(null)
const deleting = ref(false)
const deleteError = ref('')

let searchTimeout = null

const canManage = computed(() => auth.bypassesRbac || auth.hasPermission('manage_hr_departments'))

const debouncedSearch = () => {
  clearTimeout(searchTimeout)
  searchTimeout = setTimeout(() => {
    filters.page = 1
    loadData()
  }, 300)
}

const loadEmployees = async () => {
  try {
    const response = await hrService.getEmployees({ per_page: 100, status: 'active' })
    employeeOptions.value = response.data || []
  } catch (err) {
    console.error('Failed to load employees:', err)
  }
}

const loadData = async () => {
  loading.value = true
  try {
    const params = { page: filters.page, per_page: 15 }
    if (filters.search) params.search = filters.search
    if (filters.is_active !== '') params.is_active = filters.is_active
    const response = await hrService.getDepartments(params)
    departments.value = response.data || []
    meta.value = response.meta || {}
  } catch (err) {
    console.error('Failed to load departments:', err)
  } finally {
    loading.value = false
  }
}

const changePage = (page) => {
  filters.page = page
  loadData()
}

const openCreateModal = () => {
  editingDept.value = null
  Object.assign(form, { name: '', code: '', description: '', head_employee_id: '', is_active: true })
  formError.value = ''
  showModal.value = true
}

const openEditModal = (dept) => {
  editingDept.value = dept
  Object.assign(form, { name: dept.name, code: dept.code, description: dept.description || '', head_employee_id: dept.head_employee_id || '', is_active: !!dept.is_active })
  formError.value = ''
  showModal.value = true
}

const closeModal = () => {
  showModal.value = false
  editingDept.value = null
}

const saveDepartment = async () => {
  saving.value = true
  formError.value = ''
  try {
    const data = { ...form, is_active: form.is_active ? 1 : 0, head_employee_id: form.head_employee_id || null }
    if (editingDept.value) {
      await hrService.updateDepartment(editingDept.value.id, data)
    } else {
      await hrService.createDepartment(data)
    }
    closeModal()
    loadData()
  } catch (err) {
    formError.value = err.response?.data?.message || 'Failed to save department'
  } finally {
    saving.value = false
  }
}

const openDeleteModal = (dept) => {
  deletingDept.value = dept
  deleteError.value = ''
  showDeleteConfirm.value = true
}

const deleteDepartment = async () => {
  deleting.value = true
  deleteError.value = ''
  try {
    await hrService.deleteDepartment(deletingDept.value.id)
    showDeleteConfirm.value = false
    loadData()
  } catch (err) {
    deleteError.value = err.response?.data?.message || 'Failed to delete department'
  } finally {
    deleting.value = false
  }
}

onMounted(() => {
  loadEmployees()
  loadData()
})
</script>
