<template>
  <div class="p-6">
    <!-- Header -->
    <div class="flex justify-between items-center mb-6">
      <div>
        <h1 class="text-2xl font-bold text-gray-800">Clinic Holidays</h1>
        <p class="text-gray-500 mt-1">Manage clinic-wide holidays and blackout dates</p>
      </div>
      <button
        v-if="canManage"
        @click="openCreateModal"
        class="bg-blue-600 text-white px-4 py-2 rounded-lg hover:bg-blue-700 transition-colors"
      >
        + Add Holiday
      </button>
    </div>

    <!-- Filters -->
    <div class="bg-white rounded-lg shadow p-4 mb-6">
      <div class="flex flex-wrap gap-4 items-center">
        <select v-model="filters.year" @change="loadData" class="px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500">
          <option v-for="y in yearOptions" :key="y" :value="y">{{ y }}</option>
        </select>
        <select v-model="filters.type" @change="loadData" class="px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500">
          <option value="">All Types</option>
          <option value="holiday">Holiday</option>
          <option value="blackout">Blackout</option>
        </select>
      </div>
    </div>

    <!-- Loading -->
    <div v-if="loading" class="flex justify-center py-12">
      <div class="animate-spin h-8 w-8 border-4 border-blue-500 rounded-full border-t-transparent"></div>
    </div>

    <!-- Empty State -->
    <div v-else-if="holidays.length === 0" class="bg-white rounded-lg shadow p-12 text-center">
      <svg class="mx-auto h-12 w-12 text-gray-400" fill="none" viewBox="0 0 24 24" stroke="currentColor">
        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M8 7V3m8 4V3m-9 8h10M5 21h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v12a2 2 0 002 2z" />
      </svg>
      <h3 class="mt-2 text-sm font-medium text-gray-900">No holidays found</h3>
      <p class="mt-1 text-sm text-gray-500">Add clinic holidays to block booking on those dates.</p>
    </div>

    <!-- Table -->
    <div v-else class="bg-white rounded-lg shadow overflow-hidden">
      <table class="min-w-full divide-y divide-gray-200">
        <thead class="bg-gray-50">
          <tr>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Date</th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Name</th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Branch</th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Type</th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Recurring</th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Reason</th>
            <th v-if="canManage" class="px-6 py-3 text-right text-xs font-medium text-gray-500 uppercase tracking-wider">Actions</th>
          </tr>
        </thead>
        <tbody class="bg-white divide-y divide-gray-200">
          <tr v-for="holiday in holidays" :key="holiday.id" class="hover:bg-gray-50">
            <td class="px-6 py-4 whitespace-nowrap text-sm font-medium text-gray-900">
              {{ formatDate(holiday.date) }}
            </td>
            <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-900">{{ holiday.name }}</td>
            <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-700">{{ holiday.clinic?.name || '-' }}</td>
            <td class="px-6 py-4 whitespace-nowrap">
              <span :class="[
                'px-2 py-1 text-xs font-medium rounded-full',
                holiday.type === 'holiday' ? 'bg-green-100 text-green-700' : 'bg-red-100 text-red-700'
              ]">
                {{ holiday.type === 'holiday' ? 'Holiday' : 'Blackout' }}
              </span>
            </td>
            <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-500">
              {{ holiday.is_recurring ? 'Yes' : 'No' }}
            </td>
            <td class="px-6 py-4 text-sm text-gray-500 max-w-xs truncate">{{ holiday.reason || '-' }}</td>
            <td v-if="canManage" class="px-6 py-4 whitespace-nowrap text-right text-sm space-x-2">
              <button @click="openEditModal(holiday)" class="text-blue-600 hover:text-blue-800">Edit</button>
              <button @click="confirmDelete(holiday)" class="text-red-600 hover:text-red-800">Delete</button>
            </td>
          </tr>
        </tbody>
      </table>
    </div>

    <!-- Create/Edit Modal -->
    <div v-if="showModal" class="fixed inset-0 z-50 overflow-y-auto">
      <div class="flex items-center justify-center min-h-screen px-4">
        <div class="fixed inset-0 bg-black/50 backdrop-blur-sm" @click="showModal = false"></div>
        <div class="relative bg-white rounded-2xl shadow-xl w-full max-w-md p-6 z-10">
          <h3 class="text-lg font-bold text-gray-900 mb-4">
            {{ editingHoliday ? 'Edit Holiday' : 'Add Holiday' }}
          </h3>
          <form @submit.prevent="saveHoliday" class="space-y-4">
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-1">Name</label>
              <input v-model="form.name" type="text" required class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500" placeholder="e.g. Christmas Day" />
            </div>
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-1">Date</label>
              <input v-model="form.date" type="date" required class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500" />
            </div>
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-1">Clinic</label>
              <select v-model="form.clinic_id" required class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500">
                <option value="" disabled>Select a clinic</option>
                <option v-for="clinic in clinics" :key="clinic.id" :value="clinic.id">{{ clinic.name }}</option>
              </select>
            </div>
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-1">Type</label>
              <select v-model="form.type" class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500">
                <option value="holiday">Holiday</option>
                <option value="blackout">Blackout</option>
              </select>
            </div>
            <div class="flex items-center">
              <input v-model="form.is_recurring" type="checkbox" id="is_recurring" class="h-4 w-4 text-blue-600 rounded border-gray-300" />
              <label for="is_recurring" class="ml-2 text-sm text-gray-700">Recurring annually</label>
            </div>
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-1">Reason (optional)</label>
              <textarea v-model="form.reason" rows="2" class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500" placeholder="Why is the clinic closed?"></textarea>
            </div>

            <p v-if="formError" class="text-sm text-red-600">{{ formError }}</p>

            <div class="flex justify-end space-x-3 pt-2">
              <button type="button" @click="showModal = false" class="px-4 py-2 text-sm font-medium text-gray-700 bg-gray-100 rounded-lg hover:bg-gray-200">Cancel</button>
              <button type="submit" :disabled="saving" class="px-4 py-2 text-sm font-medium text-white bg-blue-600 rounded-lg hover:bg-blue-700 disabled:opacity-50">
                {{ saving ? 'Saving...' : 'Save' }}
              </button>
            </div>
          </form>
        </div>
      </div>
    </div>

    <!-- Delete Confirmation -->
    <div v-if="deleteHoliday" class="fixed inset-0 z-50 overflow-y-auto">
      <div class="flex items-center justify-center min-h-screen px-4">
        <div class="fixed inset-0 bg-black/50 backdrop-blur-sm" @click="deleteHoliday = null"></div>
        <div class="relative bg-white rounded-2xl shadow-xl w-full max-w-sm p-6 z-10 text-center">
          <div class="mx-auto flex items-center justify-center h-12 w-12 rounded-full bg-red-100 mb-4">
            <svg class="h-6 w-6 text-red-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 7l-.867 12.142A2 2 0 0116.138 21H7.862a2 2 0 01-1.995-1.858L5 7m5 4v6m4-6v6m1-10V4a1 1 0 00-1-1h-4a1 1 0 00-1 1v3M4 7h16" />
            </svg>
          </div>
          <h3 class="text-lg font-bold text-gray-900 mb-2">Delete Holiday</h3>
          <p class="text-sm text-gray-600 mb-6">
            Are you sure you want to delete <strong>{{ deleteHoliday.name }}</strong>?
          </p>
          <div class="flex justify-center space-x-3">
            <button @click="deleteHoliday = null" class="px-4 py-2 text-sm font-medium text-gray-700 bg-gray-100 rounded-lg hover:bg-gray-200">Cancel</button>
            <button @click="performDelete" :disabled="deleting" class="px-4 py-2 text-sm font-medium text-white bg-red-600 rounded-lg hover:bg-red-700 disabled:opacity-50">
              {{ deleting ? 'Deleting...' : 'Delete' }}
            </button>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, reactive, computed, onMounted } from 'vue'
