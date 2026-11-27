<template>
  <div class="pb-20 lg:pb-0">
    <!-- Loading State -->
    <div v-if="loading" class="flex items-center justify-center py-16">
      <div class="animate-spin rounded-full h-10 w-10 border-b-2 border-blue-600"></div>
    </div>

    <!-- Error State -->
    <div v-else-if="error" class="bg-red-50 border border-red-200 rounded-xl p-6 text-center">
      <p class="text-red-600">{{ error }}</p>
      <button @click="loadService" class="mt-4 text-blue-600 hover:underline">Try again</button>
    </div>

    <!-- Content -->
    <div v-else-if="service">
      <!-- Back Button -->
      <button @click="$router.back()" class="flex items-center text-gray-600 hover:text-gray-900 mb-6">
        <svg class="h-5 w-5 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 19l-7-7 7-7" />
        </svg>
        Back to Services
      </button>

      <div class="grid grid-cols-1 lg:grid-cols-3 gap-8">
        <!-- Main Content -->
        <div class="lg:col-span-2 space-y-6">
          <!-- Hero Image -->
          <div class="bg-white border border-gray-200 rounded-xl overflow-hidden">
            <div class="relative h-64 lg:h-80 bg-gray-100">
              <img
                v-if="service.image_url"
                :src="service.image_url"
                :alt="service.name"
                class="w-full h-full object-cover"
              />
              <div v-else class="w-full h-full flex items-center justify-center">
                <svg class="h-24 w-24 text-gray-300" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="1" d="M19.428 15.428a2 2 0 00-1.022-.547l-2.387-.477a6 6 0 00-3.86.517l-.318.158a6 6 0 01-3.86.517L6.05 15.21a2 2 0 00-1.806.547M8 4h8l-1 1v5.172a2 2 0 00.586 1.414l5 5c1.26 1.26.367 3.414-1.415 3.414H4.828c-1.782 0-2.674-2.154-1.414-3.414l5-5A2 2 0 009 10.172V5L8 4z" />
                </svg>
              </div>
              <span
                v-if="service.category"
                class="absolute top-4 left-4 px-3 py-1 bg-blue-600 text-white text-sm font-medium rounded-full"
              >
                {{ service.category }}
              </span>
            </div>
          </div>

          <!-- Service Info -->
          <div class="bg-white border border-gray-200 rounded-xl p-6">
            <h1 class="text-2xl lg:text-3xl font-bold text-gray-900 mb-1">{{ service.name }}</h1>
            <span v-if="service.is_featured" class="inline-flex items-center gap-1 text-xs text-amber-600 font-medium mb-2">
              <svg class="h-3.5 w-3.5 fill-current" viewBox="0 0 20 20"><path d="M10 15l-5.878 3.09 1.123-6.545L.489 6.91l6.572-.955L10 0l2.939 5.955 6.572.955-4.756 4.635 1.123 6.545z"/></svg>
              Featured Service
            </span>

            <div class="flex flex-wrap items-center gap-4 text-sm text-gray-500 mb-6">
              <div v-if="service.duration" class="flex items-center">
                <svg class="h-5 w-5 mr-1.5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8v4l3 3m6-3a9 9 0 11-18 0 9 9 0 0118 0z" />
                </svg>
                {{ service.duration }} minutes
              </div>
              <router-link v-if="service.clinic" :to="`/discover/clinics/${service.clinic.id}`" class="flex items-center text-blue-600 hover:text-blue-800 hover:underline transition-colors">
                <svg class="h-5 w-5 mr-1.5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17.657 16.657L13.414 20.9a1.998 1.998 0 01-2.827 0l-4.244-4.243a8 8 0 1111.314 0z" />
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 11a3 3 0 11-6 0 3 3 0 016 0z" />
                </svg>
                {{ service.clinic.name }}
              </router-link>
            </div>

            <div class="prose prose-gray max-w-none">
              <h2 class="text-lg font-semibold text-gray-900 mb-3">About this service</h2>
              <p class="text-gray-600 whitespace-pre-line">{{ service.description || 'No description available.' }}</p>
            </div>
          </div>

          <!-- What to Expect -->
          <div v-if="service.what_to_expect" class="bg-white border border-gray-200 rounded-xl p-6">
            <h2 class="text-lg font-semibold text-gray-900 mb-4">What to Expect</h2>
            <p class="text-gray-600 whitespace-pre-line">{{ service.what_to_expect }}</p>
          </div>

          <!-- Benefits -->
          <div v-if="service.benefits?.length" class="bg-white border border-gray-200 rounded-xl p-6">
            <h2 class="text-lg font-semibold text-gray-900 mb-4">Benefits</h2>
            <ul class="space-y-3">
              <li v-for="(benefit, index) in service.benefits" :key="index" class="flex items-start">
                <svg class="h-5 w-5 text-green-500 mt-0.5 mr-3 flex-shrink-0" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7" />
                </svg>
                <span class="text-gray-600">{{ benefit }}</span>
              </li>
            </ul>
          </div>

          <!-- Pre/Post Care -->
          <div v-if="service.pre_care || service.post_care" class="bg-white border border-gray-200 rounded-xl p-6">
            <div v-if="service.pre_care" class="mb-6">
              <h2 class="text-lg font-semibold text-gray-900 mb-3">Before Your Appointment</h2>
              <p class="text-gray-600 whitespace-pre-line">{{ service.pre_care }}</p>
            </div>
            <div v-if="service.post_care">
              <h2 class="text-lg font-semibold text-gray-900 mb-3">Aftercare Instructions</h2>
              <p class="text-gray-600 whitespace-pre-line">{{ service.post_care }}</p>
            </div>
          </div>
          <!-- Reviews Section -->
          <div class="bg-white border border-gray-200 rounded-xl p-6">
            <h2 class="text-lg font-semibold text-gray-900 mb-4">Patient Reviews ({{ reviewsMeta.total || reviews.length }})</h2>
            <div v-if="service.average_rating > 0" class="flex items-center gap-2 mb-4">
              <div class="flex gap-0.5">
                <svg v-for="s in 5" :key="s" class="h-5 w-5" :class="s <= Math.round(service.average_rating) ? 'text-yellow-400 fill-current' : 'text-gray-300'" viewBox="0 0 20 20"><path d="M10 15l-5.878 3.09 1.123-6.545L.489 6.91l6.572-.955L10 0l2.939 5.955 6.572.955-4.756 4.635 1.123 6.545z"/></svg>
              </div>
              <span class="font-semibold text-gray-900">{{ Number(service.average_rating).toFixed(1) }}</span>
              <span class="text-gray-500">({{ reviewsMeta.total }} reviews)</span>
            </div>
            <div v-if="reviews.length > 0" class="space-y-4">
              <div v-for="rev in reviews" :key="rev.id" class="border-b border-gray-100 pb-4 last:border-0 last:pb-0">
                <div class="flex items-center justify-between mb-1">
                  <div class="flex gap-0.5">
                    <svg v-for="s in 5" :key="s" class="h-4 w-4" :class="s <= rev.rating ? 'text-yellow-400' : 'text-gray-300'" fill="currentColor" viewBox="0 0 20 20"><path d="M10 15l-5.878 3.09 1.123-6.545L.489 6.91l6.572-.955L10 0l2.939 5.955 6.572.955-4.756 4.635 1.123 6.545z"/></svg>
                  </div>
                  <span class="text-xs text-gray-400">{{ formatReviewDate(rev.created_at) }}</span>
                </div>
                <p class="text-sm font-medium text-gray-700">{{ rev.patient_name }}</p>
                <p v-if="rev.review" class="text-sm text-gray-600 mt-1">{{ rev.review }}</p>
              </div>
            </div>
            <p v-else class="text-sm text-gray-400">No reviews yet. Be the first to review this service after your appointment!</p>
            <button v-if="reviewsMeta.last_page > reviewsMeta.current_page" @click="loadMoreReviews" class="w-full mt-4 text-sm text-blue-600 hover:text-blue-700 font-medium">
              Load more reviews
            </button>
          </div>
        </div>

        <!-- Booking Sidebar -->
        <div class="lg:col-span-1">
          <div class="bg-white border border-gray-200 rounded-xl p-6 sticky top-4">
            <div class="mb-6">
              <p class="text-sm text-gray-500">Service Price</p>
              <div v-if="service.discounted_price && service.discounted_price < service.price">
                <p class="text-lg text-gray-400 line-through">₱{{ formatPrice(service.price) }}</p>
                <p class="text-3xl font-bold text-green-600">₱{{ formatPrice(service.discounted_price) }}</p>
              </div>
              <p v-else class="text-3xl font-bold text-blue-600">₱{{ formatPrice(service.price) }}</p>
              <p v-if="service.duration" class="text-sm text-gray-500 mt-1">{{ service.duration }} minute session</p>
            </div>

            <!-- Select Date -->
            <div class="mb-4">
              <label class="block text-sm font-medium text-gray-700 mb-2">Select Date</label>
              <input
                v-model="selectedDate"
                type="date"
                :min="minDate"
                class="w-full px-4 py-2.5 border border-gray-300 rounded-xl focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
              />
            </div>

            <!-- Available Time Slots -->
            <div v-if="selectedDate" class="mb-6">
              <label class="block text-sm font-medium text-gray-700 mb-2">Available Time Slots</label>
              
              <div v-if="loadingSlots" class="text-center py-4">
                <div class="animate-spin rounded-full h-6 w-6 border-b-2 border-blue-600 mx-auto"></div>
              </div>
              
              <div v-else-if="availableSlots.length" class="grid grid-cols-2 gap-2">
                <button
                  v-for="slot in availableSlots"
                  :key="slot.start_time"
                  @click="selectedSlot = slot.start_time"
                  :disabled="!slot.is_available"
                  :class="[
                    'px-3 py-2 text-sm rounded-lg border transition-colors',
                    selectedSlot === slot.start_time
                      ? 'bg-blue-600 text-white border-blue-600'
                      : slot.is_available
                        ? 'bg-white text-gray-700 border-gray-300 hover:border-blue-500'
                        : 'bg-gray-100 text-gray-400 border-gray-200 cursor-not-allowed'
                  ]"
                >
                  {{ slot.formatted_start }}
                </button>
              </div>
              
              <p v-else class="text-gray-500 text-sm text-center py-4">{{ slotsMessage || 'No available slots for this date' }}</p>
            </div>

            <!-- Book Button -->
            <button
              @click="bookAppointment"
              :disabled="!selectedDate || !selectedSlot || booking"
              class="w-full flex items-center justify-center px-6 py-3 bg-blue-600 text-white font-semibold rounded-xl hover:bg-blue-700 transition-colors disabled:opacity-50 disabled:cursor-not-allowed"
            >
              <svg class="h-5 w-5 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M8 7V3m8 4V3m-9 8h10M5 21h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v12a2 2 0 002 2z" />
              </svg>
              {{ booking ? 'Booking...' : 'Book Appointment' }}
            </button>

            <!-- Clinic Info -->
            <div v-if="service.clinic" class="mt-6 pt-6 border-t border-gray-200">
              <h3 class="text-sm font-medium text-gray-900 mb-3">Clinic Location</h3>
              <div class="text-sm text-gray-600">
                <router-link :to="`/discover/clinics/${service.clinic.id}`" class="font-medium text-blue-600 hover:text-blue-700">{{ service.clinic.name }}</router-link>
                <p v-if="service.clinic.address">{{ service.clinic.address }}</p>
                <p v-if="service.clinic.phone" class="mt-2">📞 {{ service.clinic.phone }}</p>
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, computed, watch, onMounted } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import { serviceService } from '@/services'

