<template>
  <div class="p-6">
    <!-- Header -->
    <div class="flex justify-between items-center mb-6">
      <div>
        <h1 class="text-2xl font-bold text-gray-800">Leave Types</h1>
        <p class="text-gray-500 mt-1">Configure available leave types</p>
      </div>
      <button
        v-if="canManage"
        @click="openCreateModal"
        class="bg-blue-600 text-white px-4 py-2 rounded-lg hover:bg-blue-700 transition-colors"
      >
        + Add Leave Type
      </button>
    </div>

    <!-- Loading -->
    <div v-if="loading" class="flex justify-center py-12">
      <div class="animate-spin h-8 w-8 border-4 border-blue-500 rounded-full border-t-transparent"></div>
    </div>

    <!-- Empty State -->
    <div v-else-if="leaveTypes.length === 0" class="bg-white rounded-lg shadow p-12 text-center">
      <h3 class="text-sm font-medium text-gray-900">No leave types found</h3>
      <p class="mt-1 text-sm text-gray-500">Create leave types to enable leave management.</p>
    </div>

    <!-- Grid -->
    <div v-else class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6">
      <div v-for="lt in leaveTypes" :key="lt.id" class="bg-white rounded-lg shadow p-6">
        <div class="flex justify-between items-start">
          <div>
            <h3 class="text-lg font-semibold text-gray-800">{{ lt.name }}</h3>
            <p class="text-sm text-gray-500 mt-1">{{ lt.code }}</p>
          </div>
          <span :class="lt.is_active ? 'bg-green-100 text-green-800' : 'bg-gray-100 text-gray-800'" class="px-2 py-1 text-xs font-medium rounded-full">
            {{ lt.is_active ? 'Active' : 'Inactive' }}
          </span>
        </div>
        <div v-if="lt.description" class="text-sm text-gray-600 mt-3">{{ lt.description }}</div>
        <div class="mt-4 grid grid-cols-2 gap-2 text-sm">
          <div>
            <span class="text-gray-500">Default Days:</span>
            <span class="ml-1 font-medium">{{ lt.default_days }}</span>
          </div>
          <div>
            <span class="text-gray-500">Max Days:</span>
            <span class="ml-1 font-medium">{{ lt.max_days || '—' }}</span>
          </div>
          <div>
            <span class="text-gray-500">Paid:</span>
            <span class="ml-1 font-medium">{{ lt.is_paid ? 'Yes' : 'No' }}</span>
          </div>
          <div>
            <span class="text-gray-500">Carry Over:</span>
            <span class="ml-1 font-medium">{{ lt.is_carry_over ? 'Yes' : 'No' }}</span>
          </div>
        </div>
        <div v-if="canManage" class="mt-4 pt-4 border-t flex space-x-3">
          <button @click="openEditModal(lt)" class="text-blue-600 hover:text-blue-800 text-sm">Edit</button>
          <button @click="openDeleteModal(lt)" class="text-red-600 hover:text-red-800 text-sm">Delete</button>
        </div>
      </div>
    </div>

    <!-- Create/Edit Modal -->
    <div v-if="showModal" class="fixed inset-0 z-50 flex items-center justify-center bg-black/50" @click.self="closeModal">
      <div class="bg-white rounded-lg shadow-xl w-full max-w-lg mx-4 max-h-[90vh] overflow-y-auto">
        <div class="px-6 py-4 border-b border-gray-200">
          <h3 class="text-lg font-semibold text-gray-800">{{ editing ? 'Edit Leave Type' : 'Create Leave Type' }}</h3>
        </div>
        <form @submit.prevent="save" class="p-6 space-y-4">
          <div class="grid grid-cols-2 gap-4">
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-1">Name *</label>
              <input v-model="form.name" type="text" required class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent" />
            </div>
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-1">Code *</label>
              <input v-model="form.code" type="text" required class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent" placeholder="e.g. VL, SL" />
            </div>
          </div>
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Description</label>
            <textarea v-model="form.description" rows="2" class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent"></textarea>
          </div>
          <div class="grid grid-cols-2 gap-4">
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-1">Default Days *</label>
              <input v-model.number="form.default_days" type="number" min="0" step="0.5" required class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent" />
            </div>
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-1">Max Days</label>
              <input v-model.number="form.max_days" type="number" min="0" step="0.5" class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent" />
            </div>
          </div>
          <div class="flex flex-wrap gap-6">
            <label class="flex items-center">
              <input v-model="form.is_paid" type="checkbox" class="h-4 w-4 text-blue-600 border-gray-300 rounded" />
              <span class="ml-2 text-sm text-gray-700">Paid Leave</span>
            </label>
            <label class="flex items-center">
              <input v-model="form.is_carry_over" type="checkbox" class="h-4 w-4 text-blue-600 border-gray-300 rounded" />
              <span class="ml-2 text-sm text-gray-700">Carry Over</span>
            </label>
            <label class="flex items-center">
              <input v-model="form.requires_attachment" type="checkbox" class="h-4 w-4 text-blue-600 border-gray-300 rounded" />
              <span class="ml-2 text-sm text-gray-700">Requires Attachment</span>
            </label>
            <label class="flex items-center">
              <input v-model="form.is_active" type="checkbox" class="h-4 w-4 text-blue-600 border-gray-300 rounded" />
              <span class="ml-2 text-sm text-gray-700">Active</span>
            </label>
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
        <h3 class="text-lg font-semibold text-gray-800 mb-2">Delete Leave Type</h3>
        <p class="text-gray-600 mb-6">Are you sure you want to delete <strong>{{ deletingItem?.name }}</strong>?</p>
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
const leaveTypes = ref([])

