<template>
  <div class="pb-20 lg:pb-0">
    <!-- Loading State -->
    <div v-if="loading" class="flex items-center justify-center py-16">
      <div class="animate-spin rounded-full h-10 w-10 border-b-2 border-purple-600"></div>
    </div>

    <!-- Error State -->
    <div v-else-if="error" class="bg-red-50 border border-red-200 rounded-xl p-6 text-center">
      <p class="text-red-600">{{ error }}</p>
      <button @click="loadDiagnosis" class="mt-4 text-blue-600 hover:underline">Try again</button>
    </div>

    <!-- No Diagnosis Yet -->
    <div v-else-if="!diagnosis" class="max-w-3xl mx-auto">
      <button @click="$router.back()" class="flex items-center text-gray-600 hover:text-gray-900 mb-6">
        <svg class="h-5 w-5 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 19l-7-7 7-7" />
        </svg>
        Back to Consultation
      </button>
      <div class="bg-white border border-gray-200 rounded-xl p-12 text-center">
        <div class="h-16 w-16 rounded-full bg-purple-100 flex items-center justify-center mx-auto mb-4">
          <svg class="h-8 w-8 text-purple-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z" />
          </svg>
        </div>
        <h3 class="text-lg font-semibold text-gray-900 mb-2">No Diagnosis Yet</h3>
        <p class="text-gray-500">Your dermatologist hasn't provided a diagnosis for this consultation yet.</p>
      </div>
    </div>

    <!-- Content -->
    <div v-else class="max-w-3xl mx-auto">
      <!-- Back Button -->
      <button @click="$router.back()" class="flex items-center text-gray-600 hover:text-gray-900 mb-6">
        <svg class="h-5 w-5 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 19l-7-7 7-7" />
        </svg>
        Back to Consultation
      </button>

      <!-- Header -->
      <div class="bg-gradient-to-r from-purple-600 to-indigo-600 rounded-xl p-6 text-white mb-6">
        <div class="flex items-center gap-3 mb-4">
          <svg class="h-8 w-8" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z" />
          </svg>
          <h1 class="text-2xl font-bold">Your Diagnosis</h1>
        </div>
        <p class="opacity-90">Provided by {{ (diagnosis.dermatologist?.name || '').startsWith('Dr.') ? diagnosis.dermatologist.name : 'Dr. ' + (diagnosis.dermatologist?.name || 'Dermatologist') }}</p>
        <p class="text-sm opacity-75 mt-1">{{ formatDate(diagnosis.created_at) }}</p>
      </div>

      <!-- Card 1: Diagnosis Info -->
      <div class="bg-white border border-gray-200 rounded-xl p-6 mb-6">
        <h2 class="text-lg font-semibold text-gray-900 mb-3">Diagnosis</h2>
        <div class="flex items-center gap-3 mb-3">
          <p class="text-xl text-gray-900 font-medium">{{ diagnosis.condition_name }}</p>
          <span
            v-if="diagnosis.severity"
            :class="[
              'px-3 py-1 rounded-full text-sm font-semibold capitalize',
              getSeverityStyles(diagnosis.severity)
            ]"
          >
            {{ diagnosis.severity }}
          </span>
        </div>
        <p v-if="diagnosis.description" class="text-gray-600 whitespace-pre-line">{{ diagnosis.description }}</p>

        <!-- ICD Codes -->
        <div v-if="diagnosis.icd_codes?.length" class="mt-4 pt-4 border-t border-gray-100">
          <p class="text-xs font-medium text-gray-500 uppercase tracking-wider mb-2">ICD Codes</p>
          <div class="flex flex-wrap gap-2">
            <span
              v-for="code in diagnosis.icd_codes"
              :key="code"
              class="px-2 py-1 bg-gray-100 text-gray-700 text-xs font-mono rounded"
            >
              {{ code }}
            </span>
          </div>
        </div>

        <!-- Severity Description -->
        <div v-if="diagnosis.severity" class="mt-4 pt-4 border-t border-gray-100">
          <p class="text-sm text-gray-500">{{ getSeverityDescription(diagnosis.severity) }}</p>
        </div>
      </div>

      <!-- Card 2: Recommendations -->
      <div v-if="diagnosis.recommendations" class="bg-white border border-gray-200 rounded-xl p-6 mb-6">
        <h2 class="text-lg font-semibold text-gray-900 mb-4">Recommendations</h2>
        <p class="text-gray-600 whitespace-pre-line">{{ diagnosis.recommendations }}</p>
      </div>

      <!-- Card 3: Prescription -->
      <div v-if="prescriptionItems.length" class="bg-white border border-gray-200 rounded-xl p-6 mb-6">
        <div class="flex items-center justify-between mb-4">
          <h2 class="text-lg font-semibold text-gray-900">Prescription</h2>
          <div class="flex items-center gap-3">
            <span class="text-sm text-gray-500">{{ prescriptionItems.length }} medication{{ prescriptionItems.length > 1 ? 's' : '' }}</span>
            <router-link
              :to="`/my-consultations/${$route.params.id}/prescription/print`"
              class="inline-flex items-center gap-1.5 px-3 py-1.5 text-sm font-medium text-blue-600 border border-blue-300 rounded-lg hover:bg-blue-50"
            >
              <svg class="h-4 w-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17 17h2a2 2 0 002-2v-4a2 2 0 00-2-2H5a2 2 0 00-2 2v4a2 2 0 002 2h2m2 4h6a2 2 0 002-2v-4H7v4a2 2 0 002 2zm8-12V5a2 2 0 00-2-2H9a2 2 0 00-2 2v4h10z" />
              </svg>
              Print
            </router-link>
          </div>
        </div>

        <div class="space-y-4">
          <div
            v-for="item in prescriptionItems"
            :key="item.id"
            class="border border-gray-100 rounded-xl p-4 bg-gray-50"
          >
            <div class="flex items-start justify-between mb-2">
              <h3 class="font-semibold text-gray-900">{{ item.medication_name }}</h3>
              <span :class="getTypeClass(item.type)" class="text-xs font-medium px-2 py-0.5 rounded capitalize">
                {{ item.type }}
              </span>
            </div>

            <div class="grid grid-cols-2 gap-4 text-sm">
              <div v-if="item.dosage">
                <p class="text-gray-500">Dosage</p>
                <p class="text-gray-900 font-medium">{{ item.dosage }}</p>
              </div>
              <div v-if="item.frequency">
                <p class="text-gray-500">Frequency</p>
                <p class="text-gray-900 font-medium">{{ item.frequency }}</p>
              </div>
              <div v-if="item.duration">
                <p class="text-gray-500">Duration</p>
                <p class="text-gray-900 font-medium">{{ item.duration }}</p>
              </div>
              <div v-if="item.quantity">
                <p class="text-gray-500">Quantity</p>
                <p class="text-gray-900 font-medium">{{ item.quantity }}</p>
              </div>
            </div>

            <p v-if="item.instructions" class="text-sm text-gray-600 mt-3 pt-3 border-t border-gray-200">
              <span class="font-medium">Instructions:</span> {{ item.instructions }}
            </p>

            <!-- Linked Product -->
            <router-link
              v-if="item.product"
              :to="`/discover/products/${item.product.id}`"
              class="flex items-center gap-3 mt-3 pt-3 border-t border-gray-200 hover:bg-gray-100 -mx-1 px-1 rounded-lg transition-colors"
            >
              <div class="h-10 w-10 rounded-lg bg-gray-200 overflow-hidden flex-shrink-0">
                <img v-if="item.product.image" :src="getProductImage(item.product.image)" :alt="item.product.name" class="w-full h-full object-cover" />
              </div>
              <div class="flex-1 min-w-0">
                <p class="text-sm font-medium text-gray-900 truncate">{{ item.product.name }}</p>
                <p class="text-xs text-blue-600 font-semibold">₱{{ formatPrice(item.product.price) }}</p>
              </div>
              <svg class="h-4 w-4 text-gray-400 flex-shrink-0" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5l7 7-7 7" />
              </svg>
            </router-link>
          </div>
        </div>

        <!-- Prescription Notes -->
        <p v-if="diagnosis.prescription?.notes" class="text-sm text-gray-500 mt-4 pt-4 border-t border-gray-200">
          <span class="font-medium">Notes:</span> {{ diagnosis.prescription.notes }}
        </p>

        <!-- Valid Until -->
        <p v-if="diagnosis.prescription?.valid_until" class="text-xs text-gray-400 mt-2">
          Valid until: {{ formatDate(diagnosis.prescription.valid_until) }}
        </p>
      </div>

      <!-- Card 4: Follow-up -->
      <div v-if="diagnosis.follow_up_date" class="bg-blue-50 border border-blue-200 rounded-xl p-6 mb-6">
        <h2 class="text-lg font-semibold text-blue-900 mb-3">Follow-up</h2>
        <div class="flex items-center gap-3">
          <svg class="h-5 w-5 text-blue-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M8 7V3m8 4V3m-9 8h10M5 21h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v12a2 2 0 002 2z" />
          </svg>
          <span class="text-blue-800 font-medium">{{ formatDate(diagnosis.follow_up_date) }}</span>
        </div>
        <p v-if="isFollowUpSoon" class="text-sm text-blue-600 mt-2">Follow-up is coming up soon!</p>
      </div>

      <!-- Action Buttons -->
      <div class="flex flex-col sm:flex-row gap-3">
        <router-link
          :to="`/my-consultations/${route.params.id}/chat`"
          class="flex-1 flex items-center justify-center px-6 py-3 bg-purple-600 text-white font-semibold rounded-xl hover:bg-purple-700"
        >
          <svg class="h-5 w-5 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M8 12h.01M12 12h.01M16 12h.01M21 12c0 4.418-4.03 8-9 8a9.863 9.863 0 01-4.255-.949L3 20l1.395-3.72C3.512 15.042 3 13.574 3 12c0-4.418 4.03-8 9-8s9 3.582 9 8z" />
          </svg>
          Back to Chat
        </router-link>
        <router-link
          v-if="recommendedProducts.length"
          to="/discover/products"
          class="flex-1 flex items-center justify-center px-6 py-3 border-2 border-purple-600 text-purple-600 font-semibold rounded-xl hover:bg-purple-50"
        >
          Shop Recommended Products
        </router-link>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, computed, onMounted } from 'vue'
