<template>
  <div class="p-6">
    <!-- Header -->
    <div class="mb-6">
      <router-link to="/hr/employees" class="text-blue-600 hover:text-blue-800 text-sm mb-2 inline-flex items-center">
        <svg class="h-4 w-4 mr-1" fill="none" viewBox="0 0 24 24" stroke="currentColor"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 19l-7-7 7-7" /></svg>
        Back to Employees
      </router-link>
      <h1 class="text-2xl font-bold text-gray-800">
        Employee Details<span v-if="employeeName" class="text-gray-500 font-normal"> — {{ employeeName }}</span>
      </h1>
    </div>

    <!-- Loading -->
    <div v-if="pageLoading" class="flex justify-center py-12">
      <div class="animate-spin h-8 w-8 border-4 border-blue-500 rounded-full border-t-transparent"></div>
    </div>

    <!-- Form -->
    <form v-else @submit.prevent="saveEmployee" class="space-y-6">
      <!-- User Selection (only for create) -->
      <div v-if="!isEdit && !isDetail" class="bg-white rounded-lg shadow p-6">
        <h2 class="text-lg font-semibold text-gray-800 mb-4">Link to User Account</h2>
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-1">User *</label>
          <!-- Pre-selected user (from Setup HR link) -->
          <div v-if="preselectedUser" class="w-full px-3 py-2 border border-gray-200 rounded-lg bg-gray-50 text-gray-800">
            {{ preselectedUser.name }} ({{ preselectedUser.email }})
          </div>
          <!-- Dropdown for manual selection -->
          <select v-else v-model="form.user_id" required class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500">
            <option value="">Select User</option>
            <option v-for="user in availableUsers" :key="user.id" :value="user.id">
              {{ user.name }} ({{ user.email }})
            </option>
          </select>
          <p v-if="!preselectedUser" class="text-xs text-gray-500 mt-1">Only users not yet linked to an HR employee record are shown.</p>
        </div>
      </div>

      <!-- Basic Info -->
      <div class="bg-white rounded-lg shadow p-6">
        <h2 class="text-lg font-semibold text-gray-800 mb-4">Employment Details</h2>
        <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Clinic/Branch</label>
            <select v-model="form.clinic_id" :disabled="isDetail" class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 disabled:bg-gray-100 disabled:cursor-not-allowed">
              <option value="">No clinic assigned</option>
              <option v-for="c in clinics" :key="c.id" :value="c.id">{{ c.name }}</option>
            </select>
          </div>
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Position *</label>
            <select v-model="form.position_id" required :disabled="isDetail" class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 disabled:bg-gray-100 disabled:cursor-not-allowed">
              <option value="">Select Position</option>
              <option v-for="pos in positions" :key="pos.id" :value="pos.id">{{ pos.title }}</option>
            </select>
          </div>
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Employment Type *</label>
            <select v-model="form.employment_type" required :disabled="isDetail" class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 disabled:bg-gray-100 disabled:cursor-not-allowed">
              <option value="">Select Type</option>
              <option value="full_time">Full Time</option>
              <option value="part_time">Part Time</option>
              <option value="contract">Contract</option>
              <option value="probationary">Probationary</option>
            </select>
          </div>
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Employment Status *</label>
            <select v-model="form.employment_status" required :disabled="isDetail" class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 disabled:bg-gray-100 disabled:cursor-not-allowed">
              <option value="active">Active</option>
              <option value="on_leave">On Leave</option>
              <option value="suspended">Suspended</option>
              <option value="terminated">Terminated</option>
              <option value="resigned">Resigned</option>
            </select>
          </div>
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Work Schedule</label>
            <select v-model="form.work_schedule_id" :disabled="isDetail" class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 disabled:bg-gray-100 disabled:cursor-not-allowed">
              <option value="">No schedule assigned</option>
              <option v-for="ws in workSchedules" :key="ws.id" :value="ws.id">{{ ws.name }}</option>
            </select>
          </div>
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Date Hired *</label>
            <input v-model="form.date_hired" type="date" required :disabled="isDetail" class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent disabled:bg-gray-100 disabled:cursor-not-allowed" />
          </div>
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Pay Frequency *</label>
            <select v-model="form.pay_frequency" required :disabled="isDetail" class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 disabled:bg-gray-100 disabled:cursor-not-allowed">
              <option value="monthly">Monthly</option>
              <option value="semi_monthly">Semi-Monthly</option>
              <option value="weekly">Weekly</option>
            </select>
          </div>
        </div>
      </div>

      <!-- Salary & Banking -->
      <div class="bg-white rounded-lg shadow p-6">
        <h2 class="text-lg font-semibold text-gray-800 mb-4">Salary & Banking</h2>
        <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Basic Salary *</label>
            <input v-model.number="form.basic_salary" type="number" step="0.01" min="0" required :disabled="isDetail" class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent disabled:bg-gray-100 disabled:cursor-not-allowed" />
          </div>
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Bank Name</label>
            <input v-model="form.bank_name" type="text" :disabled="isDetail" class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent disabled:bg-gray-100 disabled:cursor-not-allowed" />
          </div>
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Bank Account Number</label>
            <input v-model="form.bank_account_number" type="text" :disabled="isDetail" class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent disabled:bg-gray-100 disabled:cursor-not-allowed" />
          </div>
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Bank Account Name</label>
            <input v-model="form.bank_account_name" type="text" :disabled="isDetail" class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent disabled:bg-gray-100 disabled:cursor-not-allowed" />
          </div>
        </div>
      </div>

      <!-- Government IDs -->
      <div class="bg-white rounded-lg shadow p-6">
        <h2 class="text-lg font-semibold text-gray-800 mb-4">Government IDs</h2>
        <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">SSS Number</label>
            <input v-model="form.sss_number" type="text" :disabled="isDetail" class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent disabled:bg-gray-100 disabled:cursor-not-allowed" />
          </div>
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">PhilHealth Number</label>
            <input v-model="form.philhealth_number" type="text" :disabled="isDetail" class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent disabled:bg-gray-100 disabled:cursor-not-allowed" />
          </div>
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Pag-IBIG Number</label>
            <input v-model="form.pagibig_number" type="text" :disabled="isDetail" class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent disabled:bg-gray-100 disabled:cursor-not-allowed" />
          </div>
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">TIN</label>
            <input v-model="form.tax_id_number" type="text" :disabled="isDetail" class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent disabled:bg-gray-100 disabled:cursor-not-allowed" />
          </div>
        </div>
      </div>

      <!-- Emergency Contact -->
      <div class="bg-white rounded-lg shadow p-6">
        <h2 class="text-lg font-semibold text-gray-800 mb-4">Emergency Contact</h2>
        <div class="grid grid-cols-1 md:grid-cols-3 gap-4">
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Contact Name</label>
            <input v-model="form.emergency_contact_name" type="text" :disabled="isDetail" class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent disabled:bg-gray-100 disabled:cursor-not-allowed" />
          </div>
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Contact Phone</label>
            <input v-model="form.emergency_contact_phone" type="text" :disabled="isDetail" class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent disabled:bg-gray-100 disabled:cursor-not-allowed" />
          </div>
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Relationship</label>
            <input v-model="form.emergency_contact_relationship" type="text" :disabled="isDetail" class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent disabled:bg-gray-100 disabled:cursor-not-allowed" placeholder="e.g. Spouse, Parent" />
          </div>
        </div>
      </div>

      <!-- Error & Submit -->
      <div v-if="formError" class="bg-red-50 text-red-600 p-4 rounded-lg">{{ formError }}</div>
      <div class="flex justify-end space-x-3">
        <router-link to="/hr/employees" class="px-6 py-2 text-gray-700 border border-gray-300 rounded-lg hover:bg-gray-50">
          {{ isDetail ? 'Back' : 'Cancel' }}
        </router-link>
        <router-link
          v-if="isDetail"
          :to="`/hr/employees/${route.params.id}/edit`"
          class="px-6 py-2 bg-blue-600 text-white rounded-lg hover:bg-blue-700 inline-flex items-center"
        >
          Edit Employee
        </router-link>
        <button v-else type="submit" :disabled="saving" class="px-6 py-2 bg-blue-600 text-white rounded-lg hover:bg-blue-700 disabled:opacity-50">
          {{ saving ? 'Saving...' : (isEdit ? 'Update Employee' : 'Create Employee') }}
        </button>
      </div>
    </form>
  </div>
