<template>
  <div>
    <div class="mb-8 flex items-center justify-between">
      <div>
        <h1 class="text-3xl font-bold text-gray-900">Consultations</h1>
        <p class="mt-2 text-sm text-gray-600">Manage and track consultation requests</p>
      </div>
      <div class="flex items-center gap-3">
        <router-link v-if="canCreateConsultation" to="/consultations/create" class="inline-flex items-center px-4 py-2 bg-blue-600 hover:bg-blue-700 text-white font-medium rounded-lg transition-colors">
          <svg class="w-5 h-5 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 4v16m8-8H4" />
          </svg>
          New Consultation
        </router-link>
      </div>
    </div>

    <!-- Tabs -->
    <div class="mb-6 border-b border-gray-200">
      <nav class="-mb-px flex gap-6">
        <button
          @click="activeTab = 'consultations'"
          :class="[
            'pb-3 px-1 text-sm font-medium border-b-2 transition-colors',
            activeTab === 'consultations'
              ? 'border-blue-600 text-blue-600'
              : 'border-transparent text-gray-500 hover:text-gray-700 hover:border-gray-300'
          ]"
        >
          <svg class="w-4 h-4 inline-block mr-1.5 -mt-0.5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M8 10h.01M12 10h.01M16 10h.01M9 16H5a2 2 0 01-2-2V6a2 2 0 012-2h14a2 2 0 012 2v8a2 2 0 01-2 2h-5l-5 5v-5z" />
          </svg>
          Consultations
        </button>
        <button
          @click="activeTab = 'findings'; loadFindings()"
          :class="[
            'pb-3 px-1 text-sm font-medium border-b-2 transition-colors',
            activeTab === 'findings'
              ? 'border-blue-600 text-blue-600'
              : 'border-transparent text-gray-500 hover:text-gray-700 hover:border-gray-300'
          ]"
        >
          <svg class="w-4 h-4 inline-block mr-1.5 -mt-0.5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z" />
          </svg>
          Findings
        </button>
      </nav>
    </div>

    <!-- ==================== CONSULTATIONS TAB ==================== -->
    <div v-if="activeTab === 'consultations'">
      <!-- Filters -->
      <div class="bg-white border border-gray-200 rounded-xl shadow-sm p-6 mb-6">
        <div class="flex flex-col sm:flex-row gap-4">
          <div class="flex-1">
            <label for="search" class="sr-only">Search</label>
            <div class="relative">
              <div class="absolute inset-y-0 left-0 pl-3 flex items-center pointer-events-none">
                <svg class="h-5 w-5 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M21 21l-6-6m2-5a7 7 0 11-14 0 7 7 0 0114 0z" />
                </svg>
              </div>
              <input v-model="searchQuery" type="text" id="search" class="block w-full pl-10 pr-3 py-2.5 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent transition" placeholder="Search consultations..." />
            </div>
          </div>
          <div class="sm:w-44">
            <label class="sr-only">Date From</label>
            <input v-model="filterDateFrom" type="date" class="block w-full px-3 py-2.5 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent transition bg-white text-sm" title="From date" />
          </div>
          <div class="sm:w-44">
            <label class="sr-only">Date To</label>
            <input v-model="filterDateTo" type="date" class="block w-full px-3 py-2.5 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent transition bg-white text-sm" title="To date" />
          </div>
          <div class="sm:w-48">
            <label for="status" class="sr-only">Status</label>
            <select v-model="filterStatus" id="status" class="block w-full px-3 py-2.5 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent transition bg-white">
              <option value="">All Status</option>
              <option value="pending">Pending</option>
              <option value="assigned">Assigned</option>
              <option value="in_progress">In Progress</option>
              <option value="completed">Completed</option>
              <option value="cancelled">Cancelled</option>
            </select>
          </div>
        </div>
      </div>

      <!-- Consultations Table -->
      <div class="bg-white border border-gray-200 rounded-xl shadow-sm overflow-hidden">
        <div v-if="loading" class="p-12 text-center">
          <svg class="animate-spin h-8 w-8 text-blue-600 mx-auto" fill="none" viewBox="0 0 24 24">
            <circle class="opacity-25" cx="12" cy="12" r="10" stroke="currentColor" stroke-width="4"></circle>
            <path class="opacity-75" fill="currentColor" d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4zm2 5.291A7.962 7.962 0 014 12H0c0 3.042 1.135 5.824 3 7.938l3-2.647z"></path>
          </svg>
          <p class="mt-2 text-sm text-gray-600">Loading consultations...</p>
        </div>

        <div v-else-if="filteredConsultations.length > 0" class="overflow-x-auto">
          <table class="min-w-full divide-y divide-gray-200">
            <thead class="bg-gray-50">
              <tr>
                <th class="px-6 py-3 text-left text-xs font-medium text-gray-700 uppercase tracking-wider">Consultation #</th>
                <th class="px-6 py-3 text-left text-xs font-medium text-gray-700 uppercase tracking-wider">Patient</th>
                <th class="px-6 py-3 text-left text-xs font-medium text-gray-700 uppercase tracking-wider">Dermatologist</th>
                <th class="px-6 py-3 text-left text-xs font-medium text-gray-700 uppercase tracking-wider">Chief Complaint</th>
                <th class="px-6 py-3 text-left text-xs font-medium text-gray-700 uppercase tracking-wider">Type</th>
                <th class="px-6 py-3 text-left text-xs font-medium text-gray-700 uppercase tracking-wider">Status</th>
                <th class="px-6 py-3 text-left text-xs font-medium text-gray-700 uppercase tracking-wider">Requested</th>
                <th class="px-6 py-3 text-right text-xs font-medium text-gray-700 uppercase tracking-wider">Actions</th>
              </tr>
            </thead>
            <tbody class="bg-white divide-y divide-gray-200">
              <tr v-for="consultation in filteredConsultations" :key="consultation.id" class="hover:bg-gray-50 transition-colors">
                <td class="px-6 py-4 whitespace-nowrap">
                  <div class="text-sm font-medium text-gray-900">{{ consultation.consultation_number }}</div>
                </td>
                <td class="px-6 py-4 whitespace-nowrap">
                  <div class="text-sm font-medium text-gray-900">{{ consultation.patient?.name }}</div>
                  <div class="text-sm text-gray-600">{{ consultation.patient?.email }}</div>
                </td>
                <td class="px-6 py-4 whitespace-nowrap">
                  <div v-if="consultation.dermatologist" class="text-sm text-gray-900">{{ consultation.dermatologist.name }}</div>
                  <div v-else class="text-sm text-gray-500 italic">Unassigned</div>
                </td>
                <td class="px-6 py-4">
                  <div class="text-sm text-gray-900 max-w-xs truncate">{{ consultation.chief_complaint }}</div>
                </td>
                <td class="px-6 py-4 whitespace-nowrap">
                  <span v-if="consultation.type" :class="getTypeClass(consultation.type)" class="px-2 py-0.5 text-xs font-medium rounded-full">
                    {{ formatConsultationType(consultation.type) }}
                  </span>
                  <span v-else class="text-xs text-gray-400">—</span>
                </td>
                <td class="px-6 py-4 whitespace-nowrap">
                  <span :class="getStatusClass(consultation.status)" class="inline-flex items-center px-3 py-1 rounded-full text-xs font-semibold">
                    <span :class="getStatusDotClass(consultation.status)" class="w-2 h-2 rounded-full mr-2"></span>
                    {{ formatStatus(consultation.status) }}
                  </span>
                </td>
                <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-600">
                  {{ formatDate(consultation.requested_at) }}
                </td>
                <td class="px-6 py-4 whitespace-nowrap text-right text-sm font-medium">
                  <router-link :to="`/consultations/${consultation.id}`" class="text-blue-600 hover:text-blue-700 font-medium transition-colors">
                    View Details →
                  </router-link>
                </td>
              </tr>
            </tbody>
          </table>
        </div>

        <div v-else class="p-12 text-center">
          <svg class="mx-auto h-12 w-12 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z" />
          </svg>
          <h3 class="mt-2 text-sm font-medium text-gray-900">No consultations found</h3>
          <p class="mt-1 text-sm text-gray-600">Get started by creating a new consultation.</p>
        </div>

        <!-- Pagination -->
        <div v-if="pagination.total > pagination.per_page" class="bg-gray-50 px-6 py-4 border-t border-gray-200 flex items-center justify-between">
          <div class="text-sm text-gray-700">
            Showing {{ ((pagination.current_page - 1) * pagination.per_page) + 1 }} to {{ Math.min(pagination.current_page * pagination.per_page, pagination.total) }} of {{ pagination.total }} results
          </div>
          <div class="flex gap-2">
            <button @click="goToPage(pagination.current_page - 1)" :disabled="pagination.current_page === 1" class="px-3 py-1 border border-gray-300 rounded-md text-sm font-medium text-gray-700 bg-white hover:bg-gray-50 disabled:opacity-50 disabled:cursor-not-allowed transition">
              Previous
            </button>
            <button @click="goToPage(pagination.current_page + 1)" :disabled="pagination.current_page === pagination.last_page" class="px-3 py-1 border border-gray-300 rounded-md text-sm font-medium text-gray-700 bg-white hover:bg-gray-50 disabled:opacity-50 disabled:cursor-not-allowed transition">
              Next
            </button>
          </div>
        </div>
      </div>
    </div>

    <!-- ==================== FINDINGS TAB ==================== -->
    <div v-if="activeTab === 'findings'">
      <!-- Findings Search -->
      <div class="bg-white border border-gray-200 rounded-xl shadow-sm p-6 mb-6">
        <div class="flex flex-col sm:flex-row gap-4">
          <div class="flex-1">
            <div class="relative">
              <div class="absolute inset-y-0 left-0 pl-3 flex items-center pointer-events-none">
                <svg class="h-5 w-5 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M21 21l-6-6m2-5a7 7 0 11-14 0 7 7 0 0114 0z" />
                </svg>
              </div>
              <input v-model="findingsSearch" type="text" class="block w-full pl-10 pr-3 py-2.5 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent transition" placeholder="Search findings by patient, condition, or consultation #..." />
            </div>
          </div>
          <div class="sm:w-48">
            <select v-model="findingsSeverityFilter" class="block w-full px-3 py-2.5 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent transition bg-white">
              <option value="">All Severity</option>
              <option value="mild">Mild</option>
              <option value="moderate">Moderate</option>
              <option value="severe">Severe</option>
              <option value="critical">Critical</option>
            </select>
          </div>
        </div>
      </div>

      <!-- Loading -->
      <div v-if="findingsLoading" class="bg-white border border-gray-200 rounded-xl shadow-sm p-12 text-center">
        <svg class="animate-spin h-8 w-8 text-blue-600 mx-auto" fill="none" viewBox="0 0 24 24">
          <circle class="opacity-25" cx="12" cy="12" r="10" stroke="currentColor" stroke-width="4"></circle>
          <path class="opacity-75" fill="currentColor" d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4zm2 5.291A7.962 7.962 0 014 12H0c0 3.042 1.135 5.824 3 7.938l3-2.647z"></path>
        </svg>
        <p class="mt-2 text-sm text-gray-600">Loading findings...</p>
      </div>

      <!-- Findings List -->
      <div v-else-if="filteredFindings.length > 0" class="space-y-4">
        <div
          v-for="finding in filteredFindings"
          :key="finding.id"
          class="bg-white border border-gray-200 rounded-xl shadow-sm overflow-hidden"
        >
          <!-- Finding Header (always visible) -->
          <div
            @click="toggleFinding(finding.id)"
            class="px-6 py-4 cursor-pointer hover:bg-gray-50 transition-colors"
          >
            <div class="flex items-center justify-between">
              <div class="flex items-center gap-4 min-w-0 flex-1">
                <!-- Patient Avatar -->
                <div class="h-10 w-10 rounded-full bg-gradient-to-br from-blue-500 to-blue-600 flex items-center justify-center flex-shrink-0">
                  <span class="text-white font-semibold text-sm">{{ getInitials(finding.consultation?.patient?.name) }}</span>
                </div>
                <div class="min-w-0 flex-1">
                  <div class="flex items-center gap-3 flex-wrap">
                    <h3 class="text-sm font-semibold text-gray-900">{{ finding.consultation?.patient?.name || 'Unknown Patient' }}</h3>
                    <span class="text-xs text-gray-500 font-mono">{{ finding.consultation?.consultation_number }}</span>
                  </div>
                  <div class="flex items-center gap-3 mt-1 flex-wrap">
                    <span class="text-sm font-medium text-gray-700">{{ finding.condition_name }}</span>
                    <span :class="getSeverityClass(finding.severity)" class="inline-flex items-center px-2 py-0.5 rounded-full text-xs font-semibold">
                      {{ finding.severity }}
                    </span>
                    <span v-if="finding.consultation?.status" :class="getStatusClass(finding.consultation.status)" class="inline-flex items-center px-2 py-0.5 rounded-full text-xs font-semibold">
                      {{ formatStatus(finding.consultation.status) }}
                    </span>
                  </div>
                </div>
              </div>
              <div class="flex items-center gap-4 flex-shrink-0 ml-4">
                <div class="text-right hidden sm:block">
                  <div class="text-xs text-gray-500">Diagnosed</div>
                  <div class="text-sm text-gray-700">{{ formatDate(finding.created_at) }}</div>
                </div>
                <svg
                  :class="['h-5 w-5 text-gray-400 transition-transform', expandedFindings.has(finding.id) ? 'rotate-180' : '']"
                  fill="none" stroke="currentColor" viewBox="0 0 24 24"
                >
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 9l-7 7-7-7" />
                </svg>
              </div>
            </div>
          </div>

          <!-- Expanded Details -->
          <div v-if="expandedFindings.has(finding.id)" class="border-t border-gray-200">
            <div class="px-6 py-5 grid grid-cols-1 lg:grid-cols-2 gap-6">
              <!-- Left: Diagnosis Details -->
              <div class="space-y-4">
                <div>
                  <h4 class="text-xs font-medium text-gray-500 uppercase tracking-wider mb-1">Condition</h4>
                  <p class="text-sm font-semibold text-gray-900">{{ finding.condition_name }}</p>
                </div>

                <div v-if="finding.description">
                  <h4 class="text-xs font-medium text-gray-500 uppercase tracking-wider mb-1">Description</h4>
                  <p class="text-sm text-gray-700 whitespace-pre-line">{{ finding.description }}</p>
                </div>

                <div v-if="finding.recommendations">
                  <h4 class="text-xs font-medium text-gray-500 uppercase tracking-wider mb-1">Recommendations</h4>
                  <p class="text-sm text-gray-700 whitespace-pre-line">{{ finding.recommendations }}</p>
                </div>

                <div class="flex flex-wrap gap-4">
                  <div>
                    <h4 class="text-xs font-medium text-gray-500 uppercase tracking-wider mb-1">Severity</h4>
                    <span :class="getSeverityClass(finding.severity)" class="inline-flex items-center px-2.5 py-1 rounded-full text-xs font-semibold">
                      {{ finding.severity }}
                    </span>
                  </div>
                  <div v-if="finding.follow_up_date">
                    <h4 class="text-xs font-medium text-gray-500 uppercase tracking-wider mb-1">Follow-up Date</h4>
                    <p class="text-sm text-gray-700">{{ formatDateShort(finding.follow_up_date) }}</p>
                  </div>
                  <div v-if="finding.icd_codes?.length">
                    <h4 class="text-xs font-medium text-gray-500 uppercase tracking-wider mb-1">ICD Codes</h4>
                    <div class="flex flex-wrap gap-1">
                      <span v-for="code in finding.icd_codes" :key="code" class="px-2 py-0.5 bg-gray-100 text-gray-700 text-xs rounded font-mono">{{ code }}</span>
                    </div>
                  </div>
                </div>
              </div>

              <!-- Right: Consultation & Prescription -->
              <div class="space-y-4">
                <!-- Consultation Info -->
                <div class="bg-gray-50 rounded-lg p-4">
                  <h4 class="text-xs font-medium text-gray-500 uppercase tracking-wider mb-3">Consultation Details</h4>
                  <div class="space-y-2 text-sm">
                    <div class="flex justify-between">
                      <span class="text-gray-500">Patient</span>
                      <span class="text-gray-900 font-medium">{{ finding.consultation?.patient?.name }}</span>
                    </div>
                    <div class="flex justify-between">
                      <span class="text-gray-500">Consultation #</span>
                      <span class="text-gray-900 font-mono text-xs">{{ finding.consultation?.consultation_number }}</span>
                    </div>
                    <div v-if="finding.consultation?.scheduled_at" class="flex justify-between">
                      <span class="text-gray-500">Scheduled</span>
                      <span class="text-gray-900">{{ formatDate(finding.consultation.scheduled_at) }}</span>
                    </div>
                    <div class="flex justify-between">
                      <span class="text-gray-500">Status</span>
                      <span :class="getStatusClass(finding.consultation?.status)" class="inline-flex items-center px-2 py-0.5 rounded-full text-xs font-semibold">
                        {{ formatStatus(finding.consultation?.status || '') }}
                      </span>
                    </div>
                  </div>
                  <div class="mt-3 pt-3 border-t border-gray-200">
                    <router-link :to="`/consultations/${finding.consultation?.id}`" class="text-sm text-blue-600 hover:text-blue-700 font-medium transition-colors">
                      Open Consultation →
                    </router-link>
                  </div>
                </div>

                <!-- Prescription -->
                <div v-if="finding.prescription" class="bg-blue-50 rounded-lg p-4">
                  <h4 class="text-xs font-medium text-blue-700 uppercase tracking-wider mb-3">Prescription</h4>
                  <div v-if="finding.prescription.items?.length" class="space-y-2">
                    <div
                      v-for="(item, i) in finding.prescription.items"
                      :key="i"
                      class="bg-white rounded-md p-3 border border-blue-100"
                    >
                      <div class="flex items-start justify-between">
                        <div>
                          <p class="text-sm font-medium text-gray-900">{{ item.medication_name }}</p>
                          <div class="flex flex-wrap gap-2 mt-1">
                            <span v-if="item.dosage" class="text-xs text-gray-600">{{ item.dosage }}</span>
                            <span v-if="item.frequency" class="text-xs text-gray-600">- {{ item.frequency }}</span>
                            <span v-if="item.duration" class="text-xs text-gray-600">- {{ item.duration }}</span>
                          </div>
                          <p v-if="item.instructions" class="text-xs text-gray-500 mt-1">{{ item.instructions }}</p>
                        </div>
                        <span v-if="item.type" class="text-xs bg-blue-100 text-blue-700 px-2 py-0.5 rounded font-medium flex-shrink-0">
                          {{ item.type }}
                        </span>
                      </div>
                    </div>
                  </div>
                  <p v-else class="text-sm text-blue-600">No items in prescription</p>
                  <p v-if="finding.prescription.notes" class="text-xs text-gray-600 mt-2 italic">{{ finding.prescription.notes }}</p>
                </div>
                <div v-else class="bg-gray-50 rounded-lg p-4 text-center">
                  <p class="text-sm text-gray-500">No prescription added</p>
                </div>
              </div>
            </div>
          </div>
        </div>
      </div>

      <!-- Empty State -->
      <div v-else class="bg-white border border-gray-200 rounded-xl shadow-sm p-12 text-center">
        <svg class="mx-auto h-12 w-12 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z" />
        </svg>
        <h3 class="mt-2 text-sm font-medium text-gray-900">No findings yet</h3>
        <p class="mt-1 text-sm text-gray-600">Diagnosis findings will appear here after consultations are completed.</p>
      </div>

      <!-- Findings Pagination -->
      <div v-if="findingsPagination.total > findingsPagination.per_page" class="mt-4 bg-white border border-gray-200 rounded-xl shadow-sm px-6 py-4 flex items-center justify-between">
        <div class="text-sm text-gray-700">
          Showing {{ ((findingsPagination.current_page - 1) * findingsPagination.per_page) + 1 }} to {{ Math.min(findingsPagination.current_page * findingsPagination.per_page, findingsPagination.total) }} of {{ findingsPagination.total }} findings
        </div>
        <div class="flex gap-2">
          <button @click="loadFindings(findingsPagination.current_page - 1)" :disabled="findingsPagination.current_page === 1" class="px-3 py-1 border border-gray-300 rounded-md text-sm font-medium text-gray-700 bg-white hover:bg-gray-50 disabled:opacity-50 disabled:cursor-not-allowed transition">
            Previous
          </button>
          <button @click="loadFindings(findingsPagination.current_page + 1)" :disabled="findingsPagination.current_page === findingsPagination.last_page" class="px-3 py-1 border border-gray-300 rounded-md text-sm font-medium text-gray-700 bg-white hover:bg-gray-50 disabled:opacity-50 disabled:cursor-not-allowed transition">
            Next
          </button>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, computed, onMounted, watch } from 'vue'
