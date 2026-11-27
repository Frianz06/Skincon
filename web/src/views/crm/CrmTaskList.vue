<template>
  <div class="p-6">
    <div class="flex justify-between items-center mb-6">
      <div>
        <h1 class="text-2xl font-bold text-gray-800">CRM Tasks</h1>
        <p class="text-gray-500 mt-1">Manage customer follow-up tasks</p>
      </div>
      <button v-if="canManage" @click="showCreateModal = true"
        class="bg-blue-600 text-white px-4 py-2 rounded-lg hover:bg-blue-700 transition-colors">
        + New Task
      </button>
    </div>

    <!-- Filters -->
    <div class="bg-white rounded-lg shadow p-4 mb-6">
      <div class="flex flex-wrap gap-4">
        <select v-model="filters.status" @change="resetAndLoad" class="px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500">
          <option value="">All Status</option>
          <option value="pending">Pending</option>
          <option value="in_progress">In Progress</option>
          <option value="completed">Completed</option>
          <option value="cancelled">Cancelled</option>
        </select>
        <select v-model="filters.priority" @change="resetAndLoad" class="px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500">
          <option value="">All Priority</option>
          <option value="urgent">Urgent</option>
          <option value="high">High</option>
          <option value="medium">Medium</option>
          <option value="low">Low</option>
        </select>
        <label class="inline-flex items-center space-x-2">
          <input type="checkbox" v-model="filters.overdue" @change="resetAndLoad" class="rounded border-gray-300 text-blue-600 focus:ring-blue-500" />
          <span class="text-sm text-gray-700">Overdue only</span>
        </label>
      </div>
    </div>

    <!-- Loading -->
    <div v-if="loading" class="flex justify-center py-12">
      <div class="animate-spin h-8 w-8 border-4 border-blue-500 rounded-full border-t-transparent"></div>
    </div>

    <!-- Empty -->
    <div v-else-if="tasks.length === 0" class="bg-white rounded-lg shadow p-12 text-center">
      <svg class="mx-auto h-12 w-12 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5H7a2 2 0 00-2 2v12a2 2 0 002 2h10a2 2 0 002-2V7a2 2 0 00-2-2h-2M9 5a2 2 0 002 2h2a2 2 0 002-2M9 5a2 2 0 012-2h2a2 2 0 012 2m-6 9l2 2 4-4" />
      </svg>
      <h3 class="mt-2 text-sm font-medium text-gray-900">No tasks found</h3>
      <p class="mt-1 text-sm text-gray-500">Create a task to get started.</p>
    </div>

    <!-- Table -->
    <div v-else class="bg-white rounded-lg shadow overflow-hidden">
      <table class="min-w-full divide-y divide-gray-200">
        <thead class="bg-gray-50">
          <tr>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Task</th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Customer</th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Assignee</th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Due Date</th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Priority</th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Status</th>
            <th class="px-6 py-3 text-right text-xs font-medium text-gray-500 uppercase tracking-wider">Actions</th>
          </tr>
        </thead>
        <tbody class="bg-white divide-y divide-gray-200">
          <tr v-for="task in tasks" :key="task.id" class="hover:bg-gray-50"
            :class="{ 'bg-red-50': isOverdue(task) }">
            <td class="px-6 py-4">
              <div class="text-sm font-medium" :class="task.status === 'completed' ? 'text-gray-400 line-through' : 'text-gray-900'">{{ task.title }}</div>
              <div v-if="task.description" class="text-xs text-gray-500 mt-0.5 truncate max-w-xs">{{ task.description }}</div>
            </td>
            <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-500">
              <router-link v-if="task.customer" :to="`/crm/customers/${task.customer.id}`" class="text-blue-600 hover:text-blue-800">
                {{ task.customer.first_name }} {{ task.customer.last_name || '' }}
              </router-link>
              <span v-else>-</span>
            </td>
            <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-500">{{ task.assignee?.name || 'Unassigned' }}</td>
            <td class="px-6 py-4 whitespace-nowrap text-sm" :class="isOverdue(task) ? 'text-red-600 font-medium' : 'text-gray-500'">
              {{ task.due_date ? formatDate(task.due_date) : '-' }}
            </td>
            <td class="px-6 py-4 whitespace-nowrap">
              <span :class="priorityBadgeClass(task.priority)" class="px-2 py-1 text-xs font-medium rounded-full">{{ formatLabel(task.priority) }}</span>
            </td>
            <td class="px-6 py-4 whitespace-nowrap">
              <span :class="statusBadgeClass(task.status)" class="px-2 py-1 text-xs font-medium rounded-full">{{ formatLabel(task.status) }}</span>
            </td>
            <td class="px-6 py-4 whitespace-nowrap text-right text-sm">
              <button v-if="canManage && task.status !== 'completed'" @click="markComplete(task)"
                class="text-green-600 hover:text-green-800 mr-3">Complete</button>
              <button v-if="canManage" @click="confirmDeleteTask(task)" class="text-red-600 hover:text-red-800">Delete</button>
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

    <!-- Create Modal -->
    <div v-if="showCreateModal" class="fixed inset-0 bg-black/50 backdrop-blur-sm flex items-center justify-center z-50">
      <div class="bg-white rounded-lg shadow-xl p-6 w-full max-w-md mx-4">
        <div class="flex justify-between items-center mb-4">
          <h2 class="text-lg font-semibold text-gray-800">New Task</h2>
          <button @click="showCreateModal = false" class="text-gray-400 hover:text-gray-600">
            <svg class="h-6 w-6" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12" /></svg>
          </button>
        </div>
        <div class="space-y-4">
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Title *</label>
            <input v-model="createForm.title" type="text" placeholder="Task title"
              class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500" />
          </div>
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Customer *</label>
            <select v-model="createForm.customer_id" required
              class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500">
              <option value="" disabled>Select a customer</option>
              <option v-for="c in customers" :key="c.id" :value="c.id">{{ c.first_name }} {{ c.last_name }}</option>
            </select>
          </div>
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Description</label>
            <textarea v-model="createForm.description" rows="2"
              class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500"></textarea>
          </div>
          <div class="grid grid-cols-2 gap-4">
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-1">Priority</label>
              <select v-model="createForm.priority" class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500">
                <option value="low">Low</option>
                <option value="medium">Medium</option>
                <option value="high">High</option>
                <option value="urgent">Urgent</option>
              </select>
            </div>
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-1">Due Date</label>
              <input v-model="createForm.due_date" type="date"
                class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500" />
            </div>
          </div>
        </div>
        <div class="flex justify-end space-x-3 mt-6">
          <button @click="showCreateModal = false" class="px-4 py-2 text-gray-600 border border-gray-300 rounded-lg hover:bg-gray-50">Cancel</button>
          <button @click="createTask" :disabled="saving" class="px-4 py-2 bg-blue-600 text-white rounded-lg hover:bg-blue-700 disabled:opacity-50">
            {{ saving ? 'Creating...' : 'Create' }}
          </button>
        </div>
      </div>
    </div>

    <!-- Delete Confirmation Modal -->
    <div v-if="showDeleteConfirm" class="fixed inset-0 z-50 flex items-center justify-center">
      <div class="absolute inset-0 bg-black/50" @click="showDeleteConfirm = false"></div>
      <div class="relative bg-white rounded-xl p-6 w-full max-w-sm shadow-xl">
        <p class="text-gray-800 mb-4">Delete task "{{ taskToDelete?.title }}"?</p>
        <div class="flex justify-end gap-3">
          <button @click="showDeleteConfirm = false" class="px-4 py-2 text-gray-700 hover:bg-gray-100 rounded-lg">Cancel</button>
          <button @click="deleteTask" class="px-4 py-2 bg-red-600 text-white rounded-lg hover:bg-red-700">Delete</button>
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
const saving = ref(false)
const tasks = ref([])
const customers = ref([])
const meta = ref({})
const filters = reactive({ status: '', priority: '', overdue: false, page: 1 })
const showCreateModal = ref(false)
const createForm = reactive({ title: '', customer_id: '', description: '', priority: 'medium', due_date: '' })

