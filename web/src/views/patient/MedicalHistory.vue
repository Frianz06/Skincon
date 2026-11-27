<template>
  <div class="pb-20 lg:pb-0">
    <!-- Header -->
    <div class="mb-6">
      <h1 class="text-2xl lg:text-3xl font-bold text-gray-900">Medical Records</h1>
      <p class="text-gray-500 mt-1">Your complete dermatology consultation history</p>
    </div>

    <!-- Loading -->
    <div v-if="loading" class="flex items-center justify-center py-16">
      <div class="animate-spin rounded-full h-10 w-10 border-b-2 border-blue-600"></div>
    </div>

    <!-- Error State -->
    <div v-else-if="error" class="bg-red-50 border border-red-200 rounded-xl p-6 text-center">
      <p class="text-red-600">{{ error }}</p>
      <button @click="loadHistory" class="mt-4 text-blue-600 hover:underline">Try again</button>
    </div>

    <!-- Empty State -->
    <div v-else-if="diagnoses.length === 0" class="bg-white border border-gray-200 rounded-xl p-12 text-center">
      <svg class="mx-auto h-16 w-16 text-gray-300 mb-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="1.5" d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z" />
      </svg>
      <h3 class="text-lg font-medium text-gray-900 mb-2">No medical records yet</h3>
      <p class="text-gray-500 mb-6">Your diagnosis and prescription records will appear here after consultations.</p>
      <router-link to="/discover/dermatologists" class="inline-flex items-center px-6 py-3 bg-blue-600 text-white font-semibold rounded-xl hover:bg-blue-700">
        Find a Dermatologist
      </router-link>
    </div>

    <!-- Records List -->
    <div v-else class="space-y-4">
      <div
        v-for="diagnosis in diagnoses"
        :key="diagnosis.id"
        class="bg-white border border-gray-200 rounded-xl overflow-hidden hover:shadow-md transition-shadow"
      >
        <div class="p-6">
          <!-- Header -->
          <div class="flex items-start justify-between mb-4">
            <div>
              <h3 class="text-lg font-semibold text-gray-900">{{ diagnosis.condition_name }}</h3>
              <p class="text-sm text-gray-500">
                {{ diagnosis.consultation?.consultation_number }} &middot;
                {{ formatDate(diagnosis.created_at) }}
              </p>
            </div>
            <span :class="severityClass(diagnosis.severity)" class="px-3 py-1 rounded-full text-xs font-semibold">
              {{ diagnosis.severity }}
            </span>
          </div>

          <!-- Description -->
          <p v-if="diagnosis.description" class="text-gray-600 text-sm mb-4">{{ diagnosis.description }}</p>

          <!-- Details Grid -->
          <div class="grid grid-cols-1 sm:grid-cols-3 gap-4 mb-4">
            <div>
              <p class="text-xs text-gray-500 mb-1">Dermatologist</p>
              <p class="text-sm font-medium text-gray-900">{{ diagnosis.dermatologist?.name || 'N/A' }}</p>
            </div>
            <div>
              <p class="text-xs text-gray-500 mb-1">Follow-up Date</p>
              <p class="text-sm font-medium text-gray-900">{{ diagnosis.follow_up_date ? formatDate(diagnosis.follow_up_date) : 'None' }}</p>
            </div>
            <div>
              <p class="text-xs text-gray-500 mb-1">Recommendations</p>
              <p class="text-sm font-medium text-gray-900">{{ diagnosis.recommendations || 'None' }}</p>
            </div>
          </div>

          <!-- Prescription -->
          <div v-if="diagnosis.prescription" class="bg-gray-50 rounded-lg p-4">
            <h4 class="text-sm font-semibold text-gray-700 mb-3 flex items-center gap-2">
              <svg class="h-4 w-4 text-green-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5H7a2 2 0 00-2 2v12a2 2 0 002 2h10a2 2 0 002-2V7a2 2 0 00-2-2h-2M9 5a2 2 0 002 2h2a2 2 0 002-2M9 5a2 2 0 012-2h2a2 2 0 012 2" />
              </svg>
              Prescription
              <span v-if="diagnosis.prescription.valid_until" class="text-xs text-gray-400 font-normal">
                (Valid until {{ formatDate(diagnosis.prescription.valid_until) }})
              </span>
            </h4>
            <div class="space-y-2">
              <div
                v-for="item in diagnosis.prescription.items"
                :key="item.id"
                class="flex items-start gap-3 text-sm"
              >
                <span :class="itemTypeClass(item.type)" class="px-2 py-0.5 rounded text-xs font-medium flex-shrink-0">
                  {{ item.type || 'Rx' }}
                </span>
                <div class="flex-1">
                  <p class="font-medium text-gray-900">{{ item.medication_name }}</p>
                  <p class="text-gray-500">{{ [item.dosage, item.frequency, item.duration].filter(Boolean).join(' &middot; ') }}</p>
                  <p v-if="item.instructions" class="text-gray-400 text-xs mt-0.5">{{ item.instructions }}</p>
                </div>
              </div>
            </div>
            <p v-if="diagnosis.prescription.notes" class="mt-3 text-xs text-gray-500 italic">{{ diagnosis.prescription.notes }}</p>
          </div>

          <!-- View Consultation Link -->
          <div class="mt-4 pt-4 border-t border-gray-100 flex justify-end">
            <router-link
              :to="`/my-consultations/${diagnosis.consultation?.id}/diagnosis`"
              class="text-sm text-blue-600 hover:text-blue-800 font-medium flex items-center gap-1"
            >
              View Full Consultation
              <svg class="h-4 w-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5l7 7-7 7" />
              </svg>
            </router-link>
          </div>
        </div>
      </div>

      <!-- Pagination -->
      <div v-if="totalPages > 1" class="flex justify-center gap-2 pt-4">
        <button
          v-for="p in totalPages"
          :key="p"
          @click="page = p; loadHistory()"
          :class="p === page ? 'bg-blue-600 text-white' : 'bg-white text-gray-700 border border-gray-300 hover:bg-gray-50'"
          class="px-3 py-1.5 rounded-lg text-sm font-medium"
        >
          {{ p }}
        </button>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import api from '@/services/api'

