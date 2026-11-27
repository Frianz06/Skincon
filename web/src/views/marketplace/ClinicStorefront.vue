<template>
  <div class="pb-20 lg:pb-0">
    <!-- Back Button -->
    <button @click="$router.back()" class="flex items-center text-gray-600 hover:text-gray-900 mb-6">
      <svg class="h-5 w-5 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 19l-7-7 7-7" />
      </svg>
      Back
    </button>

    <!-- Loading -->
    <div v-if="loading" class="flex items-center justify-center py-20">
      <div class="animate-spin rounded-full h-10 w-10 border-b-2 border-blue-600"></div>
    </div>

    <!-- Error -->
    <div v-else-if="error" class="text-center py-20">
      <p class="text-gray-500">{{ error }}</p>
    </div>

    <div v-else-if="clinic" class="max-w-6xl mx-auto">
      <!-- Clinic Header -->
      <div class="bg-white border border-gray-200 rounded-xl p-6 mb-6">
        <div class="flex flex-col sm:flex-row items-start gap-5">
          <!-- Logo -->
          <div class="h-20 w-20 rounded-xl bg-gradient-to-br from-blue-500 to-blue-600 flex items-center justify-center flex-shrink-0 overflow-hidden">
            <img v-if="clinic.logo_url" :src="clinic.logo_url" :alt="clinic.name" class="h-full w-full object-cover" />
            <span v-else class="text-white text-2xl font-bold">{{ getInitials(clinic.name) }}</span>
          </div>

          <!-- Info -->
          <div class="flex-1 min-w-0">
            <div class="flex items-center gap-2 flex-wrap">
              <h1 class="text-2xl font-bold text-gray-900">{{ clinic.name }}</h1>
              <svg v-if="clinic.is_premium" class="h-5 w-5 text-blue-500 flex-shrink-0" viewBox="0 0 20 20" fill="currentColor">
                <path fill-rule="evenodd" d="M10 18a8 8 0 100-16 8 8 0 000 16zm3.857-9.809a.75.75 0 00-1.214-.882l-3.483 4.79-1.88-1.88a.75.75 0 10-1.06 1.061l2.5 2.5a.75.75 0 001.137-.089l4-5.5z" clip-rule="evenodd" />
              </svg>
              <span v-if="clinic.verified_at" class="inline-flex items-center px-2 py-0.5 rounded-full text-xs font-medium bg-green-100 text-green-800">Verified</span>
            </div>

            <p v-if="clinic.description" class="text-gray-500 mt-1 line-clamp-2">{{ clinic.description }}</p>

            <div class="flex flex-wrap items-center gap-4 mt-3 text-sm text-gray-500">
              <button
                v-if="clinic.city"
                type="button"
                @click="showLocationModal = true"
                class="flex items-center gap-1 text-gray-500 hover:text-blue-600 hover:underline focus:outline-none focus:text-blue-600 transition-colors"
                :title="hasClinicCoords ? 'View location on map' : 'View location details'"
              >
                <svg class="h-4 w-4" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17.657 16.657L13.414 20.9a1.998 1.998 0 01-2.827 0l-4.244-4.243a8 8 0 1111.314 0z" /></svg>
                {{ clinic.city }}{{ clinic.province ? `, ${clinic.province}` : '' }}
              </button>
              <span v-if="clinic.phone_number" class="flex items-center gap-1">
                <svg class="h-4 w-4" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M3 5a2 2 0 012-2h3.28a1 1 0 01.948.684l1.498 4.493a1 1 0 01-.502 1.21l-2.257 1.13a11.042 11.042 0 005.516 5.516l1.13-2.257a1 1 0 011.21-.502l4.493 1.498a1 1 0 01.684.949V19a2 2 0 01-2 2h-1C9.716 21 3 14.284 3 6V5z" /></svg>
                {{ clinic.phone_number }}
              </span>
              <span v-if="clinic.email" class="flex items-center gap-1">
                <svg class="h-4 w-4" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M3 8l7.89 5.26a2 2 0 002.22 0L21 8M5 19h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v10a2 2 0 002 2z" /></svg>
                {{ clinic.email }}
              </span>
            </div>
          </div>

          <!-- Stats -->
          <div class="flex gap-6 sm:gap-8 text-center flex-shrink-0">
            <div>
              <p class="text-2xl font-bold text-gray-900">{{ stats.total_products }}</p>
              <p class="text-xs text-gray-500">Products</p>
            </div>
            <div>
              <p class="text-2xl font-bold text-gray-900">{{ stats.total_services }}</p>
              <p class="text-xs text-gray-500">Services</p>
            </div>
            <div>
              <p class="text-2xl font-bold text-gray-900">{{ stats.total_dermatologists }}</p>
              <p class="text-xs text-gray-500">Doctors</p>
            </div>
          </div>
        </div>
      </div>

      <!-- Tabs -->
      <div class="bg-white border border-gray-200 rounded-xl overflow-hidden">
        <div class="flex border-b border-gray-200">
          <button
            v-for="tab in tabs"
            :key="tab.key"
            @click="activeTab = tab.key"
            :class="activeTab === tab.key ? 'text-blue-600 border-blue-600' : 'text-gray-500 border-transparent hover:text-gray-700'"
            class="flex-1 px-4 py-3 text-sm font-medium border-b-2 transition-colors text-center"
          >
            {{ tab.label }} <span v-if="tab.count" class="text-xs opacity-70">({{ tab.count }})</span>
          </button>
        </div>

        <div class="p-6">
          <!-- Products Tab -->
          <div v-if="activeTab === 'products'">
            <div v-if="products.length === 0" class="text-center py-12">
              <p class="text-gray-400">No products available</p>
            </div>
            <div v-else class="grid grid-cols-2 sm:grid-cols-3 lg:grid-cols-4 gap-4">
              <router-link
                v-for="product in products"
                :key="product.id"
                :to="`${linkPrefix}/products/${product.id}`"
                class="bg-white border border-gray-200 rounded-xl overflow-hidden hover:shadow-md transition-shadow"
              >
                <div class="aspect-square bg-gray-100">
                  <img v-if="product.image_url" :src="product.image_url" :alt="product.name" class="w-full h-full object-cover" />
                  <div v-else class="w-full h-full flex items-center justify-center">
                    <svg class="h-12 w-12 text-gray-300" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="1" d="M4 16l4.586-4.586a2 2 0 012.828 0L16 16m-2-2l1.586-1.586a2 2 0 012.828 0L20 14m-6-6h.01M6 20h12a2 2 0 002-2V6a2 2 0 00-2-2H6a2 2 0 00-2 2v12a2 2 0 002 2z" /></svg>
                  </div>
                </div>
                <div class="p-3">
                  <span v-if="product.is_featured" class="inline-block px-2 py-0.5 bg-yellow-100 text-yellow-700 text-xs font-medium rounded-full mb-1">Featured</span>
                  <h3 class="font-medium text-gray-900 text-sm truncate">{{ product.name }}</h3>
                  <p v-if="product.brand" class="text-xs text-gray-400">{{ product.brand }}</p>
                  <div class="flex items-center justify-between mt-2">
                    <span v-if="product.discounted_price" class="flex flex-col">
                      <span class="text-xs text-gray-400 line-through">₱{{ formatPrice(product.price) }}</span>
                      <span class="font-bold text-green-600">₱{{ formatPrice(product.discounted_price) }}</span>
                    </span>
                    <span v-else class="font-bold text-blue-600">₱{{ formatPrice(product.price) }}</span>
                  </div>
                </div>
              </router-link>
            </div>
          </div>

          <!-- Services Tab -->
          <div v-if="activeTab === 'services'">
            <div v-if="services.length === 0" class="text-center py-12">
              <p class="text-gray-400">No services available</p>
            </div>
            <div v-else class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-4">
              <router-link
                v-for="service in services"
                :key="service.id"
                :to="`${linkPrefix}/services/${service.id}`"
                class="bg-white border border-gray-200 rounded-xl overflow-hidden hover:shadow-md transition-shadow"
              >
                <div class="aspect-video bg-gray-100 relative">
                  <img v-if="service.image_url" :src="service.image_url" :alt="service.name" class="w-full h-full object-cover" />
                  <div v-else class="w-full h-full flex items-center justify-center">
                    <svg class="h-10 w-10 text-gray-300" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="1" d="M19.428 15.428a2 2 0 00-1.022-.547l-2.387-.477a6 6 0 00-3.86.517l-.318.158a6 6 0 01-3.86.517L6.05 15.21a2 2 0 00-1.806.547M8 4h8l-1 1v5.172a2 2 0 00.586 1.414l5 5c1.26 1.26.367 3.414-1.415 3.414H4.828c-1.782 0-2.674-2.154-1.414-3.414l5-5A2 2 0 009 10.172V5L8 4z" /></svg>
                  </div>
                  <span v-if="service.category" class="absolute top-2 left-2 px-2 py-0.5 bg-blue-600 text-white text-xs font-medium rounded-full">{{ service.category }}</span>
                </div>
                <div class="p-4">
                  <div class="flex items-center gap-2 mb-1">
                    <h3 class="font-semibold text-gray-900 truncate">{{ service.name }}</h3>
                    <span v-if="service.is_featured" class="text-xs text-amber-600 font-medium flex items-center gap-0.5">
                      <svg class="h-3 w-3 fill-current" viewBox="0 0 20 20"><path d="M10 15l-5.878 3.09 1.123-6.545L.489 6.91l6.572-.955L10 0l2.939 5.955 6.572.955-4.756 4.635 1.123 6.545z"/></svg>
                      Featured
                    </span>
                  </div>
                  <p v-if="service.description" class="text-sm text-gray-500 line-clamp-2 mb-2">{{ service.description }}</p>
                  <div class="flex items-center justify-between">
                    <span class="font-bold text-blue-600">₱{{ formatPrice(service.price) }}</span>
                    <span v-if="service.duration_minutes" class="text-xs text-gray-400">{{ service.duration_minutes }} min</span>
                  </div>
                </div>
              </router-link>
            </div>
          </div>

          <!-- Dermatologists Tab -->
          <div v-if="activeTab === 'dermatologists'">
            <div v-if="dermatologists.length === 0" class="text-center py-12">
              <p class="text-gray-400">No dermatologists available</p>
            </div>
            <div v-else class="grid grid-cols-1 sm:grid-cols-2 gap-4">
              <router-link
                v-for="derm in dermatologists"
                :key="derm.id"
                :to="`${linkPrefix}/dermatologists/${derm.id}`"
                class="flex items-center gap-4 p-4 bg-white border border-gray-200 rounded-xl hover:shadow-md transition-shadow"
              >
                <div class="h-14 w-14 rounded-full bg-gradient-to-br from-blue-500 to-blue-600 flex items-center justify-center flex-shrink-0 overflow-hidden">
                  <img v-if="derm.profile_picture" :src="derm.profile_picture" :alt="derm.name" class="h-full w-full object-cover" />
                  <span v-else class="text-white font-bold text-lg">{{ getInitials(derm.name) }}</span>
                </div>
                <div class="flex-1 min-w-0">
                  <h3 class="font-semibold text-gray-900">Dr. {{ derm.name }}</h3>
                  <p class="text-sm text-gray-500 truncate">{{ formatSpecialties(derm.specialties) }}</p>
                  <div class="flex items-center gap-3 mt-1">
                    <span class="flex items-center text-sm">
                      <svg class="h-4 w-4 text-yellow-400 fill-current mr-0.5" viewBox="0 0 20 20"><path d="M10 15l-5.878 3.09 1.123-6.545L.489 6.91l6.572-.955L10 0l2.939 5.955 6.572.955-4.756 4.635 1.123 6.545z"/></svg>
                      {{ derm.average_rating > 0 ? derm.average_rating.toFixed(1) : 'New' }}
                    </span>
                    <span class="text-xs text-gray-400">{{ derm.total_reviews }} reviews</span>
                  </div>
                </div>
                <div class="text-right flex-shrink-0">
                  <p class="text-xs text-gray-400">Consultation</p>
                  <p class="font-bold text-blue-600">₱{{ formatPrice(derm.consultation_fee) }}</p>
                </div>
              </router-link>
            </div>
          </div>

          <!-- About Tab -->
          <div v-if="activeTab === 'about'" class="space-y-6">
            <div v-if="clinic.description">
              <h3 class="font-semibold text-gray-900 mb-2">About</h3>
              <p class="text-gray-600 whitespace-pre-line">{{ clinic.description }}</p>
            </div>

            <div v-if="clinic.address || hasClinicCoords">
              <div class="flex items-center justify-between mb-2">
                <h3 class="font-semibold text-gray-900">Location</h3>
                <button
                  v-if="hasClinicCoords && !showMap"
                  @click="showMap = true"
                  type="button"
                  class="inline-flex items-center gap-1.5 px-3 py-1.5 bg-blue-50 text-blue-700 text-xs font-medium rounded-lg hover:bg-blue-100"
                >
                  <svg class="h-4 w-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17.657 16.657L13.414 20.9a1.998 1.998 0 01-2.827 0l-4.244-4.243a8 8 0 1111.314 0z" />
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 11a3 3 0 11-6 0 3 3 0 016 0z" />
                  </svg>
                  View Location
                </button>
              </div>
              <p v-if="clinic.address" class="text-gray-600">{{ clinic.address }}</p>
              <p v-if="clinic.city || clinic.province || clinic.postal_code" class="text-gray-500 text-sm">
                {{ clinic.city }}{{ clinic.province ? `, ${clinic.province}` : '' }} {{ clinic.postal_code || '' }}
              </p>
              <div v-if="showMap" class="mt-4">
                <LocationDisplay :latitude="clinic.latitude" :longitude="clinic.longitude" />
              </div>
            </div>

            <div v-if="clinic.operating_hours">
              <h3 class="font-semibold text-gray-900 mb-2">Operating Hours</h3>
              <div class="space-y-1">
                <div v-for="(hours, day) in clinic.operating_hours" :key="day" class="flex justify-between text-sm">
                  <span class="text-gray-600 capitalize">{{ day }}</span>
                  <span class="text-gray-900 font-medium">{{ hours.open && hours.close ? `${hours.open} - ${hours.close}` : (typeof hours === 'string' ? hours : 'Closed') }}</span>
                </div>
              </div>
            </div>

            <div v-if="clinic.email || clinic.phone_number">
              <h3 class="font-semibold text-gray-900 mb-2">Contact</h3>
              <div class="space-y-2 text-sm">
                <p v-if="clinic.email" class="text-gray-600">
                  <span class="font-medium text-gray-700">Email:</span> {{ clinic.email }}
                </p>
                <p v-if="clinic.phone_number" class="text-gray-600">
                  <span class="font-medium text-gray-700">Phone:</span> {{ clinic.phone_number }}
                </p>
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>

    <!-- Location Modal (triggered from header address) -->
    <div
      v-if="showLocationModal && clinic"
      class="fixed inset-0 z-50 overflow-y-auto"
      role="dialog"
      aria-modal="true"
      aria-labelledby="location-modal-title"
      @keydown.esc="showLocationModal = false"
    >
      <div class="fixed inset-0 bg-black/50 backdrop-blur-sm" @click="showLocationModal = false"></div>
      <div class="relative min-h-screen flex items-center justify-center p-4">
        <div class="relative bg-white rounded-2xl shadow-xl w-full max-w-2xl overflow-hidden">
          <!-- Header -->
          <div class="flex items-center justify-between px-6 py-4 border-b border-gray-200">
            <h3 id="location-modal-title" class="text-lg font-semibold text-gray-900">Location</h3>
            <button
              type="button"
              @click="showLocationModal = false"
              class="text-gray-400 hover:text-gray-600 rounded-lg p-1 focus:outline-none focus:ring-2 focus:ring-blue-500"
              aria-label="Close"
            >
              <svg class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12" />
              </svg>
            </button>
          </div>
          <!-- Body -->
          <div class="px-6 py-5 space-y-4">
            <div>
              <p v-if="clinic.address" class="text-gray-900 font-medium">{{ clinic.address }}</p>
              <p v-if="clinic.city || clinic.province || clinic.postal_code" class="text-gray-500 text-sm mt-1">
                {{ clinic.city }}{{ clinic.province ? `, ${clinic.province}` : '' }} {{ clinic.postal_code || '' }}
              </p>
            </div>
            <LocationDisplay :latitude="clinic.latitude" :longitude="clinic.longitude" />
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, computed, onMounted } from 'vue'
import { useRoute } from 'vue-router'
import api from '@/services/api'
import LocationDisplay from '@/components/map/LocationDisplay.vue'

