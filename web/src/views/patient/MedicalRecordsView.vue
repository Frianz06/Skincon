<template>
  <div class="pb-20 lg:pb-0 max-w-4xl mx-auto">
    <!-- Page Header -->
    <div class="mb-6">
      <button @click="$router.back()" class="flex items-center text-gray-600 hover:text-gray-900 mb-2">
        <svg class="h-5 w-5 mr-1" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 19l-7-7 7-7" />
        </svg>
        Back
      </button>
      <h1 class="text-2xl font-bold text-gray-900">Medical Records</h1>
      <p class="text-gray-500">View your consultation diagnoses and prescriptions</p>
    </div>

    <!-- Loading State -->
    <div v-if="loading" class="flex items-center justify-center py-16">
      <div class="animate-spin rounded-full h-10 w-10 border-b-2 border-purple-600"></div>
    </div>

    <!-- Error State -->
    <div v-else-if="error" class="bg-red-50 border border-red-200 rounded-xl p-6 text-center">
      <p class="text-red-600">{{ error }}</p>
      <button @click="loadRecords()" class="mt-4 text-blue-600 hover:underline">Try again</button>
    </div>

    <!-- Empty State -->
    <div v-else-if="records.length === 0" class="bg-white border border-gray-200 rounded-xl p-12 text-center">
      <div class="h-16 w-16 rounded-full bg-purple-100 flex items-center justify-center mx-auto mb-4">
        <svg class="h-8 w-8 text-purple-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z" />
        </svg>
      </div>
      <h3 class="text-lg font-semibold text-gray-900 mb-2">No medical records yet</h3>
      <p class="text-gray-500 mb-6">Your consultation diagnoses will appear here</p>
      <router-link
        to="/discover/dermatologists"
        class="inline-block px-6 py-2.5 bg-purple-600 text-white font-medium rounded-xl hover:bg-purple-700"
      >
        Find a Dermatologist
      </router-link>
    </div>

    <!-- Records List -->
    <div v-else class="space-y-4">
      <div
        v-for="record in records"
        :key="record.id"
        class="bg-white border border-gray-200 rounded-xl overflow-hidden"
      >
        <!-- Record Header -->
        <div class="p-6 border-b border-gray-100">
          <div class="flex flex-col sm:flex-row sm:items-center justify-between gap-3">
            <div>
              <h3 class="font-semibold text-gray-900">{{ record.condition_name }}</h3>
              <p class="text-sm text-gray-500">{{ formatDate(record.created_at) }}</p>
            </div>
            <div class="flex items-center gap-2 self-start">
              <span
                v-if="record.severity"
                :class="[
                  'px-3 py-1 text-sm font-medium rounded-full capitalize',
                  getSeverityStyles(record.severity)
                ]"
              >
                {{ record.severity }}
              </span>
              <span
                v-if="getMedicationCount(record)"
                class="px-2.5 py-1 text-xs font-medium rounded-full bg-purple-100 text-purple-700"
              >
                {{ getMedicationCount(record) }} med{{ getMedicationCount(record) > 1 ? 's' : '' }}
              </span>
            </div>
          </div>

          <!-- Dermatologist Info -->
          <div v-if="record.dermatologist" class="flex items-center gap-3 mt-4 pt-4 border-t border-gray-100">
            <div class="h-10 w-10 rounded-full bg-purple-100 flex items-center justify-center text-purple-600 font-semibold">
              {{ getInitials(record.dermatologist.name) }}
            </div>
            <div>
              <p class="font-medium text-gray-900">{{ record.dermatologist.name.startsWith('Dr.') ? record.dermatologist.name : 'Dr. ' + record.dermatologist.name }}</p>
              <p v-if="record.consultation?.consultation_number" class="text-sm text-gray-500">
                Consultation #{{ record.consultation.consultation_number }}
              </p>
            </div>
          </div>
        </div>

        <!-- Record Body - Collapsible -->
        <div v-if="expandedRecord === record.id" class="p-6 bg-gray-50">
          <!-- Diagnosis Details -->
          <div v-if="record.description" class="mb-6">
            <h4 class="text-sm font-semibold text-gray-700 uppercase tracking-wider mb-2">Diagnosis Details</h4>
            <p class="text-gray-600 whitespace-pre-line">{{ record.description }}</p>
          </div>

          <!-- Recommendations -->
          <div v-if="record.recommendations" class="mb-6">
            <h4 class="text-sm font-semibold text-gray-700 uppercase tracking-wider mb-2">Recommendations</h4>
            <p class="text-gray-600 whitespace-pre-line">{{ record.recommendations }}</p>
          </div>

          <!-- Prescriptions -->
          <div v-if="record.prescription?.items?.length" class="mb-6">
            <h4 class="text-sm font-semibold text-gray-700 uppercase tracking-wider mb-3">Prescription</h4>
            <div class="space-y-3">
              <div
                v-for="item in record.prescription.items"
                :key="item.id"
                class="bg-white rounded-lg p-4 border border-gray-200"
              >
                <div class="flex items-start justify-between">
                  <div>
                    <p class="font-medium text-gray-900">{{ item.medication_name }}</p>
                    <p v-if="item.dosage || item.frequency" class="text-sm text-gray-500">
                      {{ item.dosage }}{{ item.dosage && item.frequency ? ' · ' : '' }}{{ item.frequency }}
                    </p>
                    <p v-if="item.instructions" class="text-sm text-gray-600 mt-1">{{ item.instructions }}</p>
                  </div>
                  <div class="flex items-center gap-2 flex-shrink-0">
                    <span :class="getTypeClass(item.type)" class="text-xs font-medium px-2 py-0.5 rounded capitalize">
                      {{ item.type }}
                    </span>
                    <span v-if="item.duration" class="text-sm text-gray-500">{{ item.duration }}</span>
                  </div>
                </div>
              </div>
            </div>
            <p v-if="record.prescription.notes" class="text-sm text-gray-500 mt-3">
              <span class="font-medium">Notes:</span> {{ record.prescription.notes }}
            </p>
          </div>

          <!-- ICD Codes -->
          <div v-if="record.icd_codes?.length" class="mb-6">
            <h4 class="text-sm font-semibold text-gray-700 uppercase tracking-wider mb-2">ICD Codes</h4>
            <div class="flex flex-wrap gap-2">
              <span
                v-for="code in record.icd_codes"
                :key="code"
                class="px-2 py-1 bg-gray-200 text-gray-700 text-xs font-mono rounded"
              >
                {{ code }}
              </span>
            </div>
          </div>

          <!-- Follow-up -->
          <div v-if="record.follow_up_date" class="mb-6">
            <h4 class="text-sm font-semibold text-gray-700 uppercase tracking-wider mb-2">Follow-up Date</h4>
            <div class="flex items-center gap-2 text-gray-600">
              <svg class="h-4 w-4 text-blue-500" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M8 7V3m8 4V3m-9 8h10M5 21h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v12a2 2 0 002 2z" />
              </svg>
              <span>{{ formatDate(record.follow_up_date) }}</span>
            </div>
          </div>

          <!-- Actions -->
          <div class="flex items-center gap-3 pt-4 border-t border-gray-200">
            <router-link
              v-if="record.consultation?.id"
              :to="`/my-consultations/${record.consultation.id}/diagnosis`"
              class="px-4 py-2 bg-purple-600 text-white font-medium rounded-lg hover:bg-purple-700 text-sm"
            >
              View Full Details
            </router-link>
          </div>
        </div>

        <!-- Expand/Collapse Button -->
        <button
          @click="toggleExpand(record.id)"
          class="w-full p-4 text-center text-purple-600 hover:bg-gray-50 font-medium text-sm flex items-center justify-center gap-2"
        >
          <span>{{ expandedRecord === record.id ? 'Show Less' : 'View Details' }}</span>
          <svg
            :class="['h-4 w-4 transition-transform', expandedRecord === record.id ? 'rotate-180' : '']"
            fill="none"
            stroke="currentColor"
            viewBox="0 0 24 24"
          >
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 9l-7 7-7-7" />
          </svg>
        </button>
      </div>

      <!-- Load More -->
      <div v-if="hasMore" class="text-center pt-4">
        <button
          @click="loadMore"
          :disabled="loadingMore"
          class="px-6 py-2.5 border border-gray-300 text-gray-700 font-medium rounded-xl hover:bg-gray-50"
        >
          {{ loadingMore ? 'Loading...' : 'Load More' }}
        </button>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import api from '@/services/api'

