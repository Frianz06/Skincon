<template>
  <div class="pb-20 lg:pb-0">
    <!-- Hero Section -->
    <div class="bg-gradient-to-r from-blue-600 to-blue-700 rounded-xl lg:rounded-2xl p-6 lg:p-8 mb-8 text-white">
      <h1 class="text-2xl lg:text-3xl font-bold mb-2">Welcome to DermaApp</h1>
      <p class="text-blue-100 text-sm lg:text-base mb-4">Find expert dermatologists, browse products, and book services for your skin health.</p>
      <div class="flex flex-wrap gap-3">
        <router-link 
          to="/discover/dermatologists" 
          class="inline-flex items-center px-4 py-2 bg-white text-blue-600 font-medium rounded-lg hover:bg-blue-50 transition-colors text-sm"
        >
          <svg class="h-4 w-4 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17 20h5v-2a3 3 0 00-5.356-1.857M17 20H7m10 0v-2c0-.656-.126-1.283-.356-1.857M7 20H2v-2a3 3 0 015.356-1.857M7 20v-2c0-.656.126-1.283.356-1.857m0 0a5.002 5.002 0 019.288 0M15 7a3 3 0 11-6 0 3 3 0 016 0z" />
          </svg>
          Find Dermatologists
        </router-link>
        <!-- <router-link 
          to="/my-consultations/create" 
          class="inline-flex items-center px-4 py-2 bg-blue-500 text-white font-medium rounded-lg hover:bg-blue-400 transition-colors text-sm"
        >
          <svg class="h-4 w-4 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 4v16m8-8H4" />
          </svg>
          Start Consultation
        </router-link> -->
      </div>
    </div>

    <!-- DSS: Complete Profile Prompt (when no medical info set) -->
    <section v-if="!hasMedicalProfile" class="mb-8">
      <div class="bg-gradient-to-r from-purple-50 to-blue-50 border border-purple-200 rounded-xl p-5">
        <div class="flex items-start gap-4">
          <div class="h-10 w-10 rounded-full bg-purple-100 flex items-center justify-center flex-shrink-0">
            <svg class="h-5 w-5 text-purple-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9.663 17h4.673M12 3v1m6.364 1.636l-.707.707M21 12h-1M4 12H3m3.343-5.657l-.707-.707m2.828 9.9a5 5 0 117.072 0l-.548.547A3.374 3.374 0 0014 18.469V19a2 2 0 11-4 0v-.531c0-.895-.356-1.754-.988-2.386l-.548-.547z" />
            </svg>
          </div>
          <div class="flex-1">
            <h3 class="font-semibold text-gray-900">Get Personalized Recommendations</h3>
            <p class="text-sm text-gray-600 mt-1">Complete your medical profile so we can recommend products and services tailored to your skin type and needs.</p>
            <router-link to="/profile" class="inline-flex items-center mt-3 px-4 py-2 bg-purple-600 text-white text-sm font-medium rounded-lg hover:bg-purple-700 transition-colors">
              Complete Profile
              <svg class="h-4 w-4 ml-1" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5l7 7-7 7" />
              </svg>
            </router-link>
          </div>
        </div>
      </div>
    </section>

    <!-- DSS: Recommended for You (only shown when medical profile is set) -->
    <section v-else-if="dssProducts.length > 0 || dssServices.length > 0" class="mb-8">
      <div class="flex items-center mb-4">
        <svg class="h-5 w-5 text-purple-600 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9.663 17h4.673M12 3v1m6.364 1.636l-.707.707M21 12h-1M4 12H3m3.343-5.657l-.707-.707m2.828 9.9a5 5 0 117.072 0l-.548.547A3.374 3.374 0 0014 18.469V19a2 2 0 11-4 0v-.531c0-.895-.356-1.754-.988-2.386l-.548-.547z" />
        </svg>
        <h2 class="text-lg lg:text-xl font-bold text-gray-900">Recommended for You</h2>
      </div>

      <!-- DSS Products -->
      <div v-if="dssProducts.length > 0" class="mb-4">
        <p class="text-sm text-gray-500 mb-3">Based on your skin profile</p>
        <div class="grid grid-cols-2 sm:grid-cols-3 lg:grid-cols-4 gap-4">
          <router-link v-for="item in dssProducts.slice(0, 4)" :key="'dss-p-' + item.id" :to="`/discover/products/${item.id}`" class="bg-white border border-purple-100 rounded-xl overflow-hidden hover:shadow-md transition-shadow">
            <div class="aspect-square bg-gray-100">
              <img v-if="item.image_url" :src="item.image_url" :alt="item.name" class="w-full h-full object-cover" />
            </div>
            <div class="p-3">
              <h3 class="font-medium text-gray-900 text-sm truncate">{{ item.name }}</h3>
              <p v-if="item.reasons?.length" class="text-xs text-purple-600 truncate">{{ item.reasons[0] }}</p>
              <p v-if="item.warnings?.length" class="text-xs text-red-500 truncate">{{ item.warnings[0] }}</p>
              <p class="font-semibold text-blue-600 mt-1">₱{{ formatPrice(item.price) }}</p>
            </div>
          </router-link>
        </div>
      </div>

      <!-- DSS Services -->
      <div v-if="dssServices.length > 0">
        <p class="text-sm text-gray-500 mb-3">Recommended services</p>
        <div class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-4">
          <router-link v-for="item in dssServices.slice(0, 3)" :key="'dss-s-' + item.id" :to="`/discover/services/${item.id}`" class="bg-white border border-purple-100 rounded-xl p-4 hover:shadow-md transition-shadow">
            <h3 class="font-semibold text-gray-900 truncate">{{ item.name }}</h3>
            <p v-if="item.reasons?.length" class="text-xs text-purple-600 mt-1">{{ item.reasons[0] }}</p>
            <p v-if="item.warnings?.length" class="text-xs text-red-500 mt-1">{{ item.warnings[0] }}</p>
            <div class="flex items-center justify-between mt-2">
              <span class="font-semibold text-blue-600">₱{{ formatPrice(item.price) }}</span>
              <span v-if="item.clinic?.name" @click.prevent.stop="$router.push(`/discover/clinics/${item.clinic.id}`)" class="text-xs text-gray-400 flex items-center gap-0.5 hover:text-blue-600 cursor-pointer transition-colors">{{ item.clinic.name }}<svg v-if="item.is_premium" class="h-3 w-3 text-blue-500" viewBox="0 0 20 20" fill="currentColor"><path fill-rule="evenodd" d="M10 18a8 8 0 100-16 8 8 0 000 16zm3.857-9.809a.75.75 0 00-1.214-.882l-3.483 4.79-1.88-1.88a.75.75 0 10-1.06 1.061l2.5 2.5a.75.75 0 001.137-.089l4-5.5z" clip-rule="evenodd" /></svg></span>
            </div>
          </router-link>
        </div>
      </div>
    </section>

    <!-- Featured Dermatologists -->
    <section class="mb-8">
      <div class="flex items-center justify-between mb-4">
        <div class="flex items-center">
          <svg class="h-5 w-5 text-blue-600 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M16 7a4 4 0 11-8 0 4 4 0 018 0zM12 14a7 7 0 00-7 7h14a7 7 0 00-7-7z" />
          </svg>
          <h2 class="text-lg lg:text-xl font-bold text-gray-900">Top Dermatologists</h2>
        </div>
        <router-link to="/discover/dermatologists" class="text-sm font-medium text-blue-600 hover:text-blue-700">
          See all →
        </router-link>
      </div>

      <div v-if="loadingDermatologists" class="flex items-center justify-center py-12">
        <div class="animate-spin rounded-full h-8 w-8 border-b-2 border-blue-600"></div>
      </div>

      <div v-else class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-4">
        <router-link 
          v-for="derm in dermatologists" 
          :key="derm.id" 
          :to="`/discover/dermatologists/${derm.id}`"
          class="bg-white border border-gray-200 rounded-xl p-4 hover:shadow-md transition-shadow"
        >
          <div class="flex items-start space-x-4">
            <div class="h-14 w-14 rounded-full bg-gradient-to-br from-blue-500 to-blue-600 flex items-center justify-center flex-shrink-0">
              <span class="text-white font-semibold text-lg">{{ getInitials(derm.name) }}</span>
            </div>
            <div class="flex-1 min-w-0">
              <div class="flex items-center gap-1.5">
                <h3 class="font-semibold text-gray-900 truncate">{{ derm.name.startsWith('Dr.') ? derm.name : 'Dr. ' + derm.name }}</h3>
                <svg v-if="derm.is_verified" class="h-4 w-4 text-blue-500 flex-shrink-0" fill="currentColor" viewBox="0 0 20 20">
                  <path fill-rule="evenodd" d="M6.267 3.455a3.066 3.066 0 001.745-.723 3.066 3.066 0 013.976 0 3.066 3.066 0 001.745.723 3.066 3.066 0 012.812 2.812c.051.643.304 1.254.723 1.745a3.066 3.066 0 010 3.976 3.066 3.066 0 00-.723 1.745 3.066 3.066 0 01-2.812 2.812 3.066 3.066 0 00-1.745.723 3.066 3.066 0 01-3.976 0 3.066 3.066 0 00-1.745-.723 3.066 3.066 0 01-2.812-2.812 3.066 3.066 0 00-.723-1.745 3.066 3.066 0 010-3.976 3.066 3.066 0 00.723-1.745 3.066 3.066 0 012.812-2.812zm7.44 5.252a1 1 0 00-1.414-1.414L9 10.586 7.707 9.293a1 1 0 00-1.414 1.414l2 2a1 1 0 001.414 0l4-4z" clip-rule="evenodd" />
                </svg>
              </div>
              <p class="text-sm text-gray-500 truncate">{{ formatSpecialties(derm.specialties) }}</p>
              <p v-if="derm.clinic?.name" @click.prevent.stop="$router.push(`/discover/clinics/${derm.clinic.id}`)" class="text-xs text-gray-400 truncate flex items-center gap-0.5 hover:text-blue-600 cursor-pointer transition-colors">{{ derm.clinic.name }}<svg v-if="derm.is_premium" class="h-3 w-3 text-blue-500 flex-shrink-0" viewBox="0 0 20 20" fill="currentColor"><path fill-rule="evenodd" d="M10 18a8 8 0 100-16 8 8 0 000 16zm3.857-9.809a.75.75 0 00-1.214-.882l-3.483 4.79-1.88-1.88a.75.75 0 10-1.06 1.061l2.5 2.5a.75.75 0 001.137-.089l4-5.5z" clip-rule="evenodd" /></svg></p>
              <div class="flex items-center mt-1">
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
          <div class="mt-3 flex items-center justify-between">
            <span class="text-sm font-medium text-blue-600">₱{{ formatPrice(derm.consultation_fee) }}</span>
            <span class="text-xs text-gray-500">per consultation</span>
          </div>
        </router-link>
      </div>
    </section>

    <!-- Products Section -->
    <section class="mb-8">
      <div class="flex items-center justify-between mb-4">
        <div class="flex items-center">
          <svg class="h-5 w-5 text-blue-600 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M16 11V7a4 4 0 00-8 0v4M5 9h14l1 12H4L5 9z" />
          </svg>
          <h2 class="text-lg lg:text-xl font-bold text-gray-900">Products</h2>
        </div>
        <router-link to="/discover/products" class="text-sm font-medium text-blue-600 hover:text-blue-700">
          See all →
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
          :to="`/discover/products/${product.id}`"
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
            <p v-if="product.clinic?.name" @click.prevent.stop="$router.push(`/discover/clinics/${product.clinic.id}`)" class="text-xs text-gray-500 truncate mb-2 flex items-center gap-0.5 hover:text-blue-600 cursor-pointer transition-colors">{{ product.clinic.name }}<svg v-if="product.is_premium" class="h-3 w-3 text-blue-500 flex-shrink-0" viewBox="0 0 20 20" fill="currentColor"><path fill-rule="evenodd" d="M10 18a8 8 0 100-16 8 8 0 000 16zm3.857-9.809a.75.75 0 00-1.214-.882l-3.483 4.79-1.88-1.88a.75.75 0 10-1.06 1.061l2.5 2.5a.75.75 0 001.137-.089l4-5.5z" clip-rule="evenodd" /></svg></p>
            <p class="font-semibold text-blue-600">₱{{ formatPrice(product.price) }}</p>
          </div>
        </router-link>
      </div>
    </section>

    <!-- Services Section -->
    <section class="mb-8">
      <div class="flex items-center justify-between mb-4">
        <div class="flex items-center">
          <svg class="h-5 w-5 text-blue-600 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 11H5m14 0a2 2 0 012 2v6a2 2 0 01-2 2H5a2 2 0 01-2-2v-6a2 2 0 012-2m14 0V9a2 2 0 00-2-2M5 11V9a2 2 0 012-2m0 0V5a2 2 0 012-2h6a2 2 0 012 2v2M7 7h10" />
          </svg>
          <h2 class="text-lg lg:text-xl font-bold text-gray-900">Services</h2>
        </div>
        <router-link to="/discover/services" class="text-sm font-medium text-blue-600 hover:text-blue-700">
          See all →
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
          :to="`/discover/services/${service.id}`"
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
            <p v-if="service.clinic?.name" @click.prevent.stop="$router.push(`/discover/clinics/${service.clinic.id}`)" class="text-sm text-gray-500 truncate mb-2 flex items-center gap-0.5 hover:text-blue-600 cursor-pointer transition-colors">{{ service.clinic.name }}<svg v-if="service.is_premium" class="h-3 w-3 text-blue-500 flex-shrink-0" viewBox="0 0 20 20" fill="currentColor"><path fill-rule="evenodd" d="M10 18a8 8 0 100-16 8 8 0 000 16zm3.857-9.809a.75.75 0 00-1.214-.882l-3.483 4.79-1.88-1.88a.75.75 0 10-1.06 1.061l2.5 2.5a.75.75 0 001.137-.089l4-5.5z" clip-rule="evenodd" /></svg></p>
            <div class="flex items-center justify-between">
              <span class="font-semibold text-blue-600">₱{{ formatPrice(service.price) }}</span>
              <span class="text-xs text-gray-500">{{ service.duration_minutes }} mins</span>
            </div>
          </div>
        </router-link>
      </div>
    </section>
  </div>