const route = useRoute()
const showMap = ref(false)
const showLocationModal = ref(false)

// Detect if we're on the public /marketplace/ route or the authenticated /discover/ route
const isPublicRoute = computed(() => route.path.startsWith('/marketplace'))
const linkPrefix = computed(() => isPublicRoute.value ? '/marketplace' : '/discover')

const clinic = ref(null)
const products = ref([])
const services = ref([])
const dermatologists = ref([])
const stats = ref({ total_products: 0, total_services: 0, total_dermatologists: 0 })
const loading = ref(true)
const error = ref(null)
const activeTab = ref('products')

const hasClinicCoords = computed(
  () => clinic.value && clinic.value.latitude != null && clinic.value.longitude != null
)

const tabs = computed(() => [
  { key: 'products', label: 'Products', count: stats.value.total_products },
  { key: 'services', label: 'Services', count: stats.value.total_services },
  { key: 'dermatologists', label: 'Dermatologists', count: stats.value.total_dermatologists },
  { key: 'about', label: 'About', count: null },
])

function getInitials(name) {
  return name?.split(' ').map(n => n[0]).join('').toUpperCase().slice(0, 2) || '?'
}

function formatPrice(price) {
  return Number(price || 0).toLocaleString('en-PH', { minimumFractionDigits: 2 })
}

function formatSpecialties(specialties) {
  if (!specialties) return 'Dermatologist'
  if (Array.isArray(specialties)) return specialties.join(', ')
  try { return JSON.parse(specialties).join(', ') } catch { return specialties }
}

async function loadStorefront() {
  try {
    loading.value = true
    const apiPath = isPublicRoute.value
      ? `/public/clinics/${route.params.clinicId}/storefront`
      : `/clinics/${route.params.clinicId}/storefront`
    const response = await api.get(apiPath)
    if (response.data.success) {
      const data = response.data.data
      clinic.value = data.clinic
      products.value = data.products || []
      services.value = data.services || []
      dermatologists.value = data.dermatologists || []
      stats.value = data.stats || {}

      // Default to first non-empty tab
      if (products.value.length > 0) activeTab.value = 'products'
      else if (services.value.length > 0) activeTab.value = 'services'
      else if (dermatologists.value.length > 0) activeTab.value = 'dermatologists'
      else activeTab.value = 'about'
    }
  } catch (err) {
    error.value = err.response?.data?.message || 'Failed to load clinic'
  } finally {
    loading.value = false
  }
}

onMounted(loadStorefront)
</script>
