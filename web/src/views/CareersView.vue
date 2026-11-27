<template>
  <div class="min-h-screen bg-gray-50">
    <!-- Header -->
    <header class="bg-white border-b border-gray-200">
      <div class="max-w-5xl mx-auto px-4 sm:px-6 py-6 flex items-center justify-between">
        <div class="flex items-center gap-3">
          <div class="h-10 w-10 bg-blue-600 rounded-xl flex items-center justify-center">
            <svg class="h-6 w-6 text-white" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m5.618-4.016A11.955 11.955 0 0112 2.944a11.955 11.955 0 01-8.618 3.04A12.02 12.02 0 003 9c0 5.591 3.824 10.29 9 11.622 5.176-1.332 9-6.03 9-11.622 0-1.042-.133-2.052-.382-3.016z" />
            </svg>
          </div>
          <div>
            <h1 class="text-xl font-bold text-gray-900">DermaApp Careers</h1>
            <p class="text-sm text-gray-500">Find your next opportunity</p>
          </div>
        </div>
        <router-link to="/login" class="text-sm font-medium text-blue-600 hover:text-blue-800">Sign In</router-link>
      </div>
    </header>

    <!-- Content -->
    <main class="max-w-5xl mx-auto px-4 sm:px-6 py-8">
      <!-- Search & Filters -->
      <div class="flex flex-col sm:flex-row gap-3 mb-6">
        <div class="flex-1 relative">
          <svg class="absolute left-3 top-1/2 -translate-y-1/2 h-5 w-5 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M21 21l-6-6m2-5a7 7 0 11-14 0 7 7 0 0114 0z" />
          </svg>
          <input v-model="search" type="text" placeholder="Search job postings..." class="w-full pl-10 pr-4 py-2.5 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent" @input="debouncedSearch" />
        </div>
        <select v-model="typeFilter" class="px-4 py-2.5 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500" @change="loadPostings">
          <option value="">All Types</option>
          <option value="full_time">Full Time</option>
          <option value="part_time">Part Time</option>
          <option value="contract">Contract</option>
        </select>
      </div>

      <!-- Loading -->
      <div v-if="loading" class="flex justify-center py-16">
        <div class="animate-spin h-8 w-8 border-4 border-blue-500 rounded-full border-t-transparent"></div>
      </div>

      <!-- Empty State -->
      <div v-else-if="postings.length === 0" class="text-center py-16">
        <svg class="mx-auto h-12 w-12 text-gray-300" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M21 13.255A23.931 23.931 0 0112 15c-3.183 0-6.22-.62-9-1.745M16 6V4a2 2 0 00-2-2h-4a2 2 0 00-2 2v2m4 6h.01M5 20h14a2 2 0 002-2V8a2 2 0 00-2-2H5a2 2 0 00-2 2v10a2 2 0 002 2z" />
        </svg>
        <h3 class="mt-3 text-lg font-medium text-gray-900">No open positions</h3>
        <p class="mt-1 text-sm text-gray-500">Check back later for new opportunities.</p>
      </div>

      <!-- Job Postings Grid -->
      <div v-else class="space-y-4">
        <router-link
          v-for="posting in postings"
          :key="posting.id"
          :to="`/careers/${posting.id}`"
          class="block bg-white rounded-lg border border-gray-200 p-6 hover:border-blue-300 hover:shadow-md transition-all"
        >
          <div class="flex items-start justify-between">
            <div class="flex-1 min-w-0">
              <h2 class="text-lg font-semibold text-gray-900">{{ posting.title }}</h2>
              <p v-if="posting.clinic" class="text-sm text-gray-500 mt-0.5">{{ posting.clinic.name }}</p>
              <div class="flex flex-wrap gap-2 mt-3">
                <span v-if="posting.employment_type" class="inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-medium bg-blue-100 text-blue-700">
                  {{ formatType(posting.employment_type) }}
                </span>
                <span v-if="posting.slots" class="inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-medium bg-gray-100 text-gray-700">
                  {{ posting.slots }} {{ posting.slots === 1 ? 'slot' : 'slots' }}
                </span>
                <span v-if="posting.deadline" class="inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-medium bg-amber-100 text-amber-700">
                  Deadline: {{ formatDate(posting.deadline) }}
                </span>
              </div>
              <p v-if="posting.description" class="mt-3 text-sm text-gray-600 line-clamp-2">{{ posting.description }}</p>
            </div>
            <svg class="h-5 w-5 text-gray-400 flex-shrink-0 ml-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5l7 7-7 7" />
            </svg>
          </div>
        </router-link>
      </div>

      <!-- Pagination -->
      <div v-if="meta.last_page > 1" class="flex justify-center gap-2 mt-8">
        <button
          v-for="page in meta.last_page"
          :key="page"
          :class="[
            'px-3 py-1.5 text-sm rounded-lg',
            page === meta.current_page ? 'bg-blue-600 text-white' : 'bg-white border border-gray-300 text-gray-700 hover:bg-gray-50'
          ]"
          @click="goToPage(page)"
        >{{ page }}</button>
      </div>
    </main>
  </div>
</template>

<script setup>
import { ref, reactive, onMounted } from 'vue'
import axios from 'axios'

const API_BASE = import.meta.env.VITE_API_BASE_URL || 'http://127.0.0.1:8000/api'

const loading = ref(true)
const postings = ref([])
const search = ref('')
const typeFilter = ref('')
const meta = reactive({ current_page: 1, last_page: 1 })

let searchTimeout = null

const loadPostings = async (page = 1) => {
  loading.value = true
  try {
    const params = { page, per_page: 10 }
    if (search.value) params.search = search.value
    if (typeFilter.value) params.type = typeFilter.value

    const res = await axios.get(`${API_BASE}/recruitment/postings`, { params })
    postings.value = res.data?.data || []
    Object.assign(meta, res.data?.meta || {})
  } catch (err) {
    console.error('Failed to load postings:', err)
  } finally {
    loading.value = false
  }
}

const debouncedSearch = () => {
  clearTimeout(searchTimeout)
  searchTimeout = setTimeout(() => loadPostings(), 400)
}

const goToPage = (page) => loadPostings(page)

const formatType = (type) => {
  const map = { full_time: 'Full Time', part_time: 'Part Time', contract: 'Contract' }
  return map[type] || type || ''
}

const formatDate = (date) => {
  if (!date) return ''
  return new Date(date).toLocaleDateString('en-US', { month: 'short', day: 'numeric', year: 'numeric' })
}

onMounted(() => loadPostings())
</script>