const route = useRoute()
const router = useRouter()

const service = ref(null)
const loading = ref(true)
const reviews = ref([])
const reviewsMeta = ref({ current_page: 0, last_page: 1, total: 0 })
const error = ref(null)
const selectedDate = ref('')
const selectedSlot = ref('')
const availableSlots = ref([])
const slotsMessage = ref('')
const loadingSlots = ref(false)
const booking = ref(false)

const minDate = computed(() => {
  const today = new Date()
  return today.toISOString().split('T')[0]
})

function formatReviewDate(dateStr) {
  if (!dateStr) return ''
  return new Date(dateStr).toLocaleDateString('en-US', { month: 'short', day: 'numeric', year: 'numeric' })
}

async function loadReviews(page = 1) {
  try {
    const response = await serviceService.getServiceReviews(route.params.id, { page, per_page: 5 })
    if (response.success) {
      if (page === 1) {
        reviews.value = response.data || []
      } else {
        reviews.value.push(...(response.data || []))
      }
      if (response.meta) reviewsMeta.value = response.meta
    }
  } catch {}
}

function loadMoreReviews() {
  loadReviews(reviewsMeta.value.current_page + 1)
}

function formatPrice(price) {
  return Number(price || 0).toLocaleString('en-PH', { minimumFractionDigits: 2 })
}

