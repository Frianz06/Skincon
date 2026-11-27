<template>
  <div class="max-w-7xl mx-auto">
    <div class="flex justify-between items-center mb-6">
      <div>
        <h1 class="text-2xl font-bold text-gray-800">Leave Balance Management</h1>
        <p class="text-gray-500 mt-1">View and adjust employee leave allocations</p>
      </div>
      <div class="flex items-center space-x-3">
        <select v-model="selectedYear" @change="loadData"
          class="px-3 py-2 border border-gray-300 rounded-lg text-sm focus:ring-2 focus:ring-blue-500">
          <option v-for="y in yearOptions" :key="y" :value="y">{{ y }}</option>
        </select>
      </div>
    </div>

    <!-- Search & Filter -->
    <div class="bg-white rounded-lg shadow p-4 mb-6">
      <div class="flex flex-wrap gap-3">
        <input v-model="search" type="text" placeholder="Search employee..."
          class="flex-1 min-w-[200px] px-3 py-2 border border-gray-300 rounded-lg text-sm focus:ring-2 focus:ring-blue-500 focus:border-transparent" />
        <button @click="showInitConfirm = true" :disabled="initLoading"
          class="px-4 py-2 bg-green-600 text-white rounded-lg hover:bg-green-700 disabled:opacity-50 text-sm font-medium">
          {{ initLoading ? 'Initializing...' : 'Initialize Missing Balances' }}
        </button>
      </div>
    </div>

    <!-- Loading -->
    <div v-if="loading" class="flex justify-center py-12">
      <div class="animate-spin h-8 w-8 border-4 border-blue-500 rounded-full border-t-transparent"></div>
    </div>

    <!-- Employee Cards -->
    <div v-else-if="filteredEmployees.length === 0" class="bg-white rounded-lg shadow p-12 text-center text-gray-500">
      No employee balances found for {{ selectedYear }}.
    </div>

    <div v-else class="space-y-4">
      <div v-for="emp in filteredEmployees" :key="emp.employee_id"
        class="bg-white rounded-lg shadow overflow-hidden">
        <!-- Employee Header -->
        <div class="px-6 py-4 bg-gray-50 border-b flex items-center justify-between cursor-pointer"
          @click="toggleExpand(emp.employee_id)">
          <div class="flex items-center space-x-3">
            <div class="h-10 w-10 rounded-full bg-blue-100 flex items-center justify-center">
              <span class="text-blue-700 font-semibold text-sm">{{ initials(emp.employee_name) }}</span>
            </div>
            <div>
              <p class="text-sm font-semibold text-gray-800">{{ emp.employee_name }}</p>
              <p class="text-xs text-gray-500">{{ emp.position }}</p>
            </div>
          </div>
          <div class="flex items-center space-x-4">
            <!-- Quick summary -->
            <div class="hidden md:flex items-center space-x-3">
              <span v-for="bal in emp.balances.slice(0, 3)" :key="bal.id"
                class="inline-flex items-center px-2 py-1 text-xs rounded-full"
                :class="balanceColor(bal)">
                {{ bal.leave_type_code || bal.leave_type_name.substring(0, 2) }}: {{ bal.remaining_days }}
              </span>
              <span v-if="emp.balances.length > 3" class="text-xs text-gray-400">+{{ emp.balances.length - 3 }} more</span>
            </div>
            <svg class="h-5 w-5 text-gray-400 transition-transform" :class="{ 'rotate-180': expanded.includes(emp.employee_id) }"
              fill="none" viewBox="0 0 24 24" stroke="currentColor">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 9l-7 7-7-7" />
            </svg>
          </div>
        </div>

        <!-- Expanded Balance Table -->
        <div v-if="expanded.includes(emp.employee_id)">
          <table class="min-w-full divide-y divide-gray-200">
            <thead class="bg-gray-50">
              <tr>
                <th class="px-6 py-2 text-left text-xs font-medium text-gray-500 uppercase">Leave Type</th>
                <th class="px-6 py-2 text-right text-xs font-medium text-gray-500 uppercase">Total Days</th>
                <th class="px-6 py-2 text-right text-xs font-medium text-gray-500 uppercase">Used</th>
                <th class="px-6 py-2 text-right text-xs font-medium text-gray-500 uppercase">Pending</th>
                <th class="px-6 py-2 text-right text-xs font-medium text-gray-500 uppercase">Remaining</th>
                <th class="px-6 py-2 text-right text-xs font-medium text-gray-500 uppercase">Carry Over</th>
                <th class="px-6 py-2 text-center text-xs font-medium text-gray-500 uppercase">Actions</th>
              </tr>
            </thead>
            <tbody class="bg-white divide-y divide-gray-200">
              <tr v-for="bal in emp.balances" :key="bal.id" class="hover:bg-gray-50">
                <td class="px-6 py-3 text-sm text-gray-900 font-medium">
                  {{ bal.leave_type_name }}
                  <span class="text-xs text-gray-400 ml-1">({{ bal.leave_type_code }})</span>
                </td>
                <td class="px-6 py-3 text-right">
                  <template v-if="editing === bal.id">
                    <input v-model.number="editForm.total_days" type="number" step="0.5" min="0"
                      class="w-20 px-2 py-1 border border-blue-300 rounded text-sm text-right focus:ring-2 focus:ring-blue-500" />
                  </template>
                  <span v-else class="text-sm font-semibold text-gray-800">{{ bal.total_days }}</span>
                </td>
                <td class="px-6 py-3 text-sm text-right text-orange-600">{{ bal.used_days }}</td>
                <td class="px-6 py-3 text-sm text-right text-yellow-600">{{ bal.pending_days }}</td>
                <td class="px-6 py-3 text-right">
                  <span class="text-sm font-bold" :class="Number(bal.remaining_days) <= 0 ? 'text-red-600' : 'text-green-600'">
                    {{ bal.remaining_days }}
                  </span>
                </td>
                <td class="px-6 py-3 text-right">
                  <template v-if="editing === bal.id">
                    <input v-model.number="editForm.carried_over_days" type="number" step="0.5" min="0"
                      class="w-20 px-2 py-1 border border-blue-300 rounded text-sm text-right focus:ring-2 focus:ring-blue-500" />
                  </template>
                  <span v-else class="text-sm text-gray-500">{{ bal.carried_over_days }}</span>
                </td>
                <td class="px-6 py-3 text-center">
                  <template v-if="editing === bal.id">
                    <div class="flex items-center justify-center space-x-2">
                      <button @click="saveBalance(bal, emp)" :disabled="saveLoading"
                        class="text-green-600 hover:text-green-800 text-sm font-medium disabled:opacity-50">
                        {{ saveLoading ? 'Saving...' : 'Save' }}
                      </button>
                      <button @click="cancelEdit" class="text-gray-500 hover:text-gray-700 text-sm">Cancel</button>
                    </div>
                  </template>
                  <button v-else @click="startEdit(bal)" class="text-blue-600 hover:text-blue-800 text-sm font-medium">
                    Edit
                  </button>
                </td>
              </tr>
            </tbody>
          </table>
        </div>
      </div>
    </div>

    <!-- Initialize Confirmation Modal -->
    <div v-if="showInitConfirm" class="fixed inset-0 z-50 flex items-center justify-center">
      <div class="absolute inset-0 bg-black/50" @click="showInitConfirm = false"></div>
      <div class="relative bg-white rounded-xl p-6 w-full max-w-md shadow-xl">
        <p class="text-gray-800 mb-4">Initialize missing leave balances for all active employees? This will not overwrite existing balances.</p>
        <div class="flex justify-end gap-3">
          <button @click="showInitConfirm = false" class="px-4 py-2 text-gray-700 hover:bg-gray-100 rounded-lg">Cancel</button>
          <button @click="initializeAll" class="px-4 py-2 bg-blue-600 text-white rounded-lg hover:bg-blue-700">Initialize</button>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, computed, reactive, onMounted } from 'vue'