const diagnoses = ref([])
const loading = ref(true)
const error = ref(null)
const page = ref(1)
const totalPages = ref(1)

function formatDate(dateStr) {
  if (!dateStr) return ''
  return new Date(dateStr).toLocaleDateString('en-PH', { month: 'short', day: 'numeric', year: 'numeric' })
}

function severityClass(severity) {
  const classes = {
    mild: 'bg-green-100 text-green-800',
    moderate: 'bg-yellow-100 text-yellow-800',
    severe: 'bg-orange-100 text-orange-800',
    critical: 'bg-red-100 text-red-800'
  }
  return classes[severity] || 'bg-gray-100 text-gray-800'
}

function itemTypeClass(type) {
  const classes = {
    oral: 'bg-blue-100 text-blue-700',
    topical: 'bg-purple-100 text-purple-700',
    injectable: 'bg-red-100 text-red-700',
    supplement: 'bg-green-100 text-green-700'
  }
  return classes[type] || 'bg-gray-100 text-gray-700'
}

async function loadHistory() {
  try {
    loading.value = true
    error.value = null
    const response = await api.get('/patients/diagnoses', { params: { page: page.value, per_page: 10 } })
    if (response.data.success) {
      diagnoses.value = response.data.data.data || response.data.data
      totalPages.value = response.data.data.last_page || 1
    }
    window.scrollTo({ top: 0, behavior: 'smooth' })
  } catch (err) {
    error.value = err.response?.data?.message || 'Failed to load medical history'
  } finally {
    loading.value = false
  }
}

onMounted(() => {
  loadHistory()
})
</script>
