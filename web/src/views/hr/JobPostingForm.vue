<template>
  <div class="p-6">
    <!-- Header -->
    <div class="mb-6">
      <router-link to="/hr/recruitment" class="text-blue-600 hover:text-blue-800 text-sm mb-2 inline-flex items-center">
        <svg class="h-4 w-4 mr-1" fill="none" viewBox="0 0 24 24" stroke="currentColor"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 19l-7-7 7-7" /></svg>
        Back to Job Postings
      </router-link>
      <h1 class="text-2xl font-bold text-gray-800">{{ isEdit ? 'Edit Job Posting' : 'Create Job Posting' }}</h1>
    </div>

    <!-- Loading -->
    <div v-if="pageLoading" class="flex justify-center py-12">
      <div class="animate-spin h-8 w-8 border-4 border-blue-500 rounded-full border-t-transparent"></div>
    </div>

    <!-- Form -->
    <form v-else @submit.prevent="savePosting" class="space-y-6">
      <div class="bg-white rounded-lg shadow p-6">
        <h2 class="text-lg font-semibold text-gray-800 mb-4">Posting Details</h2>
        <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
          <div class="md:col-span-2">
            <label class="block text-sm font-medium text-gray-700 mb-1">Title *</label>
            <input v-model="form.title" type="text" required class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent" placeholder="e.g. Hiring: Senior Dermatologist" />
          </div>
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Position *</label>
            <select v-model="form.position_id" required class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500">
              <option value="">Select Position</option>
              <option v-for="pos in positions" :key="pos.id" :value="pos.id">{{ pos.title }}</option>
            </select>
          </div>
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Employment Type *</label>
            <select v-model="form.employment_type" required class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500">
              <option value="full_time">Full Time</option>
              <option value="part_time">Part Time</option>
              <option value="contract">Contract</option>
            </select>
          </div>
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Deadline</label>
            <input v-model="form.deadline" type="date" class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent" />
          </div>
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Slots</label>
            <input v-model.number="form.slots" type="number" min="1" class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent" placeholder="Number of open slots" />
          </div>
        </div>
      </div>

      <div class="bg-white rounded-lg shadow p-6">
        <h2 class="text-lg font-semibold text-gray-800 mb-4">Description & Requirements</h2>
        <div class="space-y-4">
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Description *</label>
            <textarea v-model="form.description" rows="5" required class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent" placeholder="Describe the role, responsibilities, and what the candidate will do..."></textarea>
          </div>
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Requirements</label>
            <textarea v-model="form.requirements" rows="5" class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent" placeholder="List qualifications, skills, and experience required..."></textarea>
          </div>
        </div>
      </div>

      <!-- Error & Submit -->
      <div v-if="formError" class="bg-red-50 text-red-600 p-4 rounded-lg">{{ formError }}</div>
      <div class="flex justify-end space-x-3">
        <router-link to="/hr/recruitment" class="px-6 py-2 text-gray-700 border border-gray-300 rounded-lg hover:bg-gray-50">
          Cancel
        </router-link>
        <button type="submit" :disabled="saving" class="px-6 py-2 bg-blue-600 text-white rounded-lg hover:bg-blue-700 disabled:opacity-50">
          {{ saving ? 'Saving...' : (isEdit ? 'Update Posting' : 'Create Posting') }}
        </button>
      </div>
    </form>
  </div>
</template>

<script setup>
import { ref, reactive, computed, onMounted } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import api from '@/services/api'

const route = useRoute()
const router = useRouter()

const isEdit = computed(() => !!route.params.id)
const pageLoading = ref(true)
const saving = ref(false)
const formError = ref('')
const positions = ref([])

const form = reactive({
  title: '',
  position_id: '',
  description: '',
  requirements: '',
  employment_type: 'full_time',
  deadline: '',
  slots: 1
})

const loadFormData = async () => {
  pageLoading.value = true
  try {
    // Load positions
    const posRes = await api.get('/hr/positions', { params: { per_page: 100 } })
    positions.value = posRes.data?.data || []

    // If editing, load existing posting
    if (isEdit.value) {
      const res = await api.get(`/hr/job-postings/${route.params.id}`)
      const posting = res.data?.data
      if (posting) {
        Object.assign(form, {
          title: posting.title || '',
          position_id: posting.position_id || '',
          description: posting.description || '',
          requirements: posting.requirements || '',
          employment_type: posting.employment_type || 'full_time',
          deadline: posting.deadline ? posting.deadline.substring(0, 10) : '',
          slots: posting.slots || 1
        })
      }
    }
  } catch (err) {
    console.error('Failed to load form data:', err)
    formError.value = 'Failed to load required data'
  } finally {
    pageLoading.value = false
  }
}

const savePosting = async () => {
  saving.value = true
  formError.value = ''
  try {
    const data = { ...form }
    if (!data.deadline) delete data.deadline
    if (isEdit.value) {
      await api.put(`/hr/job-postings/${route.params.id}`, data)
    } else {
      await api.post('/hr/job-postings', data)
    }
    router.push('/hr/recruitment')
  } catch (err) {
    const errors = err.response?.data?.errors
    if (errors) {
      formError.value = Object.values(errors).flat().join(', ')
    } else {
      formError.value = err.response?.data?.message || 'Failed to save job posting'
    }
  } finally {
    saving.value = false
  }
}

onMounted(loadFormData)
</script>