import hrService from '@/services/hr'
import { useToast } from '@/composables/useToast'

const toast = useToast()
const { success: showToast } = toast

const loading = ref(true)
const showInitConfirm = ref(false)
const employees = ref([])
const expanded = ref([])
const search = ref('')
const selectedYear = ref(new Date().getFullYear())
const editing = ref(null)
const editForm = reactive({ total_days: 0, carried_over_days: 0 })
const saveLoading = ref(false)
const initLoading = ref(false)

const yearOptions = computed(() => {
  const current = new Date().getFullYear()
  return [current - 1, current, current + 1]
})

const filteredEmployees = computed(() => {
  if (!search.value) return employees.value
  const q = search.value.toLowerCase()
  return employees.value.filter(emp =>
    emp.employee_name.toLowerCase().includes(q) || emp.employee_email.toLowerCase().includes(q)
  )
})

const initials = (name) => {
  if (!name) return '?'
  return name.split(' ').map(n => n[0]).join('').substring(0, 2).toUpperCase()
}

const balanceColor = (bal) => {
  const remaining = Number(bal.remaining_days)
  const total = Number(bal.total_days)
  if (remaining <= 0) return 'bg-red-100 text-red-700'
  if (remaining <= total * 0.25) return 'bg-yellow-100 text-yellow-700'
  return 'bg-green-100 text-green-700'
}

const toggleExpand = (id) => {
  const idx = expanded.value.indexOf(id)
  if (idx >= 0) {
    expanded.value.splice(idx, 1)
  } else {
    expanded.value.push(id)
  }
}

const startEdit = (bal) => {
  editing.value = bal.id
  editForm.total_days = Number(bal.total_days)
  editForm.carried_over_days = Number(bal.carried_over_days)
}

const cancelEdit = () => {
  editing.value = null
}


const saveBalance = async (bal, emp) => {
  saveLoading.value = true
  try {
    await hrService.updateLeaveBalance(bal.id, {
      total_days: editForm.total_days,
      carried_over_days: editForm.carried_over_days,
    })
    // Update local data
    bal.total_days = editForm.total_days
    bal.carried_over_days = editForm.carried_over_days
    bal.remaining_days = editForm.total_days - Number(bal.used_days) - Number(bal.pending_days)
    editing.value = null
    showToast(`Updated ${bal.leave_type_name} for ${emp.employee_name}`)
  } catch (err) {
    toast.error(err.response?.data?.message || 'Failed to update balance')
  } finally {
    saveLoading.value = false
  }
}

const loadData = async () => {
  loading.value = true
  try {
    const res = await hrService.getAllLeaveBalances({ year: selectedYear.value })
    employees.value = res.data || []
  } catch (err) {
    console.error('Failed to load balances:', err)
  } finally {
    loading.value = false
  }
}

const initializeAll = async () => {
  showInitConfirm.value = false
  initLoading.value = true
  try {
    // Get all active employees
    const empRes = await hrService.getEmployees({ employment_status: 'active', per_page: 500 })
    const emps = empRes.data || []
    let initialized = 0
    for (const emp of emps) {
      try {
        await hrService.initializeLeaveBalances(emp.id, { year: selectedYear.value })
        initialized++
      } catch (e) {
        // Skip if already initialized
      }
    }
    showToast(`Initialized balances for ${initialized} employees`)
    await loadData()
  } catch (err) {
    toast.error(err.response?.data?.message || 'Failed to initialize balances')
  } finally {
    initLoading.value = false
  }
}

onMounted(loadData)
</script>
