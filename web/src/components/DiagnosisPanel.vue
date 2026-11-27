<template>
  <div class="bg-gray-50 rounded-xl p-4">
    <div class="flex items-center justify-between mb-3">
      <h4 class="text-xs font-semibold text-gray-500 uppercase tracking-wide">Diagnosis</h4>
      <button 
        v-if="!showForm && canEdit" 
        @click="showForm = true" 
        class="text-xs text-purple-600 hover:text-purple-700 font-medium"
      >
        {{ diagnosis ? 'Edit' : 'Add' }}
      </button>
    </div>

    <!-- Loading State -->
    <div v-if="loading" class="flex items-center justify-center py-4">
      <svg class="animate-spin h-5 w-5 text-purple-600" fill="none" viewBox="0 0 24 24">
        <circle class="opacity-25" cx="12" cy="12" r="10" stroke="currentColor" stroke-width="4"></circle>
        <path class="opacity-75" fill="currentColor" d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4z"></path>
      </svg>
    </div>

    <!-- Diagnosis Form -->
    <form v-else-if="showForm" @submit.prevent="saveDiagnosis" class="space-y-3">
      <div>
        <label class="block text-xs font-medium text-gray-700 mb-1">Condition Name *</label>
        <input 
          v-model="form.condition_name" 
          type="text" 
          required
          placeholder="e.g., Eczema, Psoriasis"
          class="w-full px-3 py-2 text-sm border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-purple-500 focus:border-transparent"
        />
      </div>

      <div>
        <label class="block text-xs font-medium text-gray-700 mb-1">Severity *</label>
        <select 
          v-model="form.severity" 
          required
          class="w-full px-3 py-2 text-sm border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-purple-500 focus:border-transparent"
        >
          <option value="">Select severity</option>
          <option value="mild">Mild</option>
          <option value="moderate">Moderate</option>
          <option value="severe">Severe</option>
          <option value="critical">Critical</option>
        </select>
      </div>

      <div>
        <label class="block text-xs font-medium text-gray-700 mb-1">Description</label>
        <textarea 
          v-model="form.description" 
          rows="2"
          placeholder="Detailed findings..."
          class="w-full px-3 py-2 text-sm border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-purple-500 focus:border-transparent resize-none"
        ></textarea>
      </div>

      <div>
        <label class="block text-xs font-medium text-gray-700 mb-1">Recommendations</label>
        <textarea 
          v-model="form.recommendations" 
          rows="2"
          placeholder="Treatment recommendations..."
          class="w-full px-3 py-2 text-sm border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-purple-500 focus:border-transparent resize-none"
        ></textarea>
      </div>

      <div>
        <label class="block text-xs font-medium text-gray-700 mb-1">Follow-up Date</label>
        <input 
          v-model="form.follow_up_date" 
          type="date"
          :min="minFollowUpDate"
          class="w-full px-3 py-2 text-sm border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-purple-500 focus:border-transparent"
        />
      </div>

      <div class="flex gap-2 pt-2">
        <button 
          type="button" 
          @click="cancelForm" 
          class="flex-1 px-3 py-2 text-sm border border-gray-300 text-gray-700 rounded-lg hover:bg-gray-50"
        >
          Cancel
        </button>
        <button 
          type="submit" 
          :disabled="saving"
          class="flex-1 px-3 py-2 text-sm bg-purple-600 hover:bg-purple-700 text-white rounded-lg disabled:opacity-50"
        >
          {{ saving ? 'Saving...' : 'Save' }}
        </button>
      </div>
    </form>

    <!-- Diagnosis Display -->
    <div v-else-if="diagnosis" class="space-y-3">
      <div class="flex items-center gap-2">
        <span class="text-sm font-medium text-gray-900">{{ diagnosis.condition_name }}</span>
        <span :class="getSeverityClass(diagnosis.severity)" class="inline-flex items-center px-2 py-0.5 rounded-full text-xs font-medium">
          {{ capitalize(diagnosis.severity) }}
        </span>
      </div>

      <p v-if="diagnosis.description" class="text-sm text-gray-600">{{ diagnosis.description }}</p>

      <div v-if="diagnosis.recommendations" class="bg-white rounded-lg p-3 border border-gray-200">
        <p class="text-xs font-medium text-gray-500 mb-1">Recommendations</p>
        <p class="text-sm text-gray-700">{{ diagnosis.recommendations }}</p>
      </div>

      <div v-if="diagnosis.follow_up_date" class="flex items-center gap-2 text-sm text-gray-600">
        <svg class="w-4 h-4 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M8 7V3m8 4V3m-9 8h10M5 21h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v12a2 2 0 002 2z" />
        </svg>
        Follow-up: {{ formatDate(diagnosis.follow_up_date) }}
      </div>

      <!-- Prescription Section -->
      <div v-if="diagnosis.prescription" class="mt-4 pt-4 border-t border-gray-200">
        <div class="flex items-center justify-between mb-2">
          <span class="text-xs font-semibold text-gray-500 uppercase tracking-wide">Prescription</span>
          <div class="flex items-center gap-2">
            <router-link
              :to="`/consultations/${consultationId}/prescription/print`"
              class="text-xs text-blue-600 hover:text-blue-700 font-medium"
            >
              Print
            </router-link>
            <button
              v-if="canEdit"
              @click="showPrescriptionForm = true"
              class="text-xs text-purple-600 hover:text-purple-700 font-medium"
            >
              Edit
            </button>
          </div>
        </div>
        <div class="space-y-2">
          <div 
            v-for="item in diagnosis.prescription.items" 
            :key="item.id" 
            class="bg-white rounded-lg p-2 border border-gray-200"
          >
            <div class="flex items-start justify-between">
              <div>
                <p class="text-sm font-medium text-gray-900">{{ item.medication_name }}</p>
                <p v-if="item.dosage || item.frequency" class="text-xs text-gray-500">
                  {{ item.dosage }}{{ item.dosage && item.frequency ? ', ' : '' }}{{ item.frequency }}
                </p>
                <p v-if="item.instructions" class="text-xs text-gray-600 mt-1">{{ item.instructions }}</p>
              </div>
              <span :class="getTypeClass(item.type)" class="text-xs font-medium px-2 py-0.5 rounded">
                {{ capitalize(item.type) }}
              </span>
            </div>
          </div>
        </div>
        <p v-if="diagnosis.prescription.valid_until" class="text-xs text-gray-500 mt-2">
          Valid until: {{ formatDate(diagnosis.prescription.valid_until) }}
        </p>
      </div>

      <!-- Add Prescription Button -->
      <button 
        v-else-if="canEdit"
        @click="showPrescriptionForm = true"
        class="w-full mt-3 px-3 py-2 text-sm border-2 border-dashed border-gray-300 text-gray-600 rounded-lg hover:border-purple-400 hover:text-purple-600 transition"
      >
        + Add Prescription
      </button>
    </div>

    <!-- No Findings -->
    <div v-else class="text-center py-4">
      <p class="text-sm text-gray-500">No findings yet</p>
      <button 
        v-if="canEdit" 
        @click="showForm = true"
        class="mt-2 text-sm text-purple-600 hover:text-purple-700 font-medium"
      >
        Add Findings
      </button>
    </div>

    <!-- Prescription Modal -->
    <Teleport to="body">
      <Transition name="modal">
        <div v-if="showPrescriptionForm" class="fixed inset-0 z-50 overflow-y-auto">
          <div class="fixed inset-0 bg-black/30 backdrop-blur-sm" @click="showPrescriptionForm = false"></div>
          <div class="flex min-h-full items-center justify-center p-4">
            <div class="relative bg-white rounded-xl shadow-xl max-w-lg w-full p-6 z-10 max-h-[90vh] overflow-y-auto">
              <h3 class="text-lg font-semibold text-gray-900 mb-4">Prescription</h3>
              
              <form @submit.prevent="savePrescription" class="space-y-4">
                <!-- Prescription Items -->
                <div class="space-y-3">
                  <div 
                    v-for="(item, index) in prescriptionForm.items" 
                    :key="index" 
                    class="bg-gray-50 rounded-lg p-3 relative"
                  >
                    <button 
                      v-if="prescriptionForm.items.length > 1"
                      type="button" 
                      @click="removeItem(index)" 
                      class="absolute top-2 right-2 text-gray-400 hover:text-red-500"
                    >
                      <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12" />
                      </svg>
                    </button>

                    <div class="grid grid-cols-2 gap-2">
                      <div class="col-span-2">
                        <label class="block text-xs font-medium text-gray-700 mb-1">Medication *</label>
                        <input 
                          v-model="item.medication_name" 
                          type="text" 
                          required
                          placeholder="Medicine name"
                          class="w-full px-3 py-2 text-sm border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-purple-500"
                        />
                      </div>
                      <div>
                        <label class="block text-xs font-medium text-gray-700 mb-1">Dosage</label>
                        <input 
                          v-model="item.dosage" 
                          type="text" 
                          placeholder="e.g., 500mg"
                          class="w-full px-3 py-2 text-sm border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-purple-500"
                        />
                      </div>
                      <div>
                        <label class="block text-xs font-medium text-gray-700 mb-1">Frequency</label>
                        <input 
                          v-model="item.frequency" 
                          type="text" 
                          placeholder="e.g., Twice daily"
                          class="w-full px-3 py-2 text-sm border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-purple-500"
                        />
                      </div>
                      <div>
                        <label class="block text-xs font-medium text-gray-700 mb-1">Duration</label>
                        <input 
                          v-model="item.duration" 
                          type="text" 
                          placeholder="e.g., 7 days"
                          class="w-full px-3 py-2 text-sm border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-purple-500"
                        />
                      </div>
                      <div>
                        <label class="block text-xs font-medium text-gray-700 mb-1">Type</label>
                        <select 
                          v-model="item.type"
                          class="w-full px-3 py-2 text-sm border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-purple-500"
                        >
                          <option value="topical">Topical</option>
                          <option value="oral">Oral</option>
                          <option value="injectable">Injectable</option>
                          <option value="other">Other</option>
                        </select>
                      </div>
                      <div class="col-span-2">
                        <label class="block text-xs font-medium text-gray-700 mb-1">Instructions</label>
                        <input 
                          v-model="item.instructions" 
                          type="text" 
                          placeholder="Usage instructions"
                          class="w-full px-3 py-2 text-sm border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-purple-500"
                        />
                      </div>
                    </div>
                  </div>
                </div>

                <button 
                  type="button" 
                  @click="addItem"
                  class="w-full px-3 py-2 text-sm border-2 border-dashed border-gray-300 text-gray-600 rounded-lg hover:border-purple-400 hover:text-purple-600"
                >
                  + Add Another Medication
                </button>

                <div>
                  <label class="block text-xs font-medium text-gray-700 mb-1">Valid Until</label>
                  <input 
                    v-model="prescriptionForm.valid_until" 
                    type="date"
                    :min="minFollowUpDate"
                    class="w-full px-3 py-2 text-sm border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-purple-500"
                  />
                </div>

                <div>
                  <label class="block text-xs font-medium text-gray-700 mb-1">Notes</label>
                  <textarea 
                    v-model="prescriptionForm.notes" 
                    rows="2"
                    placeholder="General prescription notes..."
                    class="w-full px-3 py-2 text-sm border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-purple-500 resize-none"
                  ></textarea>
                </div>

                <div class="flex gap-3 pt-2">
                  <button 
                    type="button" 
                    @click="showPrescriptionForm = false" 
                    class="flex-1 px-4 py-2 border border-gray-300 text-gray-700 rounded-lg hover:bg-gray-50"
                  >
                    Cancel
                  </button>
                  <button 
                    type="submit" 
                    :disabled="savingPrescription"
                    class="flex-1 px-4 py-2 bg-purple-600 hover:bg-purple-700 text-white rounded-lg disabled:opacity-50"
                  >
                    {{ savingPrescription ? 'Saving...' : 'Save Prescription' }}
                  </button>
                </div>
              </form>
            </div>
          </div>
        </div>
      </Transition>
    </Teleport>
  </div>
