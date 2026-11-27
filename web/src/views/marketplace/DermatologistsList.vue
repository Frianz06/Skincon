<template>
  <div class="pb-20 lg:pb-0">
    <!-- Header -->
    <div class="flex items-center justify-between mb-6">
      <div>
        <h1 class="text-2xl lg:text-3xl font-bold text-gray-900">Dermatologists</h1>
        <p class="text-gray-600 mt-1">Find expert dermatologists for your skin concerns</p>
      </div>
    </div>

    <!-- Search and Filters -->
    <div class="bg-white border border-gray-200 rounded-xl p-4 mb-6">
      <div class="flex flex-col sm:flex-row gap-4">
        <div class="flex-1">
          <div class="relative">
            <svg class="absolute left-3 top-1/2 -translate-y-1/2 h-5 w-5 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M21 21l-6-6m2-5a7 7 0 11-14 0 7 7 0 0114 0z" />
            </svg>
            <input
              v-model="searchQuery"
              type="text"
              placeholder="Search dermatologists..."
              class="w-full pl-10 pr-4 py-2.5 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent"
              @input="debouncedSearch"
            />
          </div>
        </div>
        <div class="flex gap-3 flex-wrap">
          <div class="flex items-center gap-2">
            <input
              v-model="minFee"
              type="number"
              min="0"
              placeholder="Min ₱"
              class="w-24 px-3 py-2.5 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent text-sm"
              @change="debouncedSearch"
            />
            <span class="text-gray-400">-</span>
            <input
              v-model="maxFee"
              type="number"
              min="0"
              placeholder="Max ₱"
              class="w-24 px-3 py-2.5 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent text-sm"
              @change="debouncedSearch"
            />
          </div>
          <select
            v-model="sortBy"
            @change="loadDermatologists"
            class="px-4 py-2.5 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent"
          >
            <option value="rating">Top Rated</option>
            <option value="consultations">Most Consultations</option>
            <option value="price_low">Price: Low to High</option>
            <option value="price_high">Price: High to Low</option>
          </select>
        </div>
      </div>
    </div>

    <!-- Loading State -->
    <div v-if="loading" class="flex items-center justify-center py-16">
      <div class="animate-spin rounded-full h-10 w-10 border-b-2 border-blue-600"></div>
    </div>

    <!-- Empty State -->
    <div v-else-if="dermatologists.length === 0" class="bg-white border border-gray-200 rounded-xl p-12 text-center">
      <svg class="mx-auto h-16 w-16 text-gray-400 mb-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17 20h5v-2a3 3 0 00-5.356-1.857M17 20H7m10 0v-2c0-.656-.126-1.283-.356-1.857M7 20H2v-2a3 3 0 015.356-1.857M7 20v-2c0-.656.126-1.283.356-1.857m0 0a5.002 5.002 0 019.288 0M15 7a3 3 0 11-6 0 3 3 0 016 0z" />
      </svg>
      <h3 class="text-lg font-medium text-gray-900 mb-2">No dermatologists found</h3>
      <p class="text-gray-500">Try adjusting your search or filters</p>
    </div>

    <!-- Dermatologists Grid -->
    <div v-else class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6">
      <router-link
        v-for="derm in dermatologists"
        :key="derm.id"
        :to="`/discover/dermatologists/${derm.id}`"
        class="bg-white border border-gray-200 rounded-xl overflow-hidden hover:shadow-lg transition-shadow"
      >
        <div class="p-6">
          <div class="flex items-start space-x-4">
            <div class="h-16 w-16 rounded-full bg-gradient-to-br from-blue-500 to-blue-600 flex items-center justify-center flex-shrink-0 overflow-hidden">
              <img v-if="derm.profile_picture" :src="derm.profile_picture" :alt="derm.name" class="h-full w-full object-cover" />
              <span v-else class="text-white font-semibold text-xl">{{ getInitials(derm.name) }}</span>
            </div>
            <div class="flex-1 min-w-0">
              <h3 class="font-bold text-gray-900 text-lg">{{ derm.name }}</h3>
              <p class="text-sm text-gray-500">{{ formatSpecialties(derm.specialties) }}</p>
              <div v-if="derm.is_verified" class="flex items-center mt-1">
                <svg class="h-3.5 w-3.5 text-blue-500" fill="currentColor" viewBox="0 0 20 20">
                  <path fill-rule="evenodd" d="M6.267 3.455a3.066 3.066 0 001.745-.723 3.066 3.066 0 013.976 0 3.066 3.066 0 001.745.723 3.066 3.066 0 012.812 2.812c.051.643.304 1.254.723 1.745a3.066 3.066 0 010 3.976 3.066 3.066 0 00-.723 1.745 3.066 3.066 0 01-2.812 2.812 3.066 3.066 0 00-1.745.723 3.066 3.066 0 01-3.976 0 3.066 3.066 0 00-1.745-.723 3.066 3.066 0 01-2.812-2.812 3.066 3.066 0 00-.723-1.745 3.066 3.066 0 010-3.976 3.066 3.066 0 00.723-1.745 3.066 3.066 0 012.812-2.812zm7.44 5.252a1 1 0 00-1.414-1.414L9 10.586 7.707 9.293a1 1 0 00-1.414 1.414l2 2a1 1 0 001.414 0l4-4z" clip-rule="evenodd" />
                </svg>
                <span class="ml-1 text-xs font-medium text-blue-600">Verified Dermatologist</span>
              </div>
              <span v-if="derm.clinic?.name" @click.prevent.stop="$router.push(`/discover/clinics/${derm.clinic.id}`)" class="text-xs text-gray-400 mt-1 flex items-center gap-1 hover:text-blue-600 transition-colors cursor-pointer">{{ derm.clinic.name }}<svg v-if="derm.is_premium" class="h-3.5 w-3.5 text-blue-500 flex-shrink-0" viewBox="0 0 20 20" fill="currentColor"><path fill-rule="evenodd" d="M10 18a8 8 0 100-16 8 8 0 000 16zm3.857-9.809a.75.75 0 00-1.214-.882l-3.483 4.79-1.88-1.88a.75.75 0 10-1.06 1.061l2.5 2.5a.75.75 0 001.137-.089l4-5.5z" clip-rule="evenodd" /></svg></span>
              <div class="flex items-center mt-2">
                <div class="flex items-center">
                  <svg class="h-4 w-4 text-yellow-400 fill-current" viewBox="0 0 20 20">
                    <path d="M10 15l-5.878 3.09 1.123-6.545L.489 6.91l6.572-.955L10 0l2.939 5.955 6.572.955-4.756 4.635 1.123 6.545z"/>
                  </svg>
                  <span class="ml-1 text-sm font-medium text-gray-700">{{ derm.average_rating > 0 ? derm.average_rating.toFixed(1) : 'New' }}</span>
                </div>
                <span class="mx-2 text-gray-300">•</span>
                <span class="text-sm text-gray-500">{{ derm.total_reviews > 0 ? derm.total_reviews + ' reviews' : 'No reviews yet' }}</span>
              </div>
            </div>
          </div>

          <div v-if="derm.bio" class="mt-4">
            <p class="text-sm text-gray-600 line-clamp-2">{{ derm.bio }}</p>
          </div>

          <div class="mt-4 flex items-center justify-between pt-4 border-t border-gray-100">
            <div>
              <p class="text-xs text-gray-500">Consultation Fee</p>
              <p class="font-semibold text-blue-600 text-lg">₱{{ formatPrice(derm.consultation_fee) }}</p>
            </div>
            <span class="inline-flex items-center px-3 py-1.5 bg-blue-50 text-blue-700 text-sm font-medium rounded-lg">
              Book Now →
            </span>
          </div>
        </div>
      </router-link>
    </div>

    <!-- Pagination -->
    <div v-if="meta && meta.last_page > 1" class="mt-8 flex items-center justify-center">
      <nav class="flex items-center space-x-2">
        <button
          @click="changePage(meta.current_page - 1)"
          :disabled="meta.current_page === 1"
          class="px-3 py-2 text-sm font-medium text-gray-700 bg-white border border-gray-300 rounded-lg hover:bg-gray-50 disabled:opacity-50 disabled:cursor-not-allowed"
        >
          Previous
        </button>
        <span class="px-4 py-2 text-sm text-gray-700">
          Page {{ meta.current_page }} of {{ meta.last_page }}
        </span>
        <button
          @click="changePage(meta.current_page + 1)"
          :disabled="meta.current_page === meta.last_page"
          class="px-3 py-2 text-sm font-medium text-gray-700 bg-white border border-gray-300 rounded-lg hover:bg-gray-50 disabled:opacity-50 disabled:cursor-not-allowed"
        >
          Next
        </button>
      </nav>
    </div>
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import { dermatologistService } from '@/services/dermatologist'