const canManage = computed(() => auth.bypassesRbac || auth.hasPermission('manage_crm_tasks'))

const resetAndLoad = () => { filters.page = 1; loadData() }
const changePage = (page) => { filters.page = page; loadData() }

const loadData = async () => {
  loading.value = true
  try {
    const params = { page: filters.page, per_page: 15 }
    if (filters.status) params.status = filters.status
    if (filters.priority) params.priority = filters.priority
    if (filters.overdue) params.overdue = true
    const response = await crmService.getTasks(params)
    tasks.value = response.data || []
    meta.value = response.meta || {}
  } catch (err) {
    console.error('Failed to load tasks:', err)
  } finally {
    loading.value = false
  }
}

const createTask = async () => {
  if (!createForm.title?.trim() || !createForm.customer_id) return
  saving.value = true
  try {
    await crmService.createTask(createForm)
    showCreateModal.value = false
    Object.assign(createForm, { title: '', customer_id: '', description: '', priority: 'medium', due_date: '' })
    await loadData()
  } catch (err) {
    toast.error(err.response?.data?.message || 'Failed to create task')
  } finally {
    saving.value = false
  }
}

const markComplete = async (task) => {
  try {
    await crmService.completeTask(task.id)
    await loadData()
  } catch (err) {
    toast.error(err.response?.data?.message || 'Failed to complete task')
  }
}

const taskToDelete = ref(null)
const showDeleteConfirm = ref(false)

const confirmDeleteTask = (task) => {
  taskToDelete.value = task
  showDeleteConfirm.value = true
}

const deleteTask = async () => {
  const task = taskToDelete.value
  showDeleteConfirm.value = false
  try {
    await crmService.deleteTask(task.id)
    await loadData()
  } catch (err) {
    toast.error(err.response?.data?.message || 'Failed to delete task')
  }
}

const isOverdue = (task) => task.status !== 'completed' && task.due_date && new Date(task.due_date) < new Date()

const priorityBadgeClass = (p) => ({ urgent: 'bg-red-100 text-red-800', high: 'bg-orange-100 text-orange-800', medium: 'bg-yellow-100 text-yellow-800', low: 'bg-gray-100 text-gray-800' }[p] || 'bg-gray-100 text-gray-800')
const statusBadgeClass = (s) => ({ pending: 'bg-yellow-100 text-yellow-800', in_progress: 'bg-blue-100 text-blue-800', completed: 'bg-green-100 text-green-800', cancelled: 'bg-gray-100 text-gray-800' }[s] || 'bg-gray-100 text-gray-800')
const formatLabel = (val) => val?.replace(/_/g, ' ').replace(/\b\w/g, l => l.toUpperCase()) || '-'
const formatDate = (date) => date ? new Date(date).toLocaleDateString('en-US', { month: 'short', day: 'numeric', year: 'numeric' }) : ''

const loadCustomers = async () => {
  try {
    const response = await crmService.getCustomers({ per_page: 100 })
    customers.value = response.data || []
  } catch (err) {
    console.error('Failed to load customers:', err)
  }
}

onMounted(() => {
  loadData()
  loadCustomers()
})
</script>