</template>

<script setup>
import { ref, computed, watch, onMounted } from 'vue'
import { consultationService } from '@/services'
import { useToast } from '@/composables/useToast'

const props = defineProps({
  consultationId: {
    type: [Number, String],
    required: true
  },
  consultationStatus: {
    type: String,
    required: true
  },
  isDermatologist: {
    type: Boolean,
    default: false
  }
})

const emit = defineEmits(['updated'])

const { success: showSuccess, error: showError } = useToast()

const loading = ref(false)
const saving = ref(false)
const savingPrescription = ref(false)
const showForm = ref(false)
const showPrescriptionForm = ref(false)
const diagnosis = ref(null)

const form = ref({
  condition_name: '',
  severity: '',
  description: '',
  recommendations: '',
  follow_up_date: ''
})

const prescriptionForm = ref({
  notes: '',
  valid_until: '',
  items: [createEmptyItem()]
})

const canEdit = computed(() => {
  return props.isDermatologist && ['in_progress', 'completed'].includes(props.consultationStatus)
})

const minFollowUpDate = computed(() => {
  const tomorrow = new Date()
  tomorrow.setDate(tomorrow.getDate() + 1)
  return tomorrow.toISOString().split('T')[0]
})

function createEmptyItem() {
  return {
    medication_name: '',
    dosage: '',
    frequency: '',
    duration: '',
    instructions: '',
    type: 'topical'
  }
}

