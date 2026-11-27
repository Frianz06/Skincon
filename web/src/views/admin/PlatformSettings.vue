<template>
  <div>
    <!-- Header -->
    <div class="flex flex-col sm:flex-row sm:items-center sm:justify-between mb-6">
      <div>
        <h1 class="text-2xl font-bold text-gray-900">Platform Settings</h1>
        <p class="mt-1 text-sm text-gray-500">Configure commission rates, subscription pricing, and discovery settings</p>
      </div>
      <button
        @click="saveSettings"
        :disabled="saving || !hasChanges"
        class="mt-4 sm:mt-0 inline-flex items-center px-4 py-2 bg-blue-600 text-white text-sm font-medium rounded-lg hover:bg-blue-700 disabled:opacity-50 disabled:cursor-not-allowed transition-colors"
      >
        <svg v-if="saving" class="animate-spin -ml-1 mr-2 h-4 w-4 text-white" fill="none" viewBox="0 0 24 24">
          <circle class="opacity-25" cx="12" cy="12" r="10" stroke="currentColor" stroke-width="4"></circle>
          <path class="opacity-75" fill="currentColor" d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4z"></path>
        </svg>
        {{ saving ? 'Saving...' : 'Save Changes' }}
      </button>
    </div>

    <!-- Loading -->
    <div v-if="loading" class="flex items-center justify-center py-12">
      <div class="animate-spin h-8 w-8 border-4 border-blue-500 rounded-full border-t-transparent"></div>
    </div>

    <!-- Settings Groups -->
    <div v-else class="space-y-6">
      <!-- Commission Settings -->
      <div class="bg-white border border-gray-200 rounded-xl shadow-sm">
        <div class="px-6 py-4 border-b border-gray-200">
          <h2 class="text-lg font-semibold text-gray-900">Commission Settings</h2>
          <p class="text-sm text-gray-500">Configure platform commission rates on payments</p>
        </div>
        <div class="p-6 space-y-4">
          <div class="flex items-center justify-between">
            <div>
              <label class="text-sm font-medium text-gray-700">Enable Commission</label>
              <p class="text-xs text-gray-500">Enable/disable commission collection</p>
            </div>
            <button
              @click="form.commission_enabled = !form.commission_enabled"
              :class="form.commission_enabled ? 'bg-blue-600' : 'bg-gray-200'"
              class="relative inline-flex h-6 w-11 flex-shrink-0 cursor-pointer rounded-full transition-colors duration-200"
            >
              <span :class="form.commission_enabled ? 'translate-x-5' : 'translate-x-0'" class="pointer-events-none inline-block h-5 w-5 transform rounded-full bg-white shadow ring-0 transition duration-200 mt-0.5 ml-0.5"></span>
            </button>
          </div>

          <div class="grid grid-cols-1 md:grid-cols-3 gap-4">
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-1">Products Rate (%)</label>
              <input v-model.number="form.commission_rate_products" type="number" step="0.5" min="0" max="100" class="w-full px-3 py-2 border border-gray-300 rounded-lg text-sm focus:ring-2 focus:ring-blue-500 focus:border-transparent" />
            </div>
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-1">Consultations Rate (%)</label>
              <input v-model.number="form.commission_rate_consultations" type="number" step="0.5" min="0" max="100" class="w-full px-3 py-2 border border-gray-300 rounded-lg text-sm focus:ring-2 focus:ring-blue-500 focus:border-transparent" />
            </div>
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-1">Services Rate (%)</label>
              <input v-model.number="form.commission_rate_services" type="number" step="0.5" min="0" max="100" class="w-full px-3 py-2 border border-gray-300 rounded-lg text-sm focus:ring-2 focus:ring-blue-500 focus:border-transparent" />
            </div>
          </div>
        </div>
      </div>

      <!-- Subscription Pricing -->
      <div class="bg-white border border-gray-200 rounded-xl shadow-sm">
        <div class="px-6 py-4 border-b border-gray-200">
          <h2 class="text-lg font-semibold text-gray-900">Subscription Pricing</h2>
          <p class="text-sm text-gray-500">Monthly subscription prices in PHP</p>
        </div>
        <div class="p-6">
          <div class="grid grid-cols-1 md:grid-cols-3 gap-4">
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-1">Basic Plan (PHP)</label>
              <input v-model.number="form.subscription_price_basic" type="number" step="1" min="0" class="w-full px-3 py-2 border border-gray-300 rounded-lg text-sm focus:ring-2 focus:ring-blue-500 focus:border-transparent" />
            </div>
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-1">Premium Plan (PHP)</label>
              <input v-model.number="form.subscription_price_premium" type="number" step="1" min="0" class="w-full px-3 py-2 border border-gray-300 rounded-lg text-sm focus:ring-2 focus:ring-blue-500 focus:border-transparent" />
            </div>
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-1">Enterprise Plan (PHP)</label>
              <input v-model.number="form.subscription_price_enterprise" type="number" step="1" min="0" class="w-full px-3 py-2 border border-gray-300 rounded-lg text-sm focus:ring-2 focus:ring-blue-500 focus:border-transparent" />
            </div>
          </div>
        </div>
      </div>

      <!-- Discovery Settings -->
      <div class="bg-white border border-gray-200 rounded-xl shadow-sm">
        <div class="px-6 py-4 border-b border-gray-200">
          <h2 class="text-lg font-semibold text-gray-900">Discovery Settings</h2>
          <p class="text-sm text-gray-500">Control how premium tenants appear in patient browse</p>
        </div>
        <div class="p-6 space-y-4">
          <div class="flex items-center justify-between">
            <div>
              <label class="text-sm font-medium text-gray-700">Premium Discovery Boost</label>
              <p class="text-xs text-gray-500">Show premium tenant products/services first in discovery</p>
            </div>
            <button
              @click="form.premium_discovery_boost = !form.premium_discovery_boost"
              :class="form.premium_discovery_boost ? 'bg-blue-600' : 'bg-gray-200'"
              class="relative inline-flex h-6 w-11 flex-shrink-0 cursor-pointer rounded-full transition-colors duration-200"
            >
              <span :class="form.premium_discovery_boost ? 'translate-x-5' : 'translate-x-0'" class="pointer-events-none inline-block h-5 w-5 transform rounded-full bg-white shadow ring-0 transition duration-200 mt-0.5 ml-0.5"></span>
            </button>
          </div>
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Max Featured Items (Premium)</label>
            <input v-model.number="form.premium_featured_limit" type="number" min="1" class="w-full max-w-xs px-3 py-2 border border-gray-300 rounded-lg text-sm focus:ring-2 focus:ring-blue-500 focus:border-transparent" />
          </div>
        </div>
      </div>
    </div>

  </div>