async function loadService() {
  try {
    loading.value = true
    error.value = null
    const response = await serviceService.getService(route.params.id)
    if (response.success) {
      service.value = response.data
    } else {
      error.value = response.message || 'Failed to load service'
    }
  } catch (err) {
    error.value = err.message || 'Failed to load service'
  } finally {
    loading.value = false
  }
}

async function loadAvailableSlots() {
  if (!selectedDate.value) return
  
  try {
    loadingSlots.value = true
    selectedSlot.value = ''
    const response = await serviceService.getAvailableSlots(route.params.id, selectedDate.value)
    if (response.success) {
      availableSlots.value = response.data?.slots || []
      slotsMessage.value = response.data?.message || ''
    } else {
      availableSlots.value = []
    }
  } catch (err) {
    console.error('Failed to load slots:', err)
    availableSlots.value = []
  } finally {
    loadingSlots.value = false
  }
}

async function bookAppointment() {
  if (!selectedDate.value || !selectedSlot.value) return
  
  // Navigate to booking confirmation with service and slot info
  router.push({
    path: '/my-appointments/book',
    query: {
      service_id: service.value.id,
      date: selectedDate.value,
      time: selectedSlot.value
    }
  })
}

watch(selectedDate, () => {
  loadAvailableSlots()
})

onMounted(async () => {
  await loadService()
  loadReviews()
})
</script>