function addItem() {
  prescriptionForm.value.items.push(createEmptyItem())
}

function removeItem(index) {
  prescriptionForm.value.items.splice(index, 1)
}

function capitalize(str) {
  return str ? str.charAt(0).toUpperCase() + str.slice(1) : ''
}

function formatDate(dateStr) {
  if (!dateStr) return ''
  const date = new Date(dateStr)
  return date.toLocaleDateString('en-US', { month: 'short', day: 'numeric', year: 'numeric' })
}

function getSeverityClass(severity) {
  const classes = {
    mild: 'bg-green-100 text-green-800',
    moderate: 'bg-yellow-100 text-yellow-800',
    severe: 'bg-orange-100 text-orange-800',
    critical: 'bg-red-100 text-red-800'
  }
  return classes[severity] || 'bg-gray-100 text-gray-800'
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

function cancelForm() {
  showForm.value = false
  resetForm()
}

function resetForm() {
  if (diagnosis.value) {
    form.value = {
      condition_name: diagnosis.value.condition_name || '',
      severity: diagnosis.value.severity || '',
      description: diagnosis.value.description || '',
      recommendations: diagnosis.value.recommendations || '',
      follow_up_date: diagnosis.value.follow_up_date?.split('T')[0] || ''
    }
  } else {
    form.value = {
      condition_name: '',
      severity: '',
      description: '',
      recommendations: '',
      follow_up_date: ''
    }
  }
}

function resetPrescriptionForm() {
  if (diagnosis.value?.prescription) {
    prescriptionForm.value = {
      notes: diagnosis.value.prescription.notes || '',
      valid_until: diagnosis.value.prescription.valid_until?.split('T')[0] || '',
      items: diagnosis.value.prescription.items?.map(item => ({
        medication_name: item.medication_name || '',
        dosage: item.dosage || '',
        frequency: item.frequency || '',
        duration: item.duration || '',
        instructions: item.instructions || '',
        type: item.type || 'topical',
        product_id: item.product_id || null
      })) || [createEmptyItem()]
    }
  } else {
    prescriptionForm.value = {
      notes: '',
      valid_until: '',
      items: [createEmptyItem()]
    }
  }
}

async function fetchDiagnosis() {
  loading.value = true
  try {
    const response = await consultationService.getDiagnosis(props.consultationId)
    if (response.success) {
      diagnosis.value = response.data || null
      if (diagnosis.value) {
        resetForm()
        resetPrescriptionForm()
      }
    }
  } catch (error) {
    console.error('Error fetching diagnosis:', error)
    diagnosis.value = null
  } finally {
    loading.value = false
  }
}

async function saveDiagnosis() {
  saving.value = true
  try {
    const response = await consultationService.saveDiagnosis(props.consultationId, form.value)
    if (response.success) {
      showSuccess('Diagnosis saved successfully')
      diagnosis.value = response.data
      showForm.value = false
      emit('updated', response.data)
    }
  } catch (error) {
    console.error('Error saving diagnosis:', error)
    showError(error.response?.data?.message || 'Failed to save diagnosis')
  } finally {
    saving.value = false
  }
}

async function savePrescription() {
  if (!diagnosis.value) return
  
  savingPrescription.value = true
  try {
    const response = await consultationService.addPrescription(diagnosis.value.id, prescriptionForm.value)
    if (response.success) {
      showSuccess('Prescription saved successfully')
      diagnosis.value = response.data
      showPrescriptionForm.value = false
      emit('updated', response.data)
    }
  } catch (error) {
    console.error('Error saving prescription:', error)
    showError(error.response?.data?.message || 'Failed to save prescription')
  } finally {
    savingPrescription.value = false
  }
}

watch(() => showPrescriptionForm.value, (show) => {
  if (show) {
    resetPrescriptionForm()
  }
})

onMounted(() => {
  fetchDiagnosis()
})
</script>

<style scoped>
.modal-enter-active,
.modal-leave-active {
  transition: opacity 0.3s ease;
}

.modal-enter-from,
.modal-leave-to {
  opacity: 0;
}
</style>
