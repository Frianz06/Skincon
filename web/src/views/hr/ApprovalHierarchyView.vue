<template>
  <div class="p-6">
    <!-- Header -->
    <div class="flex justify-between items-center mb-6">
      <div>
        <h1 class="text-2xl font-bold text-gray-800">Approval Hierarchy</h1>
        <p class="text-gray-500 mt-1">Configure multi-level approval chains for leave, payroll, overtime, and purchase orders (finance sign-off)</p>
      </div>
      <button
        @click="openCreateModal"
        class="bg-blue-600 text-white px-4 py-2 rounded-lg hover:bg-blue-700 transition-colors"
      >
        + Add Approver
      </button>
    </div>

    <!-- Type Tabs -->
    <div class="flex space-x-1 bg-gray-100 rounded-lg p-1 mb-6 w-fit">
      <button
        v-for="type in approvalTypes"
        :key="type.value"
        @click="selectedType = type.value"
        :class="[
          'px-4 py-2 text-sm font-medium rounded-md transition-colors',
          selectedType === type.value
            ? 'bg-white text-blue-600 shadow-sm'
            : 'text-gray-600 hover:text-gray-800'
        ]"
      >
        {{ type.label }}
      </button>
    </div>

    <!-- Loading -->
    <div v-if="loading" class="flex justify-center py-12">
      <div class="animate-spin h-8 w-8 border-4 border-blue-500 rounded-full border-t-transparent"></div>
    </div>

    <!-- Empty State -->
    <div v-else-if="filteredHierarchies.length === 0" class="bg-white rounded-lg shadow p-12 text-center">
      <svg class="mx-auto h-12 w-12 text-gray-400" fill="none" viewBox="0 0 24 24" stroke="currentColor">
        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5H7a2 2 0 00-2 2v12a2 2 0 002 2h10a2 2 0 002-2V7a2 2 0 00-2-2h-2M9 5a2 2 0 002 2h2a2 2 0 002-2M9 5a2 2 0 012-2h2a2 2 0 012 2m-6 9l2 2 4-4" />
      </svg>
      <h3 class="mt-2 text-sm font-medium text-gray-900">No approvers configured</h3>
      <p class="mt-1 text-sm text-gray-500">Add approvers to set up the {{ selectedType }} approval chain.</p>
    </div>

    <!-- Hierarchy List -->
    <div v-else class="space-y-3">
      <div
        v-for="(item, index) in filteredHierarchies"
        :key="item.id"
        class="bg-white rounded-lg shadow p-4 flex items-center justify-between"
      >
        <div class="flex items-center space-x-4">
          <!-- Level Badge -->
          <div class="flex-shrink-0 w-10 h-10 rounded-full bg-blue-100 text-blue-700 flex items-center justify-center font-bold text-sm">
            L{{ item.level }}
          </div>
          <!-- Arrow connector -->
          <div v-if="index < filteredHierarchies.length - 1" class="hidden sm:block text-gray-300">
            <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M13 7l5 5m0 0l-5 5m5-5H6" />
            </svg>
          </div>
          <div>
            <p class="font-medium text-gray-900">{{ item.approver?.name || 'Unknown' }}</p>
            <p class="text-sm text-gray-500">{{ item.approver?.email }}</p>
          </div>
        </div>
        <div class="flex items-center space-x-3">
          <span
            :class="[
              'px-2 py-1 text-xs font-medium rounded-full',
              item.is_active ? 'bg-green-100 text-green-700' : 'bg-gray-100 text-gray-500'
            ]"
          >
            {{ item.is_active ? 'Active' : 'Inactive' }}
          </span>
          <button @click="openEditModal(item)" class="text-gray-400 hover:text-blue-600 transition-colors">
            <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M11 5H6a2 2 0 00-2 2v11a2 2 0 002 2h11a2 2 0 002-2v-5m-1.414-9.414a2 2 0 112.828 2.828L11.828 15H9v-2.828l8.586-8.586z" />
            </svg>
          </button>
          <button @click="confirmDelete(item)" class="text-gray-400 hover:text-red-600 transition-colors">
            <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 7l-.867 12.142A2 2 0 0116.138 21H7.862a2 2 0 01-1.995-1.858L5 7m5 4v6m4-6v6m1-10V4a1 1 0 00-1-1h-4a1 1 0 00-1 1v3M4 7h16" />
            </svg>
          </button>
        </div>
      </div>
    </div>

    <!-- Create/Edit Modal -->
    <div v-if="showModal" class="fixed inset-0 z-50 overflow-y-auto">
      <div class="flex items-center justify-center min-h-screen px-4">
        <div class="fixed inset-0 bg-black/50 backdrop-blur-sm" @click="showModal = false"></div>
        <div class="relative bg-white rounded-2xl shadow-xl w-full max-w-md p-6 z-10">
          <h3 class="text-lg font-bold text-gray-900 mb-4">
            {{ editingItem ? 'Edit Approver' : 'Add Approver' }}
          </h3>
          <form @submit.prevent="saveItem" class="space-y-4">
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-1">Approval Type</label>
              <select v-model="form.approval_type" class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500">
                <option v-for="type in approvalTypes" :key="type.value" :value="type.value">{{ type.label }}</option>
              </select>
            </div>
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-1">Level</label>
              <input v-model.number="form.level" type="number" min="1" max="10" class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500" />
              <p class="text-xs text-gray-500 mt-1">Level 1 = first approver, Level 2 = second, etc.</p>
            </div>
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-1">Approver</label>
              <select v-model="form.approver_id" class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500">
                <option value="">Select approver...</option>
                <option v-for="user in teamMembers" :key="user.id" :value="user.id">
                  {{ user.name }} ({{ user.email }})
                </option>
              </select>
            </div>
            <div class="flex items-center">
              <input v-model="form.is_active" type="checkbox" id="is_active" class="h-4 w-4 text-blue-600 rounded border-gray-300" />
              <label for="is_active" class="ml-2 text-sm text-gray-700">Active</label>
            </div>

            <p v-if="error" class="text-sm text-red-600">{{ error }}</p>

            <div class="flex justify-end space-x-3 pt-2">
              <button type="button" @click="showModal = false" class="px-4 py-2 text-sm font-medium text-gray-700 bg-gray-100 rounded-lg hover:bg-gray-200">
                Cancel
              </button>
              <button type="submit" :disabled="saving" class="px-4 py-2 text-sm font-medium text-white bg-blue-600 rounded-lg hover:bg-blue-700 disabled:opacity-50">
                {{ saving ? 'Saving...' : 'Save' }}
              </button>
            </div>
          </form>
        </div>
      </div>
    </div>

    <!-- Delete Confirmation -->
    <div v-if="deleteItem" class="fixed inset-0 z-50 overflow-y-auto">
      <div class="flex items-center justify-center min-h-screen px-4">
        <div class="fixed inset-0 bg-black/50 backdrop-blur-sm" @click="deleteItem = null"></div>
        <div class="relative bg-white rounded-2xl shadow-xl w-full max-w-sm p-6 z-10 text-center">
          <div class="mx-auto flex items-center justify-center h-12 w-12 rounded-full bg-red-100 mb-4">
            <svg class="h-6 w-6 text-red-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 9v2m0 4h.01m-6.938 4h13.856c1.54 0 2.502-1.667 1.732-3L13.732 4c-.77-1.333-2.694-1.333-3.464 0L3.34 16c-.77 1.333.192 3 1.732 3z" />
            </svg>
          </div>
          <h3 class="text-lg font-bold text-gray-900 mb-2">Remove Approver</h3>
          <p class="text-sm text-gray-600 mb-6">
            Remove <strong>{{ deleteItem.approver?.name }}</strong> from Level {{ deleteItem.level }} of the {{ deleteItem.approval_type }} approval chain?
          </p>
          <div class="flex justify-center space-x-3">
            <button @click="deleteItem = null" class="px-4 py-2 text-sm font-medium text-gray-700 bg-gray-100 rounded-lg hover:bg-gray-200">Cancel</button>
            <button @click="performDelete" :disabled="deleting" class="px-4 py-2 text-sm font-medium text-white bg-red-600 rounded-lg hover:bg-red-700 disabled:opacity-50">
              {{ deleting ? 'Removing...' : 'Remove' }}
            </button>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, reactive, computed, onMounted } from 'vue'
