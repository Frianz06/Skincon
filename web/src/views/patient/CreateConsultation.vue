<template>
  <div class="pb-20 lg:pb-0 max-w-3xl mx-auto">
    <!-- Page Header -->
    <div class="mb-6">
      <button @click="$router.push('/my-consultations')" class="flex items-center text-gray-600 hover:text-gray-900 mb-2">
        <svg class="h-5 w-5 mr-1" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 19l-7-7 7-7" />
        </svg>
        Back
      </button>
      <h1 class="text-2xl font-bold text-gray-900">Request Consultation</h1>
      <p class="text-gray-500">Describe your skin concern and our dermatologists will respond</p>
    </div>

    <!-- Form -->
    <form @submit.prevent="submitConsultation" class="space-y-6">
      <!-- Consultation Type -->
      <div class="bg-white border border-gray-200 rounded-xl p-6">
        <h3 class="font-semibold text-gray-900 mb-4">Consultation Type</h3>
        <div class="grid grid-cols-1 sm:grid-cols-2 gap-3">
          <label
            v-for="type in consultationTypes"
            :key="type.value"
            :class="[
              'flex items-center gap-3 p-4 border-2 rounded-xl cursor-pointer transition-all',
              form.type === type.value
                ? 'border-blue-500 bg-blue-50'
                : 'border-gray-200 hover:border-gray-300'
            ]"
          >
            <input
              type="radio"
              v-model="form.type"
              :value="type.value"
              class="sr-only"
            />
            <div :class="['p-2 rounded-lg', form.type === type.value ? 'bg-blue-500 text-white' : 'bg-gray-100 text-gray-600']">
              <component :is="type.icon" class="h-5 w-5" />
            </div>
            <div>
              <p class="font-medium text-gray-900">{{ type.label }}</p>
              <p class="text-sm text-gray-500">{{ type.description }}</p>
            </div>
          </label>
        </div>
      </div>

      <!-- Priority -->
      <div class="bg-white border border-gray-200 rounded-xl p-6">
        <h3 class="font-semibold text-gray-900 mb-4">Priority Level</h3>
        <div class="flex flex-wrap gap-3">
          <label
            v-for="priority in priorities"
            :key="priority.value"
            :class="[
              'flex items-center gap-2 px-4 py-2.5 border-2 rounded-lg cursor-pointer transition-all',
              form.priority === priority.value
                ? `border-${priority.color}-500 bg-${priority.color}-50 text-${priority.color}-700`
                : 'border-gray-200 hover:border-gray-300 text-gray-700'
            ]"
          >
            <input
              type="radio"
              v-model="form.priority"
              :value="priority.value"
              class="sr-only"
            />
            <span class="font-medium">{{ priority.label }}</span>
          </label>
        </div>
        <p v-if="form.priority === 'urgent'" class="mt-2 text-sm text-red-600">
          Urgent consultations have a higher fee and faster response time
        </p>
      </div>

      <!-- Chief Complaint -->
      <div class="bg-white border border-gray-200 rounded-xl p-6">
        <h3 class="font-semibold text-gray-900 mb-4">Chief Complaint *</h3>
        <input
          v-model="form.chief_complaint"
          type="text"
          required
          placeholder="e.g., Persistent acne on face and back"
          class="w-full px-4 py-2.5 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
        />
      </div>

      <!-- Symptoms -->
      <div class="bg-white border border-gray-200 rounded-xl p-6">
        <h3 class="font-semibold text-gray-900 mb-4">Describe Your Symptoms *</h3>
        <textarea
          v-model="form.symptoms"
          rows="4"
          required
          placeholder="Describe your symptoms in detail: when they started, how they feel, any changes you've noticed..."
          class="w-full px-4 py-2.5 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
        ></textarea>
      </div>

      <!-- Duration -->
      <div class="bg-white border border-gray-200 rounded-xl p-6">
        <h3 class="font-semibold text-gray-900 mb-4">Duration *</h3>
        <input
          v-model="form.duration"
          type="text"
          required
          placeholder="e.g., 2 weeks, 3 months"
          class="w-full px-4 py-2.5 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
        />
      </div>

      <!-- Previous Treatments -->
      <div class="bg-white border border-gray-200 rounded-xl p-6">
        <h3 class="font-semibold text-gray-900 mb-4">Previous Treatments (Optional)</h3>
        <textarea
          v-model="form.previous_treatments"
          rows="3"
          placeholder="List any treatments or medications you've tried for this condition..."
          class="w-full px-4 py-2.5 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
        ></textarea>
      </div>

      <!-- Photo Upload -->
      <div class="bg-white border border-gray-200 rounded-xl p-6">
        <h3 class="font-semibold text-gray-900 mb-2">Upload Photos</h3>
        <p class="text-sm text-gray-500 mb-4">Add up to 5 photos of your skin concern for better diagnosis</p>
        
        <div class="grid grid-cols-3 sm:grid-cols-5 gap-3">
          <!-- Uploaded Images -->
          <div
            v-for="(image, index) in images"
            :key="index"
            class="relative aspect-square rounded-lg overflow-hidden bg-gray-100 group"
          >
            <img :src="image.preview" class="w-full h-full object-cover" />
            <button
              type="button"
              @click="removeImage(index)"
              class="absolute top-1 right-1 p-1 bg-red-500 text-white rounded-full opacity-0 group-hover:opacity-100 transition-opacity"
            >
              <svg class="h-4 w-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12" />
              </svg>
            </button>
            <!-- Image details -->
            <div v-if="image.showDetails" class="absolute inset-0 bg-black/70 p-2 text-xs text-white">
              <input
                v-model="image.body_part"
                placeholder="Body part"
                class="w-full px-2 py-1 mb-1 bg-white/20 rounded text-white placeholder-white/60"
              />
              <input
                v-model="image.notes"
                placeholder="Notes"
                class="w-full px-2 py-1 bg-white/20 rounded text-white placeholder-white/60"
              />
            </div>
            <button
              type="button"
              @click="image.showDetails = !image.showDetails"
              class="absolute bottom-1 right-1 p-1 bg-black/50 text-white rounded text-xs"
            >
              {{ image.showDetails ? '✓' : '+' }}
            </button>
          </div>
          
          <!-- Add Image Button -->
          <label
            v-if="images.length < 5"
            class="aspect-square border-2 border-dashed border-gray-300 rounded-lg flex flex-col items-center justify-center cursor-pointer hover:border-blue-400 hover:bg-blue-50 transition-colors"
          >
            <svg class="h-8 w-8 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 4v16m8-8H4" />
            </svg>
            <span class="text-xs text-gray-500 mt-1">Add Photo</span>
            <input type="file" accept="image/*" @change="addImage" class="hidden" />
          </label>
        </div>
      </div>

      <!-- Submit -->
      <div class="flex gap-4">
        <button
          type="button"
          @click="$router.back()"
          class="flex-1 px-6 py-3 border border-gray-300 text-gray-700 font-medium rounded-xl hover:bg-gray-50"
        >
          Cancel
        </button>
        <button
          type="submit"
          :disabled="submitting"
          class="flex-1 px-6 py-3 bg-blue-600 text-white font-medium rounded-xl hover:bg-blue-700 disabled:opacity-50"
        >
          {{ submitting ? 'Submitting...' : 'Submit Consultation Request' }}
        </button>
      </div>
    </form>
  </div>