const records = ref([])
const loading = ref(true)
const loadingMore = ref(false)
const hasMore = ref(false)
const page = ref(1)
const expandedRecord = ref(null)
const error = ref(null)

function getInitials(name) {
  if (!name) return '?'
  return name.split(' ').map(n => n[0]).join('').toUpperCase().substring(0, 2)
}

function formatDate(dateStr) {
  if (!dateStr) return ''
  return new Date(dateStr).toLocaleDateString('en-PH', {
    month: 'long',
    day: 'numeric',
    year: 'numeric'
  })
}

function getSeverityStyles(severity) {
  const styles = {
    mild: 'bg-green-100 text-green-700',
    moderate: 'bg-yellow-100 text-yellow-700',
    severe: 'bg-orange-100 text-orange-700',
    critical: 'bg-red-100 text-red-700'
  }
  return styles[severity?.toLowerCase()] || 'bg-gray-100 text-gray-700'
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

function getMedicationCount(record) {
  return record.prescription?.items?.length || 0
}

function toggleExpand(id) {
  expandedRecord.value = expandedRecord.value === id ? null : id
}

async function loadRecords(append = false) {
  try {
    if (append) {
      loadingMore.value = true
    } else {
      loading.value = true
      error.value = null
    }

    const response = await api.get('/patient/medical-records', {
      params: { page: page.value }
    })

    if (response.data.success) {
      const data = response.data.data
      const items = data.data || data
      if (append) {
        records.value.push(...items)
      } else {
        records.value = items
      }
      hasMore.value = data.current_page < data.last_page
    }
  } catch (err) {
    if (!append) {
      error.value = err.response?.data?.message || 'Failed to load medical records'
    }
    console.error('Failed to load medical records:', err)
  } finally {
    loading.value = false
    loadingMore.value = false
  }
}

function loadMore() {
  page.value++
  loadRecords(true)
}

onMounted(() => {
  loadRecords()
})
</script>