const showModal = ref(false)
const editing = ref(null)
const saving = ref(false)
const formError = ref('')
const form = reactive({
  name: '', code: '', description: '', default_days: 0, max_days: null,
  is_paid: true, is_carry_over: false, requires_attachment: false, is_active: true
})

const showDeleteConfirm = ref(false)
const deletingItem = ref(null)
const deleting = ref(false)
const deleteError = ref('')

const canManage = computed(() => auth.bypassesRbac || auth.hasPermission('manage_hr_leave_types'))

const loadData = async () => {
  loading.value = true
  try {
    const response = await hrService.getLeaveTypes({ per_page: 100 })
    leaveTypes.value = response.data || []
  } catch (err) {
    console.error('Failed to load leave types:', err)
  } finally {
    loading.value = false
  }
}

const openCreateModal = () => {
  editing.value = null
  Object.assign(form, { name: '', code: '', description: '', default_days: 0, max_days: null, is_paid: true, is_carry_over: false, requires_attachment: false, is_active: true })
  formError.value = ''
  showModal.value = true
}

const openEditModal = (lt) => {
  editing.value = lt
  Object.assign(form, {
    name: lt.name, code: lt.code, description: lt.description || '',
    default_days: lt.default_days, max_days: lt.max_days,
    is_paid: !!lt.is_paid, is_carry_over: !!lt.is_carry_over,
    requires_attachment: !!lt.requires_attachment, is_active: !!lt.is_active
  })
  formError.value = ''
  showModal.value = true
}

const closeModal = () => { showModal.value = false; editing.value = null }

const save = async () => {
  saving.value = true
  formError.value = ''
  try {
    const data = { ...form, is_paid: form.is_paid ? 1 : 0, is_carry_over: form.is_carry_over ? 1 : 0, requires_attachment: form.requires_attachment ? 1 : 0, is_active: form.is_active ? 1 : 0 }
    if (editing.value) {
      await hrService.updateLeaveType(editing.value.id, data)
    } else {
      await hrService.createLeaveType(data)
    }
    closeModal()
    loadData()
  } catch (err) {
    formError.value = err.response?.data?.message || 'Failed to save'
  } finally {
    saving.value = false
  }
}

const openDeleteModal = (lt) => { deletingItem.value = lt; deleteError.value = ''; showDeleteConfirm.value = true }

const deleteItem = async () => {
  deleting.value = true
  deleteError.value = ''
  try {
    await hrService.deleteLeaveType(deletingItem.value.id)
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