import { useRoute } from 'vue-router'
import api from '@/services/api'

const route = useRoute()

const diagnosis = ref(null)
const loading = ref(true)
const error = ref(null)

const prescriptionItems = computed(() => {
  return diagnosis.value?.prescription?.items || []
})

const recommendedProducts = computed(() => {
  return prescriptionItems.value
    .filter(item => item.product)
    .map(item => item.product)
})

const isFollowUpSoon = computed(() => {
  if (!diagnosis.value?.follow_up_date) return false
  const followUp = new Date(diagnosis.value.follow_up_date)
  const now = new Date()
  const diffDays = (followUp - now) / (1000 * 60 * 60 * 24)
  return diffDays > 0 && diffDays <= 7
})

function formatPrice(price) {
  return Number(price || 0).toLocaleString('en-PH', { minimumFractionDigits: 2 })
}

function formatDate(dateStr) {
  if (!dateStr) return ''
  return new Date(dateStr).toLocaleDateString('en-PH', {
    year: 'numeric',
    month: 'long',
    day: 'numeric'
  })
}

function getSeverityStyles(severity) {
  const styles = {
    mild: 'bg-green-100 text-green-800',
    moderate: 'bg-yellow-100 text-yellow-800',
    severe: 'bg-orange-100 text-orange-800',
    critical: 'bg-red-100 text-red-800'
  }
  return styles[severity?.toLowerCase()] || 'bg-gray-100 text-gray-800'
}

