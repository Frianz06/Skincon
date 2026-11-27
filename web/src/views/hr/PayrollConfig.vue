<template>
  <div class="p-6 max-w-3xl mx-auto">
    <div class="mb-6">
      <h1 class="text-2xl font-bold text-gray-800">Payroll Configuration</h1>
      <p class="text-gray-500 mt-1">Configure payroll rules, rates, and multipliers for your clinic</p>
    </div>

    <div v-if="loading" class="flex justify-center py-12">
      <div class="animate-spin h-8 w-8 border-4 border-blue-500 rounded-full border-t-transparent"></div>
    </div>

    <form v-else @submit.prevent="save" class="space-y-6">
      <!-- Grace Period -->
      <div class="bg-white rounded-lg shadow p-6">
        <h2 class="text-lg font-semibold text-gray-800 mb-4">Grace Period</h2>
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-1">Grace Period (minutes)</label>
          <input v-model.number="form.grace_period_minutes" type="number" min="0" max="120"
            class="w-48 border rounded-lg px-3 py-2 text-sm">
          <p class="text-xs text-gray-400 mt-1">Employees clocking in within this window won't be marked late.</p>
        </div>
      </div>

      <!-- Late & Undertime -->
      <div class="bg-white rounded-lg shadow p-6">
        <h2 class="text-lg font-semibold text-gray-800 mb-4">Late & Undertime Deductions</h2>
        <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Late Deduction Type</label>
            <select v-model="form.late_deduction_type" class="w-full border rounded-lg px-3 py-2 text-sm">
              <option value="per_minute_salary">Per Minute (salary-based rate)</option>
              <option value="fixed">Fixed Amount</option>
              <option value="none">No Deduction</option>
            </select>
            <div v-if="form.late_deduction_type === 'fixed'" class="mt-2">
              <label class="block text-xs text-gray-500 mb-1">Fixed Amount</label>
              <input v-model.number="form.late_deduction_rate" type="number" min="0" step="0.01"
                class="w-full border rounded-lg px-3 py-2 text-sm">
            </div>
          </div>
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Undertime Deduction Type</label>
            <select v-model="form.undertime_deduction_type" class="w-full border rounded-lg px-3 py-2 text-sm">
              <option value="per_minute_salary">Per Minute (salary-based rate)</option>
              <option value="fixed">Fixed Amount</option>
              <option value="none">No Deduction</option>
            </select>
            <div v-if="form.undertime_deduction_type === 'fixed'" class="mt-2">
              <label class="block text-xs text-gray-500 mb-1">Fixed Amount</label>
              <input v-model.number="form.undertime_deduction_rate" type="number" min="0" step="0.01"
                class="w-full border rounded-lg px-3 py-2 text-sm">
            </div>
          </div>
        </div>
      </div>

      <!-- Overtime -->
      <div class="bg-white rounded-lg shadow p-6">
        <h2 class="text-lg font-semibold text-gray-800 mb-4">Overtime Multipliers</h2>
        <div class="grid grid-cols-2 md:grid-cols-4 gap-4">
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Regular OT</label>
            <input v-model.number="form.ot_regular_multiplier" type="number" min="1" max="5" step="0.05"
              class="w-full border rounded-lg px-3 py-2 text-sm">
            <p class="text-xs text-gray-400 mt-1">e.g. 1.25 = 125%</p>
          </div>
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Rest Day OT</label>
            <input v-model.number="form.ot_rest_day_multiplier" type="number" min="1" max="5" step="0.05"
              class="w-full border rounded-lg px-3 py-2 text-sm">
          </div>
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Regular Holiday OT</label>
            <input v-model.number="form.ot_regular_holiday_multiplier" type="number" min="1" max="5" step="0.05"
              class="w-full border rounded-lg px-3 py-2 text-sm">
          </div>
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Special Holiday OT</label>
            <input v-model.number="form.ot_special_holiday_multiplier" type="number" min="1" max="5" step="0.05"
              class="w-full border rounded-lg px-3 py-2 text-sm">
          </div>
        </div>
        <div class="mt-4 grid grid-cols-2 gap-4">
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Minimum OT Minutes</label>
            <input v-model.number="form.minimum_ot_minutes" type="number" min="0" max="120"
              class="w-full border rounded-lg px-3 py-2 text-sm">
            <p class="text-xs text-gray-400 mt-1">OT shorter than this won't count</p>
          </div>
          <div class="flex items-end pb-2">
            <label class="flex items-center space-x-2">
              <input v-model="form.require_ot_approval" type="checkbox" class="rounded border-gray-300 text-blue-600">
              <span class="text-sm text-gray-700">Require OT approval</span>
            </label>
          </div>
        </div>
      </div>

      <!-- Holiday Rates -->
      <div class="bg-white rounded-lg shadow p-6">
        <h2 class="text-lg font-semibold text-gray-800 mb-4">Holiday Rates</h2>
        <div class="grid grid-cols-2 gap-4">
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Regular Holiday Rate</label>
            <input v-model.number="form.regular_holiday_rate" type="number" min="1" max="5" step="0.05"
              class="w-full border rounded-lg px-3 py-2 text-sm">
            <p class="text-xs text-gray-400 mt-1">e.g. 2.00 = 200% of daily rate</p>
          </div>
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Special Holiday Rate</label>
            <input v-model.number="form.special_holiday_rate" type="number" min="1" max="5" step="0.05"
              class="w-full border rounded-lg px-3 py-2 text-sm">
          </div>
        </div>
      </div>

      <!-- Night Differential -->
      <div class="bg-white rounded-lg shadow p-6">
        <h2 class="text-lg font-semibold text-gray-800 mb-4">Night Differential</h2>
        <div class="grid grid-cols-3 gap-4">
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Multiplier</label>
            <input v-model.number="form.night_diff_multiplier" type="number" min="1" max="3" step="0.05"
              class="w-full border rounded-lg px-3 py-2 text-sm">
          </div>
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Start Time</label>
            <input v-model="form.night_diff_start" type="time"
              class="w-full border rounded-lg px-3 py-2 text-sm">
          </div>
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">End Time</label>
            <input v-model="form.night_diff_end" type="time"
              class="w-full border rounded-lg px-3 py-2 text-sm">
          </div>
        </div>
      </div>

      <!-- Save -->
      <div class="flex justify-end">
        <button type="submit" :disabled="saving"
          class="bg-blue-600 text-white px-6 py-2 rounded-lg hover:bg-blue-700 text-sm font-medium disabled:opacity-50">
          {{ saving ? 'Saving...' : 'Save Configuration' }}
        </button>
      </div>

      <div v-if="saveMessage" class="text-center text-sm text-green-600 font-medium">{{ saveMessage }}</div>
    </form>
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import hrService from '@/services/hr'
import { useToast } from '@/composables/useToast'