import { consultationService } from '@/services'
import { useToast } from '@/composables/useToast'
import { useAuthStore } from '@/stores/auth'

const auth = useAuthStore()

const canCreateConsultation = computed(() => {
  if (auth.user?.access_level === 0) return true
  return (auth.user?.permissions || []).includes('view_all_consultations')
})

const { error: showError } = useToast()

// ==================== TAB STATE ====================
const activeTab = ref('consultations')

// ==================== CONSULTATIONS STATE ====================
const consultations = ref([])
const loading = ref(false)
const searchQuery = ref('')
const filterStatus = ref('')
const filterDateFrom = ref('')
const filterDateTo = ref('')
const pagination = ref({
  current_page: 1,
  last_page: 1,
  per_page: 15,
  total: 0
})

// ==================== FINDINGS STATE ====================
const findings = ref([])
const findingsLoading = ref(false)
const findingsSearch = ref('')
const findingsSeverityFilter = ref('')
const expandedFindings = ref(new Set())
const findingsLoaded = ref(false)
const findingsPagination = ref({
  current_page: 1,
  last_page: 1,
  per_page: 15,
  total: 0
})

// ==================== COMPUTED ====================
const filteredConsultations = computed(() => {
  let filtered = consultations.value

  if (searchQuery.value) {
    const query = searchQuery.value.toLowerCase()
    filtered = filtered.filter(c =>
      c.consultation_number?.toLowerCase().includes(query) ||
      c.patient?.name?.toLowerCase().includes(query) ||
      c.chief_complaint?.toLowerCase().includes(query)
    )
  }

  if (filterStatus.value) {
    filtered = filtered.filter(c => c.status === filterStatus.value)
  }

  return filtered
})

