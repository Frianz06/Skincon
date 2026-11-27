<template>
  <div>
    <!-- Header -->
    <div class="mb-6">
      <h1 class="text-2xl font-bold text-gray-900">Subscription Plan</h1>
      <p class="mt-1 text-sm text-gray-500">Manage your subscription plan and unlock premium features</p>
    </div>

    <!-- Loading -->
    <div v-if="loading" class="flex items-center justify-center py-12">
      <div class="animate-spin h-8 w-8 border-4 border-blue-500 rounded-full border-t-transparent"></div>
    </div>

    <template v-else>
      <!-- Current Plan -->
      <div class="bg-white border border-gray-200 rounded-xl shadow-sm p-6 mb-6">
        <div class="flex items-center justify-between">
          <div>
            <h2 class="text-lg font-semibold text-gray-900">Current Plan</h2>
            <div class="flex items-center gap-2 mt-2">
              <span :class="currentPlanClass" class="px-3 py-1 text-sm font-bold rounded-full capitalize">{{ subscription.current_plan }}</span>
              <span v-if="subscription.is_premium" class="px-2 py-0.5 text-xs font-medium bg-purple-100 text-purple-800 rounded-full">Premium Benefits Active</span>
            </div>
          </div>
          <div v-if="subscription.subscription" class="text-right">
            <p class="text-sm text-gray-500">Expires {{ formatDate(subscription.subscription.ends_at) }}</p>
            <p class="text-xs text-gray-400">{{ subscription.subscription.days_remaining }} days remaining</p>
          </div>
        </div>
      </div>

      <!-- Plan Cards -->
      <div class="grid grid-cols-1 md:grid-cols-3 gap-6 mb-6">
        <!-- Basic -->
        <div :class="subscription.current_plan === 'basic' || subscription.current_plan === 'free' ? 'border-blue-500 ring-2 ring-blue-200' : 'border-gray-200'" class="bg-white border rounded-xl shadow-sm p-6">
          <h3 class="text-lg font-bold text-gray-900">Basic</h3>
          <p class="text-3xl font-bold text-gray-900 mt-2">{{ formatCurrency(plans.basic) }}<span class="text-sm font-normal text-gray-500">/mo</span></p>
          <ul class="mt-4 space-y-2 text-sm text-gray-600">
            <li class="flex items-center gap-2"><svg class="h-4 w-4 text-green-500" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7"/></svg>Standard listing</li>
            <li class="flex items-center gap-2"><svg class="h-4 w-4 text-green-500" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7"/></svg>Basic analytics</li>
            <li class="flex items-center gap-2"><svg class="h-4 w-4 text-gray-300" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12"/></svg>No discovery boost</li>
          </ul>
          <button
            v-if="subscription.current_plan !== 'basic' && subscription.current_plan !== 'free'"
            disabled
            class="mt-6 w-full py-2 text-sm font-medium text-gray-400 bg-gray-100 rounded-lg cursor-not-allowed"
          >
            Downgrade not available
          </button>
          <div v-else class="mt-6 w-full py-2 text-sm font-medium text-center text-blue-600 bg-blue-50 rounded-lg">Current Plan</div>
        </div>

        <!-- Premium -->
        <div :class="subscription.current_plan === 'premium' ? 'border-purple-500 ring-2 ring-purple-200' : 'border-gray-200'" class="bg-white border rounded-xl shadow-sm p-6 relative">
          <div class="absolute -top-3 left-1/2 -translate-x-1/2 px-3 py-0.5 bg-purple-600 text-white text-xs font-bold rounded-full">Popular</div>
          <h3 class="text-lg font-bold text-gray-900">Premium</h3>
          <p class="text-3xl font-bold text-gray-900 mt-2">{{ formatCurrency(plans.premium) }}<span class="text-sm font-normal text-gray-500">/mo</span></p>
          <ul class="mt-4 space-y-2 text-sm text-gray-600">
            <li class="flex items-center gap-2"><svg class="h-4 w-4 text-green-500" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7"/></svg>Priority in discovery</li>
            <li class="flex items-center gap-2"><svg class="h-4 w-4 text-green-500" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7"/></svg>Featured product slots</li>
            <li class="flex items-center gap-2"><svg class="h-4 w-4 text-green-500" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7"/></svg>Premium badge</li>
          </ul>
          <button
            v-if="subscription.current_plan !== 'premium'"
            @click="upgradePlan('premium')"
            :disabled="upgrading"
            class="mt-6 w-full py-2 text-sm font-medium text-white bg-purple-600 rounded-lg hover:bg-purple-700 disabled:opacity-50 transition-colors"
          >
            {{ upgrading ? 'Processing...' : 'Upgrade to Premium' }}
          </button>
          <div v-else class="mt-6 w-full py-2 text-sm font-medium text-center text-purple-600 bg-purple-50 rounded-lg">Current Plan</div>
        </div>

        <!-- Enterprise -->
        <div :class="subscription.current_plan === 'enterprise' ? 'border-indigo-500 ring-2 ring-indigo-200' : 'border-gray-200'" class="bg-white border rounded-xl shadow-sm p-6">
          <h3 class="text-lg font-bold text-gray-900">Enterprise</h3>
          <p class="text-3xl font-bold text-gray-900 mt-2">{{ formatCurrency(plans.enterprise) }}<span class="text-sm font-normal text-gray-500">/mo</span></p>
          <ul class="mt-4 space-y-2 text-sm text-gray-600">
            <li class="flex items-center gap-2"><svg class="h-4 w-4 text-green-500" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7"/></svg>All Premium features</li>
            <li class="flex items-center gap-2"><svg class="h-4 w-4 text-green-500" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7"/></svg>Unlimited featured items</li>
            <li class="flex items-center gap-2"><svg class="h-4 w-4 text-green-500" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7"/></svg>Priority support</li>
          </ul>
          <button
            v-if="subscription.current_plan !== 'enterprise'"
            @click="upgradePlan('enterprise')"
            :disabled="upgrading"
            class="mt-6 w-full py-2 text-sm font-medium text-white bg-indigo-600 rounded-lg hover:bg-indigo-700 disabled:opacity-50 transition-colors"
          >
            {{ upgrading ? 'Processing...' : 'Upgrade to Enterprise' }}
          </button>
          <div v-else class="mt-6 w-full py-2 text-sm font-medium text-center text-indigo-600 bg-indigo-50 rounded-lg">Current Plan</div>
        </div>
      </div>
    </template>

  </div>