import { useAuthStore } from '@/stores/auth'
import api from '@/services/api'

const authStore = useAuthStore()

const currentYear = new Date().getFullYear()
const yearOptions = [currentYear - 1, currentYear, currentYear + 1, currentYear + 2]

const holidays = ref([])
const clinics = ref([])
const loading = ref(true)
const showModal = ref(false)
const editingHoliday = ref(null)
const saving = ref(false)
const formError = ref('')
const deleteHoliday = ref(null)
const deleting = ref(false)

const filters = reactive({
  year: currentYear,
  type: '',
})

const form = reactive({
  clinic_id: '',
  name: '',
  date: '',
  type: 'holiday',
  is_recurring: false,
  reason: '',
})

const canManage = computed(() => {
  if (authStore.user?.access_level === 0) return true
  const perms = authStore.user?.permissions || []
  return perms.includes('manage_clinic_holidays')
})

const formatDate = (dateStr) => {
  if (!dateStr) return ''
  // Handle both "2026-03-21" and "2026-03-21T00:00:00.000000Z" formats
  const dateOnly = dateStr.split('T')[0]
  const d = new Date(dateOnly + 'T00:00:00')
  return d.toLocaleDateString('en-US', { weekday: 'short', year: 'numeric', month: 'short', day: 'numeric' })
}

const loadData = async () => {
  loading.value = true
  try {
    const params = { year: filters.year }
    if (filters.type) params.type = filters.type
    const res = await api.get('/clinic-holidays', { params })
    holidays.value = res.data.data || []
  } catch (err) {
    console.error('Failed to load holidays:', err)
  } finally {
    loading.value = false
  }
}

const openCreateModal = () => {
  editingHoliday.value = null
  form.clinic_id = clinics.value.length === 1 ? clinics.value[0].id : ''
  form.name = ''
  form.date = ''
  form.type = 'holiday'
  form.is_recurring = false
  form.reason = ''
  formError.value = ''
  showModal.value = true
}

const openEditModal = (holiday) => {
  editingHoliday.value = holiday
  form.clinic_id = holiday.clinic_id || ''
  form.name = holiday.name
  form.date = holiday.date?.split('T')[0] || holiday.date
  form.type = holiday.type
  form.is_recurring = holiday.is_recurring
  form.reason = holiday.reason || ''
  formError.value = ''
  showModal.value = true
}

const saveHoliday = async () => {
  saving.value = true
  formError.value = ''
  try {
    if (editingHoliday.value) {
      await api.put(`/clinic-holidays/${editingHoliday.value.id}`, { ...form })
    } else {
      await api.post('/clinic-holidays', { ...form })
    }
    showModal.value = false
    await loadData()
  } catch (err) {
    formError.value = err.response?.data?.message || 'Failed to save holiday.'
  } finally {
    saving.value = false
  }
}

const confirmDelete = (holiday) => {
  deleteHoliday.value = holiday
}

const performDelete = async () => {
  deleting.value = true
  try {
    await api.delete(`/clinic-holidays/${deleteHoliday.value.id}`)
    deleteHoliday.value = null
    await loadData()
  } catch (err) {
    console.error('Failed to delete:', err)
  } finally {
    deleting.value = false
  }
}

const loadClinics = async () => {
  try {
    const res = await api.get('/clinics/active')
    clinics.value = res.data.data || res.data || []
  } catch (err) {
    // Fallback: try owned clinic from auth store
    const owned = authStore.user?.owned_clinic
    if (owned) {
      clinics.value = [owned]
    }
  }
}

onMounted(() => {
  loadClinics()
  loadData()
})
</script>
