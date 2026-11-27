<template>
  <div>
    <!-- Hero Banner -->
    <div class="bg-gradient-to-r from-blue-600 to-blue-700 rounded-2xl p-8 lg:p-12 mb-10 text-white">
      <h1 class="text-3xl lg:text-4xl font-bold mb-3">Your Skin Deserves Expert Care</h1>
      <p class="text-blue-100 text-base lg:text-lg mb-6 max-w-2xl">
        Find trusted dermatologists, browse recommended skincare products, and book professional services -- all in one place.
      </p>
      <div class="relative max-w-lg">
        <svg class="absolute left-4 top-1/2 -translate-y-1/2 h-5 w-5 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M21 21l-6-6m2-5a7 7 0 11-14 0 7 7 0 0114 0z" />
        </svg>
        <input
          v-model="heroSearch"
          type="text"
          placeholder="Search dermatologists, products, services..."
          class="w-full pl-12 pr-4 py-3 rounded-xl text-gray-900 bg-white focus:ring-2 focus:ring-blue-300 focus:outline-none text-sm"
          @keydown.enter="handleHeroSearch"
        />
      </div>
    </div>

    <!-- Search Results Banner -->
    <div v-if="route.query.q" class="mb-6 bg-white border border-gray-200 rounded-xl p-4 flex items-center justify-between">
      <p class="text-gray-700">
        Showing results for <span class="font-semibold text-gray-900">"{{ route.query.q }}"</span> across all categories
      </p>
      <button @click="router.push('/marketplace')" class="text-sm text-blue-600 hover:text-blue-800 font-medium">Clear search</button>
    </div>

    <!-- Top Dermatologists Section -->
    <section class="mb-10">
      <div class="flex items-center justify-between mb-5">
        <div class="flex items-center">
          <svg class="h-5 w-5 text-blue-600 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M16 7a4 4 0 11-8 0 4 4 0 018 0zM12 14a7 7 0 00-7 7h14a7 7 0 00-7-7z" />
          </svg>
          <h2 class="text-xl font-bold text-gray-900">{{ route.query.q ? 'Dermatologists' : 'Top Dermatologists' }}</h2>
        </div>
        <router-link to="/marketplace/dermatologists" class="text-sm font-medium text-blue-600 hover:text-blue-700">
          See All &rarr;
        </router-link>
      </div>

      <div v-if="loadingDermatologists" class="flex items-center justify-center py-12">
        <div class="animate-spin rounded-full h-8 w-8 border-b-2 border-blue-600"></div>
      </div>

      <div v-else class="flex gap-4 overflow-x-auto pb-2 -mx-1 px-1 scrollbar-hide">
        <router-link
          v-for="derm in dermatologists"
          :key="derm.id"
          :to="`/marketplace/dermatologists/${derm.id}`"
          class="bg-white border border-gray-200 rounded-xl p-4 hover:shadow-md transition-shadow flex-shrink-0 w-72"
        >
          <div class="flex items-start space-x-4">
            <div class="h-14 w-14 rounded-full bg-gradient-to-br from-blue-500 to-blue-600 flex items-center justify-center flex-shrink-0 overflow-hidden">
              <img v-if="derm.profile_picture" :src="derm.profile_picture" :alt="derm.name" class="h-full w-full object-cover" />
              <span v-else class="text-white font-semibold text-lg">{{ getInitials(derm.name) }}</span>
            </div>
            <div class="flex-1 min-w-0">
              <div class="flex items-center gap-1.5">
                <h3 class="font-semibold text-gray-900 truncate">{{ formatDoctorName(derm.name) }}</h3>
                <svg v-if="derm.is_verified" class="h-4 w-4 text-blue-500 flex-shrink-0" fill="currentColor" viewBox="0 0 20 20">
                  <path fill-rule="evenodd" d="M6.267 3.455a3.066 3.066 0 001.745-.723 3.066 3.066 0 013.976 0 3.066 3.066 0 001.745.723 3.066 3.066 0 012.812 2.812c.051.643.304 1.254.723 1.745a3.066 3.066 0 010 3.976 3.066 3.066 0 00-.723 1.745 3.066 3.066 0 01-2.812 2.812 3.066 3.066 0 00-1.745.723 3.066 3.066 0 01-3.976 0 3.066 3.066 0 00-1.745-.723 3.066 3.066 0 01-2.812-2.812 3.066 3.066 0 00-.723-1.745 3.066 3.066 0 010-3.976 3.066 3.066 0 00.723-1.745 3.066 3.066 0 012.812-2.812zm7.44 5.252a1 1 0 00-1.414-1.414L9 10.586 7.707 9.293a1 1 0 00-1.414 1.414l2 2a1 1 0 001.414 0l4-4z" clip-rule="evenodd" />
                </svg>
              </div>
              <p class="text-sm text-gray-500 truncate">{{ formatSpecialties(derm.specialties) }}</p>
              <div class="flex items-center mt-1">
                <svg class="h-4 w-4 text-yellow-400 fill-current" viewBox="0 0 20 20">
                  <path d="M10 15l-5.878 3.09 1.123-6.545L.489 6.91l6.572-.955L10 0l2.939 5.955 6.572.955-4.756 4.635 1.123 6.545z"/>
                </svg>
                <span class="ml-1 text-sm font-medium text-gray-700">{{ derm.average_rating > 0 ? derm.average_rating.toFixed(1) : 'New' }}</span>
                <span class="mx-2 text-gray-300">|</span>
                <span class="text-sm text-blue-600 font-medium">{{ formatPrice(derm.consultation_fee) }}</span>
              </div>
            </div>
          </div>
        </router-link>
      </div>
    </section>

    <!-- Featured Products Section -->
    <section class="mb-10">
      <div class="flex items-center justify-between mb-5">
        <div class="flex items-center">
          <svg class="h-5 w-5 text-blue-600 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M16 11V7a4 4 0 00-8 0v4M5 9h14l1 12H4L5 9z" />
          </svg>
          <h2 class="text-xl font-bold text-gray-900">Featured Products</h2>
        </div>
        <router-link to="/marketplace/products" class="text-sm font-medium text-blue-600 hover:text-blue-700">
          See All &rarr;
        </router-link>
      </div>

      <div v-if="loadingProducts" class="flex items-center justify-center py-12">
        <div class="animate-spin rounded-full h-8 w-8 border-b-2 border-blue-600"></div>
      </div>

      <div v-else-if="errorProducts" class="bg-red-50 border border-red-200 rounded-xl p-6 text-center">
        <p class="text-red-600 text-sm mb-2">{{ errorProducts }}</p>
        <button @click="loadProducts" class="text-sm text-blue-600 hover:text-blue-700 font-medium">Try Again</button>
      </div>

      <div v-else class="grid grid-cols-2 sm:grid-cols-3 lg:grid-cols-4 gap-4">
        <router-link
          v-for="product in products"
          :key="product.id"
          :to="`/marketplace/products/${product.id}`"
          class="bg-white border border-gray-200 rounded-xl overflow-hidden hover:shadow-md transition-shadow"
        >
          <div class="aspect-square bg-gray-100 relative">
            <img
              v-if="product.image_url"
              :src="product.image_url"
              :alt="product.name"
              class="w-full h-full object-cover"
            />
            <div v-else class="w-full h-full flex items-center justify-center">
              <svg class="h-12 w-12 text-gray-300" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 16l4.586-4.586a2 2 0 012.828 0L16 16m-2-2l1.586-1.586a2 2 0 012.828 0L20 14m-6-6h.01M6 20h12a2 2 0 002-2V6a2 2 0 00-2-2H6a2 2 0 00-2 2v12a2 2 0 002 2z" />
              </svg>
            </div>
          </div>
          <div class="p-3">
            <h3 class="font-medium text-gray-900 text-sm truncate">{{ product.name }}</h3>
            <p v-if="product.clinic?.name" @click.prevent.stop="$router.push(`/marketplace/clinics/${product.clinic.id}`)" class="text-xs text-gray-500 truncate mb-2 hover:text-blue-600 cursor-pointer transition-colors">{{ product.clinic.name }}</p>
            <p class="font-semibold text-blue-600">{{ formatPrice(product.price) }}</p>
          </div>
        </router-link>
      </div>
    </section>

    <!-- Popular Services Section -->
    <section class="mb-10">
      <div class="flex items-center justify-between mb-5">
        <div class="flex items-center">
          <svg class="h-5 w-5 text-blue-600 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 11H5m14 0a2 2 0 012 2v6a2 2 0 01-2 2H5a2 2 0 01-2-2v-6a2 2 0 012-2m14 0V9a2 2 0 00-2-2M5 11V9a2 2 0 012-2m0 0V5a2 2 0 012-2h6a2 2 0 012 2v2M7 7h10" />
          </svg>
          <h2 class="text-xl font-bold text-gray-900">Popular Services</h2>
        </div>
        <router-link to="/marketplace/services" class="text-sm font-medium text-blue-600 hover:text-blue-700">
          See All &rarr;
        </router-link>
      </div>

      <div v-if="loadingServices" class="flex items-center justify-center py-12">
        <div class="animate-spin rounded-full h-8 w-8 border-b-2 border-blue-600"></div>
      </div>

      <div v-else-if="errorServices" class="bg-red-50 border border-red-200 rounded-xl p-6 text-center">
        <p class="text-red-600 text-sm mb-2">{{ errorServices }}</p>
        <button @click="loadServices" class="text-sm text-blue-600 hover:text-blue-700 font-medium">Try Again</button>
      </div>

      <div v-else class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-4">
        <router-link
          v-for="service in services"
          :key="service.id"
          :to="`/marketplace/services/${service.id}`"
          class="bg-white border border-gray-200 rounded-xl overflow-hidden hover:shadow-md transition-shadow"
        >
          <div class="h-32 bg-gray-100 relative">
            <img
              v-if="service.image_url"
              :src="service.image_url"
              :alt="service.name"
              class="w-full h-full object-cover"
            />
            <div v-else class="w-full h-full flex items-center justify-center bg-gradient-to-br from-blue-100 to-blue-200">
              <svg class="h-10 w-10 text-blue-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 11H5m14 0a2 2 0 012 2v6a2 2 0 01-2 2H5a2 2 0 01-2-2v-6a2 2 0 012-2m14 0V9a2 2 0 00-2-2M5 11V9a2 2 0 012-2m0 0V5a2 2 0 012-2h6a2 2 0 012 2v2M7 7h10" />
              </svg>
            </div>
          </div>
          <div class="p-4">
            <h3 class="font-semibold text-gray-900 truncate">{{ service.name }}</h3>
            <p v-if="service.clinic?.name" @click.prevent.stop="$router.push(`/marketplace/clinics/${service.clinic.id}`)" class="text-sm text-gray-500 truncate mb-2 hover:text-blue-600 cursor-pointer transition-colors">{{ service.clinic.name }}</p>
            <div class="flex items-center justify-between">
              <span class="font-semibold text-blue-600">{{ formatPrice(service.price) }}</span>
              <span v-if="service.duration_minutes || service.duration" class="text-xs text-gray-500">{{ service.duration_minutes || service.duration }} mins</span>
            </div>
          </div>
        </router-link>
      </div>
    </section>

    <!-- Download App Section -->
    <section class="mt-10 mb-4 app-download-section">
      <div class="bg-gradient-to-r from-blue-700 to-blue-600 rounded-2xl p-8 lg:p-10 flex flex-col md:flex-row items-center justify-between gap-6">
        <div class="text-white">
          <h2 class="text-2xl font-bold mb-2">Get the DermaApp Mobile App</h2>
          <p class="text-blue-100 max-w-lg">Download our mobile app for a better experience. Book consultations, browse products, and manage your skin health on the go.</p>
        </div>
        <div class="flex gap-3 flex-shrink-0">
          <a href="/downloads/dermaapp.apk" class="inline-flex items-center gap-2 px-6 py-3 bg-white text-gray-900 font-semibold rounded-xl hover:bg-gray-100 transition-colors">
            <svg class="h-6 w-6" viewBox="0 0 24 24" fill="currentColor"><path d="M17.523 2.078l-1.89 3.27a8.18 8.18 0 00-7.266 0L6.477 2.078a.498.498 0 00-.862.498l1.86 3.22A8.101 8.101 0 004 12.5h16a8.101 8.101 0 00-3.475-6.704l1.86-3.22a.498.498 0 00-.862-.498zM8.5 10a1 1 0 110-2 1 1 0 010 2zm7 0a1 1 0 110-2 1 1 0 010 2zM4 13.5v6A2.5 2.5 0 006.5 22h11a2.5 2.5 0 002.5-2.5v-6H4z"/></svg>
            Download for Android
          </a>
        </div>
      </div>
    </section>
  </div>