</template>

<script setup>
import { ref, reactive, computed, onMounted } from 'vue'
import { platformFinanceService } from '@/services/platformFinance'
import { useToast } from '@/composables/useToast'

const { success: showToastSuccess } = useToast()

const loading = ref(true)
const saving = ref(false)
const originalForm = ref({})

const form = reactive({
  commission_enabled: true,
  commission_rate_products: 5,
  commission_rate_consultations: 8,
  commission_rate_services: 5,
  subscription_price_basic: 0,
  subscription_price_premium: 2999,
  subscription_price_enterprise: 9999,
  premium_discovery_boost: true,
  premium_featured_limit: 10,
})

const hasChanges = computed(() => {
  return JSON.stringify(form) !== JSON.stringify(originalForm.value)
})

const fetchSettings = async () => {
  loading.value = true
  try {
    const response = await platformFinanceService.getSettings()
    if (response.success) {
      const data = response.data
      // Flatten grouped settings into form
      for (const [group, settings] of Object.entries(data)) {
        for (const [key, setting] of Object.entries(settings)) {
          if (key in form) {
            form[key] = setting.value
          }
        }
      }
      originalForm.value = { ...form }
    }
  } catch (error) {
    console.error('Failed to load settings:', error)
  } finally {
    loading.value = false
  }
}

const saveSettings = async () => {
  saving.value = true
  try {
    const settings = {}
    for (const [key, value] of Object.entries(form)) {
      settings[key] = String(value)
    }
    const response = await platformFinanceService.updateSettings(settings)
    if (response.success) {
      originalForm.value = { ...form }
      showToastSuccess('Settings saved successfully!')
    }
  } catch (error) {
    console.error('Failed to save settings:', error)
  } finally {
    saving.value = false
  }
}

onMounted(fetchSettings)
</script>