</template>

<script setup>
import { ref, computed, onMounted } from 'vue'
import { tenantFinanceService } from '@/services/tenantFinance'
import { useToast } from '@/composables/useToast'

const { success: showToastSuccess } = useToast()

const loading = ref(true)
const upgrading = ref(false)
const subscription = ref({ current_plan: 'free', plans: {}, subscription: null, is_premium: false })
const plans = ref({ basic: 0, premium: 2999, enterprise: 9999 })

const currentPlanClass = computed(() => {
  const plan = subscription.value.current_plan
  return {
    'bg-gray-100 text-gray-800': plan === 'free' || plan === 'basic',
    'bg-purple-100 text-purple-800': plan === 'premium',
    'bg-indigo-100 text-indigo-800': plan === 'enterprise',
  }
})

const fetchSubscription = async () => {
  loading.value = true
  try {
    const res = await tenantFinanceService.getSubscription()
    if (res.success) {
      subscription.value = res.data
      plans.value = res.data.plans || plans.value
    }
  } catch (e) {
    console.error(e)
  } finally {
    loading.value = false
  }
}

const upgradePlan = async (plan) => {
  upgrading.value = true
  try {
    const res = await tenantFinanceService.upgradeSubscription(plan)
    if (res.success) {
      showToastSuccess(`Upgraded to ${plan} successfully!`)
      await fetchSubscription()
    }
  } catch (e) {
    console.error(e)
  } finally {
    upgrading.value = false
  }
}

const formatCurrency = (val) => new Intl.NumberFormat('en-PH', { style: 'currency', currency: 'PHP' }).format(parseFloat(val) || 0)
const formatDate = (d) => d ? new Date(d).toLocaleDateString('en-PH', { month: 'short', day: 'numeric', year: 'numeric' }) : ''

onMounted(fetchSubscription)
</script>