// Search and severity are applied server-side (see loadFindings), so the list
// and the pagination counters always agree.
const filteredFindings = computed(() => findings.value)

// ==================== HELPERS ====================
const getStatusClass = (status) => {
  const classes = {
    pending: 'bg-yellow-100 text-yellow-800',
    assigned: 'bg-blue-100 text-blue-800',
    in_progress: 'bg-purple-100 text-purple-800',
    completed: 'bg-green-100 text-green-800',
    cancelled: 'bg-red-100 text-red-800'
  }
  return classes[status] || 'bg-gray-100 text-gray-800'
}

const getStatusDotClass = (status) => {
  const classes = {
    pending: 'bg-yellow-600',
    assigned: 'bg-blue-600',
    in_progress: 'bg-purple-600',
    completed: 'bg-green-600',
    cancelled: 'bg-red-600'
  }
  return classes[status] || 'bg-gray-600'
}

const getTypeClass = (type) => {
  const classes = { online_chat: 'bg-blue-100 text-blue-800', online_video: 'bg-purple-100 text-purple-800', in_person: 'bg-green-100 text-green-800' }
  return classes[type] || 'bg-gray-100 text-gray-800'
}

const formatConsultationType = (type) => {
  const labels = { online_chat: 'Online Chat', online_video: 'Video Call', in_person: 'In-Person' }
  return labels[type] || type || 'Unknown'
}

