<template>
  <div class="max-w-2xl mx-auto">
    <div class="mb-6">
      <h1 class="text-2xl font-bold text-gray-800">Create Payroll Run</h1>
      <p class="text-gray-500 mt-1">Set up a new payroll period</p>
    </div>

    <form @submit.prevent="createPayroll" class="bg-white rounded-lg shadow p-6 space-y-5">
      <!-- Pay Frequency -->
      <div>
        <label class="block text-sm font-medium text-gray-700 mb-1">Pay Frequency <span class="text-red-500">*</span></label>
        <select v-model="form.pay_frequency" required @change="autoFillDates"
          class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-blue-500">
          <option value="monthly">Monthly</option>
          <option value="semi_monthly">Semi-Monthly</option>
          <option value="weekly">Weekly</option>
        </select>
      </div>

      <!-- Period -->
      <div class="grid grid-cols-2 gap-4">
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-1">Period Start <span class="text-red-500">*</span></label>
          <input v-model="form.period_start" type="date" required
            class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-blue-500" />
        </div>
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-1">Period End <span class="text-red-500">*</span></label>
          <input v-model="form.period_end" type="date" required :min="form.period_start"
            class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-blue-500" />
        </div>
      </div>

      <!-- Pay Date -->
      <div>
        <label class="block text-sm font-medium text-gray-700 mb-1">Pay Date <span class="text-red-500">*</span></label>
        <input v-model="form.pay_date" type="date" required :min="form.period_end"
          class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-blue-500" />
        <p class="text-xs text-gray-400 mt-1">The date employees will be paid</p>
      </div>

      <!-- Notes -->
      <div>
        <label class="block text-sm font-medium text-gray-700 mb-1">Notes</label>
        <textarea v-model="form.notes" rows="2" placeholder="Optional notes about this payroll run..."
          class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-blue-500"></textarea>
      </div>

      <!-- Error -->
      <div v-if="formError" class="bg-red-50 border border-red-200 rounded-lg p-3">
        <p class="text-red-600 text-sm">{{ formError }}</p>
      </div>

      <!-- Info Box -->
      <div class="bg-blue-50 border border-blue-200 rounded-lg p-4 text-sm text-blue-700">
        After creating the payroll run, you'll be taken to the detail page where you can compute payroll items for employees and submit for approval.
      </div>

      <!-- Actions -->
      <div class="flex justify-end space-x-3 pt-4 border-t">
        <router-link to="/hr/payroll"
          class="px-4 py-2 text-gray-700 border border-gray-300 rounded-lg hover:bg-gray-50">
          Cancel
        </router-link>
        <button type="submit" :disabled="saving"
          class="px-6 py-2 bg-blue-600 text-white rounded-lg hover:bg-blue-700 disabled:opacity-50">
          {{ saving ? 'Creating...' : 'Create Payroll Run' }}
        </button>
      </div>
    </form>
  </div>
</template>

<script setup>
import { ref, reactive } from 'vue'
import { useRouter } from 'vue-router'
import hrService from '@/services/hr'

const router = useRouter()
const saving = ref(false)
const formError = ref('')

const form = reactive({
  pay_frequency: 'semi_monthly',
  period_start: '',
  period_end: '',
  pay_date: '',
  notes: '',
})

const autoFillDates = () => {
  const now = new Date()
  const year = now.getFullYear()
  const month = now.getMonth()

  if (form.pay_frequency === 'monthly') {
    form.period_start = formatDateStr(new Date(year, month, 1))
    form.period_end = formatDateStr(new Date(year, month + 1, 0))
    form.pay_date = formatDateStr(new Date(year, month + 1, 5))
  } else if (form.pay_frequency === 'semi_monthly') {
    const day = now.getDate()
    if (day <= 15) {
      form.period_start = formatDateStr(new Date(year, month, 1))
      form.period_end = formatDateStr(new Date(year, month, 15))
      form.pay_date = formatDateStr(new Date(year, month, 20))
    } else {
      form.period_start = formatDateStr(new Date(year, month, 16))
      form.period_end = formatDateStr(new Date(year, month + 1, 0))
      form.pay_date = formatDateStr(new Date(year, month + 1, 5))
    }
  } else if (form.pay_frequency === 'weekly') {
    const dayOfWeek = now.getDay()
    const monday = new Date(now)
    monday.setDate(now.getDate() - (dayOfWeek === 0 ? 6 : dayOfWeek - 1))
    const sunday = new Date(monday)
    sunday.setDate(monday.getDate() + 6)
    const payDay = new Date(sunday)
    payDay.setDate(sunday.getDate() + 3)
    form.period_start = formatDateStr(monday)
    form.period_end = formatDateStr(sunday)
    form.pay_date = formatDateStr(payDay)
  }
}

const formatDateStr = (d) => {
  return `${d.getFullYear()}-${String(d.getMonth() + 1).padStart(2, '0')}-${String(d.getDate()).padStart(2, '0')}`
}

const createPayroll = async () => {
  saving.value = true
  formError.value = ''
  try {
    const res = await hrService.createPayrollRun(form)
    router.push(`/hr/payroll/${res.data.id}`)
  } catch (err) {
    formError.value = err.response?.data?.message || Object.values(err.response?.data?.errors || {}).flat().join(', ') || 'Failed to create payroll run'
  } finally {
    saving.value = false
  }
}

// Auto-fill dates on load
autoFillDates()
</script>
