<template>
  <div class="pb-20 lg:pb-0">
    <!-- Header -->
    <div class="mb-6">
      <h1 class="text-2xl lg:text-3xl font-bold text-gray-900">Clinic Services</h1>
      <p class="text-gray-500 mt-1">Book dermatology treatments and procedures</p>
    </div>

    <!-- Filters Bar -->
    <div class="bg-white border border-gray-200 rounded-xl p-4 mb-6">
      <div class="flex flex-col lg:flex-row gap-4">
        <!-- Search -->
        <div class="relative flex-1">
          <svg class="absolute left-3 top-1/2 -translate-y-1/2 h-5 w-5 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M21 21l-6-6m2-5a7 7 0 11-14 0 7 7 0 0114 0z" />
          </svg>
          <input
            v-model="searchQuery"
            type="text"
            placeholder="Search services..."
            class="w-full pl-10 pr-4 py-2.5 border border-gray-300 rounded-xl focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
          />
        </div>

        <!-- Filters -->
        <div class="flex gap-3 flex-wrap lg:flex-nowrap">
          <select
            v-model="selectedCategory"
            class="px-4 py-2.5 border border-gray-300 rounded-xl bg-white focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
          >
            <option value="">All Categories</option>
            <option v-for="cat in categories" :key="cat" :value="cat">{{ cat }}</option>
          </select>

          <select
            v-model="selectedSpecialty"
            class="px-4 py-2.5 border border-gray-300 rounded-xl bg-white focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
          >
            <option value="">All Specialties</option>
            <option v-for="spec in specialties" :key="spec" :value="spec">{{ spec }}</option>
          </select>

          <!-- Price Range -->
          <input v-model="minPrice" type="number" min="0" placeholder="Min ₱" @change="loadServices" class="w-24 px-3 py-2.5 border border-gray-300 rounded-xl focus:ring-2 focus:ring-blue-500 text-sm" />
          <input v-model="maxPrice" type="number" min="0" placeholder="Max ₱" @change="loadServices" class="w-24 px-3 py-2.5 border border-gray-300 rounded-xl focus:ring-2 focus:ring-blue-500 text-sm" />

          <!-- Sort -->
          <select
            v-model="sortBy"
            class="px-4 py-2.5 border border-gray-300 rounded-xl bg-white focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
          >
            <option value="popular">Most Popular</option>
            <option value="price_low">Price: Low to High</option>
            <option value="price_high">Price: High to Low</option>
            <option value="newest">Newest First</option>
          </select>
        </div>
      </div>
    </div>

    <!-- Loading State -->
    <div v-if="loading" class="grid grid-cols-1 lg:grid-cols-2 gap-4">
      <div v-for="i in 6" :key="i" class="bg-white border border-gray-200 rounded-xl overflow-hidden animate-pulse">
        <div class="h-40 bg-gray-200"></div>
        <div class="p-5">
          <div class="h-5 bg-gray-200 rounded w-3/4 mb-3"></div>
          <div class="h-4 bg-gray-200 rounded w-full mb-2"></div>
          <div class="h-4 bg-gray-200 rounded w-1/2 mb-4"></div>
          <div class="h-6 bg-gray-200 rounded w-1/3"></div>
        </div>
      </div>
    </div>

    <!-- Error State -->
    <div v-else-if="error" class="bg-white border border-red-200 rounded-xl p-12 text-center">
      <svg class="h-16 w-16 mx-auto text-red-300 mb-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="1.5" d="M12 9v2m0 4h.01m-6.938 4h13.856c1.54 0 2.502-1.667 1.732-2.5L13.732 4c-.77-.833-1.964-.833-2.732 0L4.082 16.5c-.77.833.192 2.5 1.732 2.5z" />
      </svg>
      <h3 class="text-lg font-medium text-gray-900 mb-2">Something went wrong</h3>
      <p class="text-gray-500 mb-4">{{ error }}</p>
      <button @click="loadServices" class="px-4 py-2 bg-blue-600 text-white rounded-lg hover:bg-blue-700 transition-colors">
        Try Again
      </button>
    </div>

    <!-- Services Grid -->
    <div v-else-if="services.length" class="grid grid-cols-1 lg:grid-cols-2 gap-6">
      <router-link
        v-for="service in services"
        :key="service.id"
        :to="`/discover/services/${service.id}`"
        class="bg-white border border-gray-200 rounded-xl overflow-hidden hover:shadow-lg transition-shadow flex flex-col sm:flex-row"
      >
        <!-- Service Image -->
        <div class="relative h-40 sm:h-auto sm:w-48 flex-shrink-0 bg-gray-100">
          <img
            v-if="service.image_url"
            :src="service.image_url"
            :alt="service.name"
            class="w-full h-full object-cover"
          />
          <div v-else class="w-full h-full flex items-center justify-center">
            <svg class="h-12 w-12 text-gray-300" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="1.5" d="M19.428 15.428a2 2 0 00-1.022-.547l-2.387-.477a6 6 0 00-3.86.517l-.318.158a6 6 0 01-3.86.517L6.05 15.21a2 2 0 00-1.806.547M8 4h8l-1 1v5.172a2 2 0 00.586 1.414l5 5c1.26 1.26.367 3.414-1.415 3.414H4.828c-1.782 0-2.674-2.154-1.414-3.414l5-5A2 2 0 009 10.172V5L8 4z" />
            </svg>
          </div>
        </div>

        <!-- Service Info -->
        <div class="p-5 flex-1 flex flex-col">
          <div class="flex-1">
            <div class="flex items-start justify-between mb-2">
              <div>
                <h3 class="font-semibold text-gray-900 text-lg">{{ service.name }}</h3>
                <span v-if="service.is_featured" class="inline-flex items-center gap-1 text-xs text-amber-600 font-medium">
                  <svg class="h-3 w-3 fill-current" viewBox="0 0 20 20"><path d="M10 15l-5.878 3.09 1.123-6.545L.489 6.91l6.572-.955L10 0l2.939 5.955 6.572.955-4.756 4.635 1.123 6.545z"/></svg>
                  Featured
                </span>
              </div>
              <span
                v-if="service.category"
                class="px-2 py-0.5 bg-blue-50 text-blue-700 text-xs font-medium rounded-full flex-shrink-0 ml-2"
              >
                {{ service.category }}
              </span>
            </div>
            <p class="text-gray-600 text-sm line-clamp-2 mb-3">{{ service.description }}</p>
            
            <!-- Duration & Clinic -->
            <div class="flex flex-wrap items-center gap-4 text-sm text-gray-500 mb-3">
              <div v-if="service.duration" class="flex items-center">
                <svg class="h-4 w-4 mr-1" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8v4l3 3m6-3a9 9 0 11-18 0 9 9 0 0118 0z" />
                </svg>
                {{ service.duration }} mins
              </div>
              <span v-if="service.clinic" @click.prevent.stop="$router.push(`/discover/clinics/${service.clinic.id}`)" class="flex items-center gap-1 hover:text-blue-600 transition-colors cursor-pointer">
                <svg class="h-4 w-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 21V5a2 2 0 00-2-2H7a2 2 0 00-2 2v16m14 0h2m-2 0h-5m-9 0H3m2 0h5M9 7h1m-1 4h1m4-4h1m-1 4h1m-5 10v-5a1 1 0 011-1h2a1 1 0 011 1v5m-4 0h4" />
                </svg>
                {{ service.clinic.name }}
                <svg v-if="service.is_premium" class="h-3.5 w-3.5 text-blue-500 flex-shrink-0" viewBox="0 0 20 20" fill="currentColor"><path fill-rule="evenodd" d="M10 18a8 8 0 100-16 8 8 0 000 16zm3.857-9.809a.75.75 0 00-1.214-.882l-3.483 4.79-1.88-1.88a.75.75 0 10-1.06 1.061l2.5 2.5a.75.75 0 001.137-.089l4-5.5z" clip-rule="evenodd" /></svg>
              </span>
            </div>
          </div>

          <!-- Rating -->
          <div v-if="service.total_reviews > 0" class="flex items-center gap-1 mb-3">
            <svg class="h-4 w-4 text-yellow-400 fill-current" viewBox="0 0 20 20"><path d="M10 15l-5.878 3.09 1.123-6.545L.489 6.91l6.572-.955L10 0l2.939 5.955 6.572.955-4.756 4.635 1.123 6.545z"/></svg>
            <span class="text-sm font-medium text-gray-700">{{ Number(service.average_rating).toFixed(1) }}</span>
            <span class="text-sm text-gray-400">({{ service.total_reviews }})</span>
          </div>

          <div class="flex items-center justify-between pt-3 border-t border-gray-100">
            <span v-if="service.discounted_price && service.discounted_price < service.price" class="flex flex-col">
              <span class="text-sm text-gray-400 line-through">₱{{ formatPrice(service.price) }}</span>
              <span class="text-xl font-bold text-green-600">₱{{ formatPrice(service.discounted_price) }}</span>
            </span>
            <span v-else class="text-xl font-bold text-blue-600">₱{{ formatPrice(service.price) }}</span>
            <span class="text-blue-600 font-medium text-sm flex items-center">
              Book Now
              <svg class="h-4 w-4 ml-1" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5l7 7-7 7" />
              </svg>
            </span>
          </div>
        </div>
      </router-link>
    </div>

    <!-- Empty State -->
    <div v-else class="bg-white border border-gray-200 rounded-xl p-12 text-center">
      <svg class="h-16 w-16 mx-auto text-gray-300 mb-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="1.5" d="M19.428 15.428a2 2 0 00-1.022-.547l-2.387-.477a6 6 0 00-3.86.517l-.318.158a6 6 0 01-3.86.517L6.05 15.21a2 2 0 00-1.806.547M8 4h8l-1 1v5.172a2 2 0 00.586 1.414l5 5c1.26 1.26.367 3.414-1.415 3.414H4.828c-1.782 0-2.674-2.154-1.414-3.414l5-5A2 2 0 009 10.172V5L8 4z" />
      </svg>
      <h3 class="text-lg font-medium text-gray-900 mb-2">No services found</h3>
      <p class="text-gray-500">Try adjusting your search or filters</p>
    </div>

    <!-- Pagination -->
    <div v-if="totalPages > 1" class="flex justify-center items-center gap-2 mt-8">
      <button
        @click="currentPage--"
        :disabled="currentPage === 1"
        class="p-2 rounded-lg border border-gray-300 disabled:opacity-50 disabled:cursor-not-allowed hover:bg-gray-50"
      >
        <svg class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 19l-7-7 7-7" />
        </svg>
      </button>
      <span class="text-gray-600">Page {{ currentPage }} of {{ totalPages }}</span>
      <button
        @click="currentPage++"
        :disabled="currentPage === totalPages"
        class="p-2 rounded-lg border border-gray-300 disabled:opacity-50 disabled:cursor-not-allowed hover:bg-gray-50"
      >
        <svg class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5l7 7-7 7" />
        </svg>
      </button>
    </div>
  </div>
