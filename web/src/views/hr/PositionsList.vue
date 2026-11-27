<template>
  <div class="p-6">
    <!-- Header -->
    <div class="flex justify-between items-center mb-6">
      <div>
        <h1 class="text-2xl font-bold text-gray-800">Positions</h1>
        <p class="text-gray-500 mt-1">Manage job positions</p>
      </div>
      <button
        v-if="canManage"
        @click="openCreateModal"
        class="bg-blue-600 text-white px-4 py-2 rounded-lg hover:bg-blue-700 transition-colors"
      >
        + Add Position
      </button>
    </div>

    <!-- Filters -->
    <div class="bg-white rounded-lg shadow p-4 mb-6">
      <div class="flex flex-wrap gap-4">
        <input
          v-model="filters.search"
          @input="debouncedSearch"
          type="text"
          placeholder="Search positions..."
          class="flex-1 min-w-[200px] px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent"
        />
      </div>
    </div>

    <!-- Loading -->
    <div v-if="loading" class="flex justify-center py-12">
      <div class="animate-spin h-8 w-8 border-4 border-blue-500 rounded-full border-t-transparent"></div>
    </div>

    <!-- Empty State -->
    <div v-else-if="positions.length === 0" class="bg-white rounded-lg shadow p-12 text-center">
      <svg class="mx-auto h-12 w-12 text-gray-400" fill="none" viewBox="0 0 24 24" stroke="currentColor"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M21 13.255A23.931 23.931 0 0112 15c-3.183 0-6.22-.62-9-1.745M16 6V4a2 2 0 00-2-2h-4a2 2 0 00-2 2v2m4 6h.01M5 20h14a2 2 0 002-2V8a2 2 0 00-2-2H5a2 2 0 00-2 2v10a2 2 0 002 2z" /></svg>
      <h3 class="mt-2 text-sm font-medium text-gray-900">No positions found</h3>
      <p class="mt-1 text-sm text-gray-500">Get started by creating a new position.</p>
    </div>

    <!-- Table -->
    <div v-else class="bg-white rounded-lg shadow overflow-hidden">
      <table class="min-w-full divide-y divide-gray-200">
        <thead class="bg-gray-50">
          <tr>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Title</th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Code</th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Salary Grade</th>
            <th class="px-6 py-3 text-center text-xs font-medium text-gray-500 uppercase tracking-wider">Employees</th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Status</th>
            <th class="px-6 py-3 text-right text-xs font-medium text-gray-500 uppercase tracking-wider">Actions</th>
          </tr>
        </thead>
        <tbody class="bg-white divide-y divide-gray-200">
          <tr v-for="pos in positions" :key="pos.id" class="hover:bg-gray-50">
            <td class="px-6 py-4 whitespace-nowrap">
              <div class="text-sm font-medium text-gray-900">{{ pos.title }}</div>
              <div v-if="pos.description" class="text-sm text-gray-500 truncate max-w-xs">{{ pos.description }}</div>
            </td>
            <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-500">{{ pos.code }}</td>
            <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-500">{{ pos.salary_grade || '—' }}</td>
            <td class="px-6 py-4 whitespace-nowrap text-center text-sm text-gray-500">{{ pos.employees_count ?? 0 }}</td>
            <td class="px-6 py-4 whitespace-nowrap">
              <span :class="pos.is_active ? 'bg-green-100 text-green-800' : 'bg-gray-100 text-gray-800'" class="px-2 py-1 text-xs font-medium rounded-full">
                {{ pos.is_active ? 'Active' : 'Inactive' }}
              </span>
            </td>
            <td class="px-6 py-4 whitespace-nowrap text-right text-sm">
              <button v-if="canManage" @click="openEditModal(pos)" class="text-blue-600 hover:text-blue-800 mr-3">Edit</button>
              <button v-if="canManage" @click="openDeleteModal(pos)" class="text-red-600 hover:text-red-800">Delete</button>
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
          <h3 class="text-lg font-semibold text-gray-800">{{ editingPos ? 'Edit Position' : 'Create Position' }}</h3>
        </div>
        <form @submit.prevent="savePosition" class="p-6 space-y-4">
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Title *</label>
            <input v-model="form.title" type="text" required class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent" />
          </div>
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Code *</label>
            <input v-model="form.code" type="text" required class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent" />
          </div>
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Salary Grade</label>
            <input v-model="form.salary_grade" type="text" class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent" placeholder="e.g. SG-1, Grade A" />
          </div>
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Description</label>
            <textarea v-model="form.description" rows="3" class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent"></textarea>
          </div>
          <div class="flex items-center">
            <input v-model="form.is_active" type="checkbox" id="pos_active" class="h-4 w-4 text-blue-600 border-gray-300 rounded" />
            <label for="pos_active" class="ml-2 text-sm text-gray-700">Active</label>
          </div>
          <div v-if="formError" class="text-red-600 text-sm">{{ formError }}</div>
          <div class="flex justify-end space-x-3 pt-4 border-t">
            <button type="button" @click="closeModal" class="px-4 py-2 text-gray-700 border border-gray-300 rounded-lg hover:bg-gray-50">Cancel</button>
            <button type="submit" :disabled="saving" class="px-4 py-2 bg-blue-600 text-white rounded-lg hover:bg-blue-700 disabled:opacity-50">
              {{ saving ? 'Saving...' : (editingPos ? 'Update' : 'Create') }}
            </button>
          </div>
        </form>
      </div>
    </div>

    <!-- Delete Confirmation -->
    <div v-if="showDeleteConfirm" class="fixed inset-0 z-50 flex items-center justify-center bg-black/50" @click.self="showDeleteConfirm = false">
      <div class="bg-white rounded-lg shadow-xl w-full max-w-md mx-4 p-6">
        <h3 class="text-lg font-semibold text-gray-800 mb-2">Delete Position</h3>
        <p class="text-gray-600 mb-6">Are you sure you want to delete <strong>{{ deletingPos?.title }}</strong>?</p>
        <div v-if="deleteError" class="text-red-600 text-sm mb-4">{{ deleteError }}</div>
        <div class="flex justify-end space-x-3">
          <button @click="showDeleteConfirm = false" class="px-4 py-2 text-gray-700 border border-gray-300 rounded-lg hover:bg-gray-50">Cancel</button>
          <button @click="deletePosition" :disabled="deleting" class="px-4 py-2 bg-red-600 text-white rounded-lg hover:bg-red-700 disabled:opacity-50">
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
const positions = ref([])
const meta = ref({})
const filters = reactive({ search: '', page: 1 })