</template>

<script setup>
import { ref, computed, onMounted } from 'vue'
import { dermatologistService } from '@/services/dermatologist'
import { productService, serviceService } from '@/services'
import { dssService } from '@/services/dss'
import { useAuthStore } from '@/stores/auth'

const authStore = useAuthStore()

const hasMedicalProfile = computed(() => {
  const p = authStore.user?.patient || authStore.user?.patient_profile
  if (!p) return false
  return !!(p.skin_type || p.allergies || p.medical_conditions)
})

const dermatologists = ref([])
const products = ref([])
const services = ref([])
const dssProducts = ref([])
const dssServices = ref([])

const loadingDermatologists = ref(true)
const loadingProducts = ref(true)
const loadingServices = ref(true)
const errorProducts = ref(null)
const errorServices = ref(null)

function getInitials(name) {
  return name?.split(' ').map(n => n[0]).join('').toUpperCase().slice(0, 2) || 'DR'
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
  return Number(price || 0).toLocaleString('en-PH', { minimumFractionDigits: 2 })
}

async function loadDermatologists() {
  try {
    loadingDermatologists.value = true
    const response = await dermatologistService.getDermatologists({ per_page: 6, sort: 'rating' })
    if (response.success) {
      dermatologists.value = response.data || []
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
    const response = await productService.getProducts({ per_page: 8, is_active: true })
    if (response.success) {
      products.value = response.data || []
    }
  } catch (err) {
    console.error('Error loading products:', err)
    errorProducts.value = err.friendlyMessage || err.response?.data?.message || 'Failed to load products.'
  } finally {
    loadingProducts.value = false
  }
}

async function loadServices() {
  try {
    loadingServices.value = true
    errorServices.value = null
    const response = await serviceService.getServices({ per_page: 6, is_active: true })
    if (response.success) {
      services.value = response.data || []
    }
  } catch (err) {
    console.error('Error loading services:', err)
    errorServices.value = err.friendlyMessage || err.response?.data?.message || 'Failed to load services.'
  } finally {
    loadingServices.value = false
  }
}

async function loadDssRecommendations() {
  if (!hasMedicalProfile.value) return
  try {
    const response = await dssService.getRecommendations({ type: 'all', limit: 8 })
    if (response.success) {
      dssProducts.value = response.data.products || []
      dssServices.value = response.data.services || []
    }
  } catch {
    // DSS is optional — don't block the page
  }
}

onMounted(() => {
  loadDermatologists()
  loadProducts()
  loadServices()
  loadDssRecommendations()
})
</script>