function getSeverityDescription(severity) {
  const descriptions = {
    mild: 'Can usually be managed with over-the-counter treatments',
    moderate: 'May require prescription medication',
    severe: 'Requires medical treatment and close monitoring',
    critical: 'Requires immediate medical attention'
  }
  return descriptions[severity?.toLowerCase()] || ''
}

function getTypeClass(type) {
  const classes = {
    oral: 'bg-blue-100 text-blue-800',
    topical: 'bg-purple-100 text-purple-800',
    injectable: 'bg-red-100 text-red-800',
    other: 'bg-gray-100 text-gray-800'
  }
  return classes[type] || 'bg-gray-100 text-gray-800'
}

function getProductImage(image) {
  if (!image) return ''
  if (image.startsWith('http')) return image
  const baseUrl = (import.meta.env.VITE_API_BASE_URL || 'http://127.0.0.1:8000/api').replace(/\/api$/, '')
  return `${baseUrl}/storage/${image}`
}

async function loadDiagnosis() {
  try {
    loading.value = true
    error.value = null
    const response = await api.get(`/patient/consultations/${route.params.id}/diagnosis`)
    if (response.data.success) {
      diagnosis.value = response.data.data
    } else {
      error.value = response.data.message || 'No diagnosis available yet'
    }
  } catch (err) {
    if (err.response?.status === 404) {
      // No diagnosis yet - not an error
      diagnosis.value = null
    } else {
      error.value = err.response?.data?.message || err.message || 'Failed to load diagnosis'
    }
  } finally {
    loading.value = false
  }
}

onMounted(() => {
  loadDiagnosis()
})
</script>