</template>

<script setup>
import { ref, reactive, computed, onMounted } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import hrService from '@/services/hr'
import clinicService from '@/services/clinics'

const route = useRoute()
const router = useRouter()

const isDetail = computed(() => route.name === 'hr-employee-detail')
const isEdit = computed(() => !!route.params.id && !isDetail.value)
const pageLoading = ref(true)
const saving = ref(false)
const formError = ref('')

const availableUsers = ref([])
const employeeName = ref('')
const preselectedUser = ref(null)
const positions = ref([])
const workSchedules = ref([])
const clinics = ref([])

const form = reactive({
  user_id: '',
  clinic_id: '',
  position_id: '',
  work_schedule_id: '',
  employment_type: 'full_time',
  employment_status: 'active',
  date_hired: new Date().toISOString().split('T')[0],
  pay_frequency: 'semi_monthly',
  basic_salary: '',
  bank_name: '',
  bank_account_number: '',
  bank_account_name: '',
  sss_number: '',
  philhealth_number: '',
  pagibig_number: '',
  tax_id_number: '',
  emergency_contact_name: '',
  emergency_contact_phone: '',
  emergency_contact_relationship: '',
})

const loadFormData = async () => {
  pageLoading.value = true
  try {
    const posRes = await hrService.getPositions({ per_page: 100 })
    positions.value = posRes.data || []

    const wsRes = await hrService.getWorkSchedules({ per_page: 100 })
    workSchedules.value = wsRes.data || []

    try {
      const clinicRes = await clinicService.getClinics({ per_page: 100 })
      clinics.value = clinicRes.data?.data || clinicRes.data || []
    } catch { /* clinics optional */ }

    if (!isEdit.value && !isDetail.value) {
      // Check if user_id is pre-selected from Setup HR link
      const queryUserId = route.query.user_id
      if (queryUserId) {
        // Check if this user already has an HR employee record
        const existingRes = await hrService.getEmployees({ user_id: queryUserId, per_page: 1 })
        const existingEmployees = existingRes.data || []
        if (existingEmployees.length > 0) {
          // Redirect to edit instead of create
          router.replace(`/hr/employees/${existingEmployees[0].id}/edit`)
          return
        }
        form.user_id = parseInt(queryUserId)

        // Resolve the name and email from the API rather than the query
        // string, so staff details never appear in the address bar.
        const usersRes = await hrService.getAvailableUsers()
        const match = (usersRes.data || []).find(u => u.id === parseInt(queryUserId))
        preselectedUser.value = {
          id: parseInt(queryUserId),
          name: match?.name || `User #${queryUserId}`,
          email: match?.email || '',
        }
      } else {
        // Only load available users list when no user is pre-selected
        const usersRes = await hrService.getAvailableUsers()
        availableUsers.value = usersRes.data || []
      }
    } else if (route.params.id) {
      const empRes = await hrService.getEmployee(route.params.id)
      const emp = empRes.data
      employeeName.value = emp.user?.name || emp.full_name || ''
      Object.assign(form, {
        user_id: emp.user_id,
        clinic_id: emp.clinic_id || '',
        position_id: emp.position_id || '',
        work_schedule_id: emp.work_schedule_id || '',
        employment_type: emp.employment_type,
        employment_status: emp.employment_status,
        date_hired: emp.date_hired ? emp.date_hired.substring(0, 10) : '',
        pay_frequency: emp.pay_frequency,
        basic_salary: emp.basic_salary,
        bank_name: emp.bank_name || '',
        bank_account_number: emp.bank_account_number || '',
        bank_account_name: emp.bank_account_name || '',
        sss_number: emp.sss_number || '',
        philhealth_number: emp.philhealth_number || '',
        pagibig_number: emp.pagibig_number || '',
        tax_id_number: emp.tax_id_number || '',
        emergency_contact_name: emp.emergency_contact_name || '',
        emergency_contact_phone: emp.emergency_contact_phone || '',
        emergency_contact_relationship: emp.emergency_contact_relationship || '',
      })
    }
  } catch (err) {
    console.error('Failed to load form data:', err)
    formError.value = 'Failed to load required data'
  } finally {
    pageLoading.value = false
  }
}

const saveEmployee = async () => {
  saving.value = true
  formError.value = ''
  try {
    if (isEdit.value) {
      await hrService.updateEmployee(route.params.id, form)
    } else {
      await hrService.createEmployee(form)
    }
    router.push('/hr/employees')
  } catch (err) {
    const errors = err.response?.data?.errors
    if (errors) {
      formError.value = Object.values(errors).flat().join(', ')
    } else {
      formError.value = err.response?.data?.message || 'Failed to save employee'
    }
  } finally {
    saving.value = false
  }
}

onMounted(loadFormData)
</script>