</template>

<script setup>
import { ref, watch, onMounted } from 'vue'
import { serviceService } from '@/services'
import { DERMATOLOGY_SPECIALTIES } from '@/constants/specialties'

const services = ref([])
const loading = ref(true)
const error = ref(null)
const searchQuery = ref('')
const selectedCategory = ref('')
const selectedSpecialty = ref('')
const sortBy = ref('popular')
const minPrice = ref('')
const maxPrice = ref('')
const currentPage = ref(1)
const totalPages = ref(1)

const categories = [
  'Facial Treatments',
  'Laser Treatments',
  'Acne Treatments',
  'Anti-Aging',
  'Skin Rejuvenation',
  'Chemical Peels',
  'Injectables',
  'Consultations'
]

const specialties = DERMATOLOGY_SPECIALTIES

// Map frontend sort options to backend sort_by/sort_order params
function getSortParams() {
  switch (sortBy.value) {
    case 'price_low': return { sort_by: 'price', sort_order: 'asc' }
    case 'price_high': return { sort_by: 'price', sort_order: 'desc' }
    case 'newest': return { sort_by: 'created_at', sort_order: 'desc' }
    case 'popular':
    default: return { sort_by: 'created_at', sort_order: 'desc' }
  }
}

function formatPrice(price) {
  return Number(price || 0).toLocaleString('en-PH', { minimumFractionDigits: 2 })
}