const getSeverityClass = (severity) => {
  const classes = {
    mild: 'bg-green-100 text-green-800',
    moderate: 'bg-yellow-100 text-yellow-800',
    severe: 'bg-orange-100 text-orange-800',
    critical: 'bg-red-100 text-red-800'
  }
  return classes[severity] || 'bg-gray-100 text-gray-800'
}

const formatStatus = (status) => {
  if (!status) return ''
  return status.split('_').map(word => word.charAt(0).toUpperCase() + word.slice(1)).join(' ')
}

const formatDate = (dateString) => {
  if (!dateString) return '-'
  const date = new Date(dateString)
  return new Intl.DateTimeFormat('en-US', {
    month: 'short',
    day: 'numeric',
    year: 'numeric',
    hour: '2-digit',
    minute: '2-digit'
  }).format(date)
}

const formatDateShort = (dateString) => {
  if (!dateString) return '-'
  const date = new Date(dateString)
  return new Intl.DateTimeFormat('en-US', {
    month: 'short',
    day: 'numeric',
    year: 'numeric'
  }).format(date)
}

const getInitials = (name) => {
  if (!name) return '?'
  return name.split(' ').map(n => n[0]).join('').toUpperCase().slice(0, 2)
}

const toggleFinding = (id) => {
  if (expandedFindings.value.has(id)) {
    expandedFindings.value.delete(id)
  } else {
    expandedFindings.value.add(id)
  }
  expandedFindings.value = new Set(expandedFindings.value)
}

