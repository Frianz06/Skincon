<template>
  <div class="min-h-screen bg-gray-50">
    <!-- Header -->
    <header class="bg-white border-b border-gray-200">
      <div class="max-w-3xl mx-auto px-4 sm:px-6 py-6 flex items-center justify-between">
        <div class="flex items-center gap-3">
          <div class="h-10 w-10 bg-blue-600 rounded-xl flex items-center justify-center">
            <svg class="h-6 w-6 text-white" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m5.618-4.016A11.955 11.955 0 0112 2.944a11.955 11.955 0 01-8.618 3.04A12.02 12.02 0 003 9c0 5.591 3.824 10.29 9 11.622 5.176-1.332 9-6.03 9-11.622 0-1.042-.133-2.052-.382-3.016z" />
            </svg>
          </div>
          <span class="text-xl font-bold text-gray-900">DermaApp Careers</span>
        </div>
        <router-link to="/careers" class="text-sm font-medium text-blue-600 hover:text-blue-800 flex items-center gap-1">
          <svg class="h-4 w-4" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 19l-7-7 7-7" /></svg>
          All Jobs
        </router-link>
      </div>
    </header>

    <main class="max-w-3xl mx-auto px-4 sm:px-6 py-8">
      <!-- Loading -->
      <div v-if="loading" class="flex justify-center py-16">
        <div class="animate-spin h-8 w-8 border-4 border-blue-500 rounded-full border-t-transparent"></div>
      </div>

      <template v-else-if="posting">
        <!-- Job Details -->
        <div class="bg-white rounded-lg border border-gray-200 p-6 mb-6">
          <h1 class="text-2xl font-bold text-gray-900">{{ posting.title }}</h1>
          <p v-if="posting.clinic" class="text-gray-500 mt-1">{{ posting.clinic.name }}</p>

          <div class="flex flex-wrap gap-2 mt-4">
            <span v-if="posting.employment_type" class="inline-flex items-center px-3 py-1 rounded-full text-sm font-medium bg-blue-100 text-blue-700">
              {{ formatType(posting.employment_type) }}
            </span>
            <span v-if="posting.position" class="inline-flex items-center px-3 py-1 rounded-full text-sm font-medium bg-purple-100 text-purple-700">
              {{ posting.position.title }}
            </span>
            <span v-if="posting.slots" class="inline-flex items-center px-3 py-1 rounded-full text-sm font-medium bg-gray-100 text-gray-700">
              {{ posting.slots }} {{ posting.slots === 1 ? 'opening' : 'openings' }}
            </span>
            <span v-if="posting.deadline" class="inline-flex items-center px-3 py-1 rounded-full text-sm font-medium bg-amber-100 text-amber-700">
              Deadline: {{ formatDate(posting.deadline) }}
            </span>
          </div>

          <div v-if="posting.description" class="mt-6">
            <h2 class="text-sm font-semibold text-gray-700 uppercase tracking-wider mb-2">Description</h2>
            <p class="text-gray-600 whitespace-pre-line">{{ posting.description }}</p>
          </div>

          <div v-if="posting.requirements" class="mt-6">
            <h2 class="text-sm font-semibold text-gray-700 uppercase tracking-wider mb-2">Requirements</h2>
            <p class="text-gray-600 whitespace-pre-line">{{ posting.requirements }}</p>
          </div>
        </div>

        <!-- Application Form -->
        <div class="bg-white rounded-lg border border-gray-200 p-6">
          <h2 class="text-lg font-semibold text-gray-900 mb-4">Apply for this Position</h2>

          <!-- Success -->
          <div v-if="submitted" class="text-center py-8">
            <div class="mx-auto h-12 w-12 bg-green-100 rounded-full flex items-center justify-center mb-4">
              <svg class="h-6 w-6 text-green-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7" />
              </svg>
            </div>
            <h3 class="text-lg font-medium text-gray-900">Application Submitted!</h3>
            <p class="text-gray-500 mt-1">Thank you for applying. The clinic will review your application and get back to you.</p>
            <router-link to="/careers" class="inline-block mt-4 text-blue-600 hover:text-blue-800 font-medium text-sm">Browse more jobs</router-link>
          </div>

          <!-- Form -->
          <form v-else @submit.prevent="submitApplication" class="space-y-4">
            <div class="grid grid-cols-1 sm:grid-cols-2 gap-4">
              <div>
                <label class="block text-sm font-medium text-gray-700 mb-1">Full Name *</label>
                <input v-model="form.applicant_name" type="text" required class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent" placeholder="Juan Dela Cruz" />
              </div>
              <div>
                <label class="block text-sm font-medium text-gray-700 mb-1">Email *</label>
                <input v-model="form.applicant_email" type="email" required class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent" placeholder="juan@email.com" />
              </div>
            </div>
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-1">Phone Number</label>
              <input v-model="form.applicant_phone" type="tel" class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent" placeholder="09XX XXX XXXX" />
            </div>
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-1">Cover Letter</label>
              <textarea v-model="form.cover_letter" rows="4" class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent" placeholder="Tell us why you're a great fit for this role..."></textarea>
            </div>
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-1">Resume (PDF, DOC, DOCX - max 5MB)</label>
              <input type="file" accept=".pdf,.doc,.docx" @change="onFileChange" class="w-full text-sm text-gray-500 file:mr-4 file:py-2 file:px-4 file:rounded-lg file:border-0 file:text-sm file:font-medium file:bg-blue-50 file:text-blue-700 hover:file:bg-blue-100" />
            </div>

            <div v-if="formError" class="bg-red-50 text-red-600 p-3 rounded-lg text-sm">{{ formError }}</div>

            <button type="submit" :disabled="submitting" class="w-full py-2.5 bg-blue-600 text-white font-medium rounded-lg hover:bg-blue-700 disabled:opacity-50 transition-colors">
              {{ submitting ? 'Submitting...' : 'Submit Application' }}
            </button>
          </form>
        </div>
      </template>

      <!-- Not Found -->
      <div v-else class="text-center py-16">
        <h3 class="text-lg font-medium text-gray-900">Job posting not found</h3>
        <router-link to="/careers" class="text-blue-600 hover:text-blue-800 text-sm mt-2 inline-block">Back to all jobs</router-link>
      </div>
    </main>
  </div>