</template>

<script setup>
import { ref } from 'vue'
import { useRouter } from 'vue-router'
import api from '@/services/api'
import { useToast } from '@/composables/useToast'

const router = useRouter()
const toast = useToast()

const form = ref({
  type: 'online_chat',
  priority: 'normal',
  chief_complaint: '',
  symptoms: '',
  duration: '',
  previous_treatments: ''
})

const images = ref([])
const submitting = ref(false)

const consultationTypes = [
  {
    value: 'online_chat',
    label: 'Online Chat',
    description: 'Text-based consultation',
    icon: 'ChatIcon'
  },
  {
    value: 'video_call',
    label: 'Video Call',
    description: 'Face-to-face via video',
    icon: 'VideoIcon'
  }
]

const priorities = [
  { value: 'normal', label: 'Normal', color: 'blue' },
  { value: 'high', label: 'High', color: 'yellow' },
  { value: 'urgent', label: 'Urgent', color: 'red' }
]

function addImage(event) {
  const file = event.target.files?.[0]
  if (!file) return
  
  if (images.value.length >= 5) {
    toast.warning('Maximum 5 images allowed')
    return
  }
  
  const reader = new FileReader()
  reader.onload = (e) => {
    images.value.push({
      file,
      preview: e.target.result,
      body_part: '',
      notes: '',
      showDetails: false
    })
  }
  reader.readAsDataURL(file)
  event.target.value = ''
}

function removeImage(index) {
  images.value.splice(index, 1)
}

async function submitConsultation() {
  if (!form.value.chief_complaint || !form.value.symptoms || !form.value.duration) {
    toast.warning('Please fill in all required fields')
    return
  }
  
  try {
    submitting.value = true
    
    const formData = new FormData()
    formData.append('type', form.value.type)
    formData.append('priority', form.value.priority)
    formData.append('chief_complaint', form.value.chief_complaint)
    formData.append('symptoms', form.value.symptoms)
    formData.append('duration', form.value.duration)
    if (form.value.previous_treatments) {
      formData.append('previous_treatments', form.value.previous_treatments)
    }
    
    images.value.forEach((img, index) => {
      formData.append(`images[${index}][file]`, img.file)
      if (img.body_part) formData.append(`images[${index}][body_part]`, img.body_part)
      if (img.notes) formData.append(`images[${index}][notes]`, img.notes)
    })
    
    const response = await api.post('/patient/consultations', formData, {
      headers: { 'Content-Type': 'multipart/form-data' }
    })
    
    if (response.data.success) {
      router.push(`/my-consultations/${response.data.data.id}`)
    }
  } catch (err) {
    toast.error(err.response?.data?.message || 'Failed to submit consultation')
  } finally {
    submitting.value = false
  }
}
</script>