const toast = useToast()
const loading = ref(true)
const saving = ref(false)
const saveMessage = ref('')

const form = ref({
  grace_period_minutes: 15,
  late_deduction_type: 'per_minute_salary',
  late_deduction_rate: 0,
  undertime_deduction_type: 'per_minute_salary',
  undertime_deduction_rate: 0,
  ot_regular_multiplier: 1.25,
  ot_rest_day_multiplier: 1.30,
  ot_regular_holiday_multiplier: 2.00,
  ot_special_holiday_multiplier: 1.30,
  regular_holiday_rate: 2.00,
  special_holiday_rate: 1.30,
  night_diff_multiplier: 1.10,
  night_diff_start: '22:00',
  night_diff_end: '06:00',
  minimum_ot_minutes: 30,
  require_ot_approval: true,
})

const loadData = async () => {
  loading.value = true
  try {
    const res = await hrService.getPayrollConfig()
    if (res.data) {
      Object.keys(form.value).forEach(key => {
        if (res.data[key] !== undefined) {
          let val = res.data[key]
          // Trim seconds from time fields
          if (typeof val === 'string' && val.match(/^\d{2}:\d{2}:\d{2}$/)) {
            val = val.substring(0, 5)
          }
          form.value[key] = val
        }
      })
    }
  } catch (err) {
    console.error('Failed to load config:', err)
  } finally {
    loading.value = false
  }
}

const save = async () => {
  saving.value = true
  saveMessage.value = ''
  try {
    await hrService.updatePayrollConfig(form.value)
    saveMessage.value = 'Configuration saved successfully!'
    setTimeout(() => { saveMessage.value = '' }, 3000)
  } catch (err) {
    toast.error(err.response?.data?.message || 'Failed to save configuration')
  } finally {
    saving.value = false
  }
}

onMounted(loadData)
</script>