</template>

<script setup>
import { ref, onMounted, watch } from 'vue'
import { useRouter, useRoute } from 'vue-router'
import api from '@/services/api'

const router = useRouter()
const route = useRoute()

const dermatologists = ref([])
const products = ref([])
const services = ref([])

const loadingDermatologists = ref(true)
const loadingProducts = ref(true)
const loadingServices = ref(true)
const errorProducts = ref(null)
const errorServices = ref(null)
const heroSearch = ref('')

function getInitials(name) {
  return name?.split(' ').map(n => n[0]).join('').toUpperCase().slice(0, 2) || 'DR'
}

function formatDoctorName(name) {
  return name?.startsWith('Dr.') ? name : 'Dr. ' + name
}

function formatSpecialties(val) {
  if (!val) return 'Dermatologist'
  if (Array.isArray(val)) return val.join(', ') || 'Dermatologist'
  if (typeof val === 'string') {
    try { const p = JSON.parse(val); if (Array.isArray(p)) return p.join(', ') || 'Dermatologist' } catch {}
    return val
  }
  return 'Dermatologist'
}

function formatPrice(price) {
  return '\u20B1' + Number(price || 0).toLocaleString('en-PH', { minimumFractionDigits: 2 })
}

function handleHeroSearch() {
  if (!heroSearch.value.trim()) return
  // Search across all categories on the home page
  router.push({ path: '/marketplace', query: { q: heroSearch.value } })
}