const dermatologists = ref([])
const loading = ref(true)
const searchQuery = ref('')
const sortBy = ref('rating')
const minFee = ref('')
const maxFee = ref('')
const meta = ref(null)
const currentPage = ref(1)

let searchTimeout = null

function formatSpecialties(val) {
  if (!val) return 'Dermatologist'
  if (Array.isArray(val)) return val.join(', ') || 'Dermatologist'
  if (typeof val === 'string') {
    try { const parsed = JSON.parse(val); if (Array.isArray(parsed)) return parsed.join(', ') || 'Dermatologist' } catch {}
    return val
  }
  return 'Dermatologist'
}

function getInitials(name) {
  return name?.split(' ').map(n => n[0]).join('').toUpperCase().slice(0, 2) || 'DR'
}

function formatPrice(price) {
  return Number(price || 0).toLocaleString('en-PH', { minimumFractionDigits: 2 })
}

function debouncedSearch() {
  clearTimeout(searchTimeout)
  searchTimeout = setTimeout(() => {
    currentPage.value = 1
    loadDermatologists()
  }, 300)
}

async function loadDermatologists() {
  try {
    loading.value = true
    const response = await dermatologistService.getDermatologists({
      page: currentPage.value,
      per_page: 12,
      search: searchQuery.value || undefined,
      sort: sortBy.value,
      min_fee: minFee.value || undefined,
      max_fee: maxFee.value || undefined
    })
    if (response.success) {
      dermatologists.value = response.data || []
      meta.value = response.meta
    }
  } catch (error) {
    console.error('Error loading dermatologists:', error)
  } finally {
    loading.value = false
  }
}

function changePage(page) {
  currentPage.value = page
  loadDermatologists()
  window.scrollTo({ top: 0, behavior: 'smooth' })
}

onMounted(() => {
  loadDermatologists()
})
</script>