import api from '@/services/api'

const approvalTypes = [
  { value: 'leave', label: 'Leave' },
  { value: 'payroll', label: 'Payroll' },
  { value: 'overtime', label: 'Overtime' },
  { value: 'purchase_order', label: 'Purchase Order' },
]

const selectedType = ref('leave')
const hierarchies = ref([])
const teamMembers = ref([])
const loading = ref(true)
const showModal = ref(false)
const editingItem = ref(null)
const saving = ref(false)
const error = ref('')
const deleteItem = ref(null)
const deleting = ref(false)

const form = reactive({
  approval_type: 'leave',
  level: 1,
  approver_id: '',
  is_active: true,
})

const filteredHierarchies = computed(() => {
  return hierarchies.value
    .filter(h => h.approval_type === selectedType.value)
    .sort((a, b) => a.level - b.level)
})

const loadData = async () => {
  loading.value = true
  try {
    const [hierRes, membersRes] = await Promise.all([
      api.get('/hr/approval-hierarchy'),
      api.get('/team'),
    ])
    hierarchies.value = hierRes.data.data || []
    // teamMembers returns { owner, members } — combine
    const data = membersRes.data.data || {}
    const owner = data.owner ? [data.owner] : []
    teamMembers.value = [...owner, ...(data.members || [])]
  } catch (err) {
    console.error('Failed to load approval hierarchy:', err)
  } finally {
    loading.value = false
  }
}

const openCreateModal = () => {
  editingItem.value = null
  form.approval_type = selectedType.value
  form.level = filteredHierarchies.value.length + 1
  form.approver_id = ''
  form.is_active = true
  error.value = ''
  showModal.value = true
}

const openEditModal = (item) => {
  editingItem.value = item
  form.approval_type = item.approval_type
  form.level = item.level
  form.approver_id = item.approver_id
  form.is_active = item.is_active
  error.value = ''
  showModal.value = true
}

const saveItem = async () => {
  if (!form.approver_id) {
    error.value = 'Please select an approver.'
    return
  }
  saving.value = true
  error.value = ''
  try {
    if (editingItem.value) {
      await api.put(`/hr/approval-hierarchy/${editingItem.value.id}`, { ...form })
    } else {
      await api.post('/hr/approval-hierarchy', { ...form })
    }
    showModal.value = false
    await loadData()
  } catch (err) {
    error.value = err.response?.data?.message || 'Failed to save.'
  } finally {
    saving.value = false
  }
}

const confirmDelete = (item) => {
  deleteItem.value = item
}

const performDelete = async () => {
  deleting.value = true
  try {
    await api.delete(`/hr/approval-hierarchy/${deleteItem.value.id}`)
    deleteItem.value = null
    await loadData()
  } catch (err) {
    console.error('Failed to delete:', err)
  } finally {
    deleting.value = false
  }
}

onMounted(() => {
  loadData()
})
</script>