</template>

<script setup>
import { ref, reactive, onMounted } from 'vue'
import { useRoute } from 'vue-router'
import axios from 'axios'

const API_BASE = import.meta.env.VITE_API_BASE_URL || 'http://127.0.0.1:8000/api'
const route = useRoute()

const loading = ref(true)
const posting = ref(null)
const submitted = ref(false)
const submitting = ref(false)
const formError = ref('')
const resumeFile = ref(null)

const form = reactive({
  applicant_name: '',
  applicant_email: '',
  applicant_phone: '',
  cover_letter: '',
})

const loadPosting = async () => {
  loading.value = true
  try {
    const res = await axios.get(`${API_BASE}/recruitment/postings/${route.params.id}`)
    posting.value = res.data?.data || null
  } catch {
    posting.value = null
  } finally {
    loading.value = false
  }
}

const onFileChange = (e) => {
  resumeFile.value = e.target.files[0] || null
}

const submitApplication = async () => {
  submitting.value = true
  formError.value = ''
  try {
    const formData = new FormData()
    formData.append('applicant_name', form.applicant_name)
    formData.append('applicant_email', form.applicant_email)
    if (form.applicant_phone) formData.append('applicant_phone', form.applicant_phone)
    if (form.cover_letter) formData.append('cover_letter', form.cover_letter)
    if (resumeFile.value) formData.append('resume', resumeFile.value)

    await axios.post(`${API_BASE}/recruitment/postings/${route.params.id}/apply`, formData, {
      headers: { 'Content-Type': 'multipart/form-data' },
    })
    submitted.value = true
  } catch (err) {
    const errors = err.response?.data?.errors
    if (errors) {
      formError.value = Object.values(errors).flat().join(', ')
    } else {
      formError.value = err.response?.data?.message || 'Failed to submit application. Please try again.'
    }
  } finally {
    submitting.value = false
  }
}

const formatType = (type) => {
  const map = { full_time: 'Full Time', part_time: 'Part Time', contract: 'Contract' }
  return map[type] || type || ''
}

const formatDate = (date) => {
  if (!date) return ''
  return new Date(date).toLocaleDateString('en-US', { month: 'short', day: 'numeric', year: 'numeric' })
}

onMounted(loadPosting)
</script>