async function loadServices() {
  try {
    loading.value = true
    error.value = null
    const params = {
      page: currentPage.value,
      per_page: 10,
      ...getSortParams()
    }
    if (searchQuery.value) params.search = searchQuery.value
    if (selectedCategory.value) params.category = selectedCategory.value
    if (selectedSpecialty.value) params.specialty = selectedSpecialty.value
    if (minPrice.value) params.min_price = minPrice.value
    if (maxPrice.value) params.max_price = maxPrice.value

    const response = await serviceService.getServices(params)
    if (response.success) {
      services.value = response.data.data || response.data
      totalPages.value = response.meta?.last_page || response.data.last_page || 1
    }
  } catch (err) {
    console.error('Failed to load services:', err)
    error.value = err.friendlyMessage || err.response?.data?.message || 'Failed to load services. Please try again.'
  } finally {
    loading.value = false
  }
}

// Debounced search - re-fetch from server
let searchTimeout
watch(searchQuery, () => {
  clearTimeout(searchTimeout)
  searchTimeout = setTimeout(() => {
    currentPage.value = 1
    loadServices()
  }, 400)
})

watch([selectedCategory, selectedSpecialty, sortBy], () => {
  currentPage.value = 1
  loadServices()
})

watch(currentPage, () => {
  loadServices()
})

onMounted(() => {
  loadServices()
})
</script>