// ==================== DATA LOADING ====================
const fetchConsultations = async (page = 1) => {
  loading.value = true
  try {
    const params = {
      page,
      per_page: pagination.value.per_page
    }

    if (filterStatus.value) {
      params.status = filterStatus.value
    }
    if (filterDateFrom.value) {
      params.date_from = filterDateFrom.value
    }
    if (filterDateTo.value) {
      params.date_to = filterDateTo.value
    }

    const response = await consultationService.getConsultations(params)

    if (response.success) {
      consultations.value = response.data
      pagination.value = response.meta
    }
  } catch (error) {
    console.error('Error fetching consultations:', error)
    if (error.friendlyMessage) {
      showError(error.friendlyMessage, { title: error.friendlyTitle })
    }
  } finally {
    loading.value = false
  }
}

const loadFindings = async (page = 1) => {
  findingsLoading.value = true
  try {
    const params = { page, per_page: 15 }
    // Filter on the server so results span every page, not just the loaded one
    if (findingsSearch.value) params.search = findingsSearch.value
    if (findingsSeverityFilter.value) params.severity = findingsSeverityFilter.value

    const response = await consultationService.getDermatologistDiagnoses(params)

    if (response.success) {
      findings.value = response.data?.data || response.data || []
      const meta = response.data?.meta || response.meta || {}
      findingsPagination.value = {
        current_page: meta.current_page || response.data?.current_page || 1,
        last_page: meta.last_page || response.data?.last_page || 1,
        per_page: meta.per_page || response.data?.per_page || 15,
        total: meta.total || response.data?.total || 0
      }
      findingsLoaded.value = true
    }
  } catch (error) {
    console.error('Error fetching findings:', error)
    findings.value = []
  } finally {
    findingsLoading.value = false
  }
}

const goToPage = (page) => {
  if (page >= 1 && page <= pagination.value.last_page) {
    fetchConsultations(page)
  }
}

// ==================== WATCHERS ====================
watch(filterStatus, () => {
  fetchConsultations(1)
})

watch(filterDateFrom, () => {
  fetchConsultations(1)
})

watch(filterDateTo, () => {
  fetchConsultations(1)
})

// Findings filters re-query the server (debounced for typing)
let findingsSearchTimeout = null
watch(findingsSearch, () => {
  clearTimeout(findingsSearchTimeout)
  findingsSearchTimeout = setTimeout(() => loadFindings(1), 400)
})

watch(findingsSeverityFilter, () => {
  loadFindings(1)
})

// ==================== LIFECYCLE ====================
onMounted(() => {
  fetchConsultations()
  // Mark consultations as seen to clear the sidebar badge
  consultationService.markSeen().catch(() => {})
})
</script>