const showModal = ref(false)
const editingPos = ref(null)
const saving = ref(false)
const formError = ref('')
const form = reactive({ title: '', code: '', salary_grade: '', description: '', is_active: true })

const showDeleteConfirm = ref(false)
const deletingPos = ref(null)
const deleting = ref(false)
const deleteError = ref('')

let searchTimeout = null

const canManage = computed(() => auth.bypassesRbac || auth.hasPermission('manage_hr_positions'))

const debouncedSearch = () => {
  clearTimeout(searchTimeout)
  searchTimeout = setTimeout(() => {
    filters.page = 1
    loadData()
  }, 300)
}

const loadData = async () => {
  loading.value = true
  try {
    const params = { page: filters.page, per_page: 15 }
    if (filters.search) params.search = filters.search
    const response = await hrService.getPositions(params)
    positions.value = response.data || []
    meta.value = response.meta || {}
  } catch (err) {
    console.error('Failed to load positions:', err)
  } finally {
    loading.value = false
  }
}

const changePage = (page) => {
  filters.page = page
  loadData()
}

const openCreateModal = () => {
  editingPos.value = null
  Object.assign(form, { title: '', code: '', salary_grade: '', description: '', is_active: true })
  formError.value = ''
  showModal.value = true
}

const openEditModal = (pos) => {
  editingPos.value = pos
  Object.assign(form, {
    title: pos.title, code: pos.code,
    salary_grade: pos.salary_grade || '', description: pos.description || '', is_active: !!pos.is_active
  })
  formError.value = ''
  showModal.value = true
}

const closeModal = () => {
  showModal.value = false
  editingPos.value = null
}

const savePosition = async () => {
  saving.value = true
  formError.value = ''
  try {
    const data = { ...form, is_active: form.is_active ? 1 : 0 }
    if (editingPos.value) {
      await hrService.updatePosition(editingPos.value.id, data)
    } else {
      await hrService.createPosition(data)
    }
    closeModal()
    loadData()
  } catch (err) {
    formError.value = err.response?.data?.message || 'Failed to save position'
  } finally {
    saving.value = false
  }
}

const openDeleteModal = (pos) => {
  deletingPos.value = pos
  deleteError.value = ''
  showDeleteConfirm.value = true
}

const deletePosition = async () => {
  deleting.value = true
  deleteError.value = ''
  try {
    await hrService.deletePosition(deletingPos.value.id)
    showDeleteConfirm.value = false
    loadData()
  } catch (err) {
    deleteError.value = err.response?.data?.message || 'Failed to delete position'
  } finally {
    deleting.value = false
  }
}

onMounted(() => {
  loadData()
})
</script>
