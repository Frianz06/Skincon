<template>
  <div class="pb-20 lg:pb-0 max-w-3xl mx-auto">
    <h1 class="text-2xl font-bold text-gray-900 mb-2">Symptom Checker</h1>
    <p class="text-gray-500 mb-6">Select your symptoms to find possible skin conditions. This is not a diagnosis — please consult a dermatologist.</p>

    <!-- Loading symptoms -->
    <div v-if="loadingSymptoms" class="flex justify-center py-12">
      <div class="animate-spin rounded-full h-8 w-8 border-b-2 border-blue-600"></div>
    </div>

    <template v-else>
      <!-- Body Area -->
      <div class="bg-white border border-gray-200 rounded-xl p-6 mb-6">
        <h2 class="font-semibold text-gray-900 mb-3">Where is the problem?</h2>
        <div class="flex flex-wrap gap-2">
          <button
            v-for="area in bodyAreas" :key="area" type="button"
            @click="selectedBodyArea = selectedBodyArea === area ? '' : area"
            :class="['px-3 py-1.5 rounded-full text-sm font-medium border transition-colors', selectedBodyArea === area ? 'bg-blue-600 text-white border-blue-600' : 'bg-white text-gray-700 border-gray-300 hover:border-blue-300']"
          >
            {{ area }}
          </button>
        </div>
      </div>

      <!-- Symptoms -->
      <div class="bg-white border border-gray-200 rounded-xl p-6 mb-6">
        <h2 class="font-semibold text-gray-900 mb-3">What symptoms do you have?</h2>
        <div class="flex flex-wrap gap-2">
          <button
            v-for="symptom in availableSymptoms" :key="symptom" type="button"
            @click="toggleSymptom(symptom)"
            :class="['px-3 py-1.5 rounded-full text-sm font-medium border transition-colors', selectedSymptoms.includes(symptom) ? 'bg-purple-600 text-white border-purple-600' : 'bg-white text-gray-700 border-gray-300 hover:border-purple-300']"
          >
            {{ symptom }}
          </button>
        </div>
      </div>

      <!-- Check Button -->
      <button
        @click="checkSymptoms"
        :disabled="selectedSymptoms.length === 0 || checking"
        class="w-full py-3 bg-blue-600 text-white font-semibold rounded-xl hover:bg-blue-700 disabled:opacity-50 disabled:cursor-not-allowed mb-6"
      >
        {{ checking ? 'Analyzing...' : `Check ${selectedSymptoms.length} Symptom${selectedSymptoms.length !== 1 ? 's' : ''}` }}
      </button>

      <!-- Results -->
      <div v-if="results.length > 0" class="space-y-4">
        <h2 class="text-lg font-semibold text-gray-900">Possible Conditions</h2>
        <p class="text-sm text-amber-600 bg-amber-50 border border-amber-200 rounded-lg p-3">
          These are possible matches based on your symptoms. Please book a consultation with a dermatologist for an accurate diagnosis.
        </p>

        <div v-for="result in results" :key="result.condition.id" class="bg-white border border-gray-200 rounded-xl p-5">
          <div class="flex items-start justify-between">
            <div>
              <h3 class="font-semibold text-gray-900">{{ result.condition.name }}</h3>
              <span class="text-xs text-gray-400">{{ result.condition.category }} · {{ result.condition.icd_code }}</span>
            </div>
            <div class="flex items-center gap-1 bg-blue-50 px-2 py-1 rounded-full">
              <span class="text-sm font-semibold text-blue-700">{{ Math.round(result.confidence * 100) }}%</span>
              <span class="text-xs text-blue-500">match</span>
            </div>
          </div>
          <p class="text-sm text-gray-600 mt-2">{{ result.condition.description }}</p>
          <div class="flex flex-wrap gap-1 mt-3">
            <span v-for="s in result.matched_symptoms" :key="s" class="px-2 py-0.5 bg-purple-50 text-purple-700 text-xs rounded-full">
              {{ s }}
            </span>
          </div>
          <router-link to="/discover/dermatologists" class="inline-flex items-center text-sm text-blue-600 hover:text-blue-700 font-medium mt-3">
            Find a dermatologist for this condition →
          </router-link>
        </div>
      </div>

      <!-- No results -->
      <div v-else-if="hasChecked && results.length === 0" class="bg-gray-50 border border-gray-200 rounded-xl p-8 text-center">
        <p class="text-gray-500">No matching conditions found for your symptoms.</p>
        <p class="text-sm text-gray-400 mt-2">Try selecting different symptoms, or consult a dermatologist directly.</p>
        <router-link to="/discover/dermatologists" class="inline-block mt-4 px-6 py-2 bg-blue-600 text-white rounded-xl hover:bg-blue-700">
          Find a Dermatologist
        </router-link>
      </div>
    </template>
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import { dssService } from '@/services/dss'

const availableSymptoms = ref([])
const bodyAreas = ref([])
const selectedSymptoms = ref([])
const selectedBodyArea = ref('')
const loadingSymptoms = ref(true)
const checking = ref(false)
const hasChecked = ref(false)
const results = ref([])

function toggleSymptom(symptom) {
  const idx = selectedSymptoms.value.indexOf(symptom)
  if (idx >= 0) {
    selectedSymptoms.value.splice(idx, 1)
  } else {
    selectedSymptoms.value.push(symptom)
  }
}

async function checkSymptoms() {
  if (selectedSymptoms.value.length === 0) return
  checking.value = true
  hasChecked.value = true
  try {
    const response = await dssService.symptomCheck({
      symptoms: selectedSymptoms.value,
      body_area: selectedBodyArea.value || null,
    })
    results.value = response.data || []
  } catch (err) {
    console.error('Symptom check failed:', err)
    results.value = []
  } finally {
    checking.value = false
  }
}

onMounted(async () => {
  try {
    const response = await dssService.getSymptoms()
    if (response.success) {
      availableSymptoms.value = response.data.symptoms || []
      bodyAreas.value = response.data.body_areas || []
    }
  } catch (err) {
    console.error('Failed to load symptoms:', err)
  } finally {
    loadingSymptoms.value = false
  }
})
</script>