function getSearchQuery() {
  return route.query.q || ''
}

async function loadDermatologists() {
  try {
    loadingDermatologists.value = true
    const params = { sort: 'rating', per_page: 6 }
    const q = getSearchQuery()
    if (q) params.search = q
    const response = await api.get('/public/dermatologists', { params })
    if (response.data.success) {
      dermatologists.value = response.data.data || []
    }
  } catch (error) {
    console.error('Error loading dermatologists:', error)
  } finally {
    loadingDermatologists.value = false
  }
}

async function loadProducts() {
  try {
    loadingProducts.value = true
    errorProducts.value = null
    const params = { per_page: 8 }
    const q = getSearchQuery()
    if (q) params.search = q
    const response = await api.get('/public/products', { params })
    if (response.data.success) {
      const data = response.data.data
      products.value = Array.isArray(data) ? data : (data.data || [])
    }
  } catch (err) {
    console.error('Error loading products:', err)
    errorProducts.value = err.friendlyMessage || 'Failed to load products.'
  } finally {
    loadingProducts.value = false
  }
}

async function loadServices() {
  try {
    loadingServices.value = true
    errorServices.value = null
    const params = { per_page: 6 }
    const q = getSearchQuery()
    if (q) params.search = q
    const response = await api.get('/public/services', { params })
    if (response.data.success) {
      const data = response.data.data
      services.value = Array.isArray(data) ? data : (data.data || [])
    }
  } catch (err) {
    console.error('Error loading services:', err)
    errorServices.value = err.friendlyMessage || 'Failed to load services.'
  } finally {
    loadingServices.value = false
  }
}

function loadAll() {
  heroSearch.value = getSearchQuery()
  loadDermatologists()
  loadProducts()
  loadServices()
}

// Watch for search query changes (when user searches from navbar)
watch(() => route.query.q, () => {
  loadAll()
})

onMounted(() => {
  loadAll()
})
</script>
