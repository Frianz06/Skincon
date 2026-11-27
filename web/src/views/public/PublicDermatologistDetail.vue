<template>
  <div>
    <!-- Loading State -->
    <div v-if="loading" class="flex items-center justify-center py-16">
      <div class="animate-spin rounded-full h-10 w-10 border-b-2 border-blue-600"></div>
    </div>

    <!-- Error State -->
    <div v-else-if="error" class="bg-red-50 border border-red-200 rounded-xl p-6 text-center">
      <p class="text-red-600">{{ error }}</p>
      <button @click="loadDermatologist" class="mt-4 text-blue-600 hover:underline">Try again</button>
    </div>

    <!-- Content -->
    <div v-else-if="dermatologist">
      <!-- Back Button -->
      <button @click="$router.back()" class="flex items-center text-gray-600 hover:text-gray-900 mb-6">
        <svg class="h-5 w-5 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 19l-7-7 7-7" />
        </svg>
        Back
      </button>

      <div class="grid grid-cols-1 lg:grid-cols-3 gap-8">
        <!-- Main Info -->
        <div class="lg:col-span-2 space-y-6">
          <!-- Profile Card -->
          <div class="bg-white border border-gray-200 rounded-xl p-6">
            <div class="flex flex-col sm:flex-row items-start gap-6">
              <div class="h-24 w-24 rounded-full bg-gradient-to-br from-blue-500 to-blue-600 flex items-center justify-center flex-shrink-0 overflow-hidden">
                <img v-if="dermatologist.profile_picture" :src="dermatologist.profile_picture" :alt="dermatologist.name" class="h-full w-full object-cover" />
                <span v-else class="text-white font-bold text-3xl">{{ getInitials(dermatologist.name) }}</span>
              </div>
              <div class="flex-1">
                <div class="flex items-center gap-2 flex-wrap">
                  <h1 class="text-2xl lg:text-3xl font-bold text-gray-900">{{ formatDoctorName(dermatologist.name) }}</h1>
                  <span v-if="dermatologist.is_verified" class="inline-flex items-center gap-1 px-2 py-0.5 bg-blue-50 text-blue-700 text-xs font-medium rounded-full">
                    <svg class="h-3.5 w-3.5" fill="currentColor" viewBox="0 0 20 20">
                      <path fill-rule="evenodd" d="M6.267 3.455a3.066 3.066 0 001.745-.723 3.066 3.066 0 013.976 0 3.066 3.066 0 001.745.723 3.066 3.066 0 012.812 2.812c.051.643.304 1.254.723 1.745a3.066 3.066 0 010 3.976 3.066 3.066 0 00-.723 1.745 3.066 3.066 0 01-2.812 2.812 3.066 3.066 0 00-1.745.723 3.066 3.066 0 01-3.976 0 3.066 3.066 0 00-1.745-.723 3.066 3.066 0 01-2.812-2.812 3.066 3.066 0 00-.723-1.745 3.066 3.066 0 010-3.976 3.066 3.066 0 00.723-1.745 3.066 3.066 0 012.812-2.812zm7.44 5.252a1 1 0 00-1.414-1.414L9 10.586 7.707 9.293a1 1 0 00-1.414 1.414l2 2a1 1 0 001.414 0l4-4z" clip-rule="evenodd" />
                    </svg>
                    Verified
                  </span>
                </div>
                <p class="text-gray-500 mt-1">{{ toArray(dermatologist.specialties).join(', ') || 'Dermatologist' }}</p>

                <div class="flex flex-wrap items-center gap-4 mt-4">
                  <div class="flex items-center">
                    <svg class="h-5 w-5 text-yellow-400 fill-current" viewBox="0 0 20 20">
                      <path d="M10 15l-5.878 3.09 1.123-6.545L.489 6.91l6.572-.955L10 0l2.939 5.955 6.572.955-4.756 4.635 1.123 6.545z"/>
                    </svg>
                    <span class="ml-1 font-semibold text-gray-900">{{ dermatologist.average_rating > 0 ? dermatologist.average_rating.toFixed(1) : 'New' }}</span>
                    <span v-if="dermatologist.total_reviews > 0" class="text-gray-500 ml-1">({{ dermatologist.total_reviews }} reviews)</span>
                    <span v-else class="text-gray-500 ml-1">No reviews yet</span>
                  </div>
                </div>

                <router-link v-if="dermatologist.clinic" :to="`/marketplace/clinics/${dermatologist.clinic.id}`" class="mt-4 flex items-center text-blue-600 hover:text-blue-800 hover:underline transition-colors">
                  <svg class="h-5 w-5 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 21V5a2 2 0 00-2-2H7a2 2 0 00-2 2v16m14 0h2m-2 0h-5m-9 0H3m2 0h5M9 7h1m-1 4h1m4-4h1m-1 4h1m-5 10v-5a1 1 0 011-1h2a1 1 0 011 1v5m-4 0h4" />
                  </svg>
                  {{ dermatologist.clinic.name }}
                </router-link>
              </div>
            </div>
          </div>

          <!-- About Section -->
          <div v-if="dermatologist.bio" class="bg-white border border-gray-200 rounded-xl p-6">
            <h2 class="text-lg font-semibold text-gray-900 mb-4">About</h2>
            <p class="text-gray-600 whitespace-pre-line">{{ dermatologist.bio }}</p>
          </div>

          <!-- Education & Experience -->
          <div v-if="hasEducation || dermatologist.experience" class="bg-white border border-gray-200 rounded-xl p-6">
            <h2 class="text-lg font-semibold text-gray-900 mb-4">Qualifications</h2>

            <div v-if="hasEducation" class="mb-4">
              <h3 class="text-sm font-medium text-gray-500 mb-2">Education</h3>
              <p v-if="Array.isArray(dermatologist.education)" class="text-gray-700">
                <span v-for="(edu, i) in dermatologist.education" :key="i">
                  {{ typeof edu === 'object' ? `${edu.degree} - ${edu.institution || edu.school}${edu.year ? ` (${edu.year})` : ''}` : edu }}<br v-if="i < dermatologist.education.length - 1" />
                </span>
              </p>
              <p v-else class="text-gray-700">{{ dermatologist.education }}</p>
            </div>

            <div v-if="dermatologist.experience">
              <h3 class="text-sm font-medium text-gray-500 mb-2">Experience</h3>
              <p class="text-gray-700">{{ dermatologist.experience }}</p>
            </div>
          </div>

          <!-- Specializations -->
          <div v-if="toArray(dermatologist.specialties).length" class="bg-white border border-gray-200 rounded-xl p-6">
            <h2 class="text-lg font-semibold text-gray-900 mb-4">Specializations</h2>
            <div class="flex flex-wrap gap-2">
              <span
                v-for="spec in toArray(dermatologist.specialties)"
                :key="spec"
                class="px-3 py-1.5 bg-blue-50 text-blue-700 text-sm font-medium rounded-lg"
              >
                {{ spec }}
              </span>
            </div>
          </div>

          <!-- Patient Reviews -->
          <div v-if="reviews.length > 0" class="bg-white border border-gray-200 rounded-xl p-6">
            <h2 class="text-lg font-semibold text-gray-900 mb-4">Patient Reviews ({{ reviewsMeta.total || reviews.length }})</h2>
            <div class="space-y-4">
              <div v-for="rev in reviews" :key="rev.id" class="border-b border-gray-100 pb-4 last:border-0 last:pb-0">
                <div class="flex items-center justify-between mb-1">
                  <div class="flex gap-0.5">
                    <svg v-for="s in 5" :key="s" class="h-4 w-4" :class="s <= rev.rating ? 'text-yellow-400' : 'text-gray-300'" fill="currentColor" viewBox="0 0 20 20">
                      <path d="M10 15l-5.878 3.09 1.123-6.545L.489 6.91l6.572-.955L10 0l2.939 5.955 6.572.955-4.756 4.635 1.123 6.545z"/>
                    </svg>
                  </div>
                  <span class="text-xs text-gray-400">{{ formatReviewDate(rev.reviewed_at || rev.created_at) }}</span>
                </div>
                <p class="text-sm font-medium text-gray-700">{{ rev.patient_name }}</p>
                <p v-if="rev.review" class="text-sm text-gray-600 mt-1">{{ rev.review }}</p>
              </div>
            </div>
            <button v-if="reviewsMeta.last_page > reviewsMeta.current_page" @click="loadMoreReviews" class="w-full mt-4 text-sm text-blue-600 hover:text-blue-700 font-medium">
              Load more reviews
            </button>
          </div>
        </div>

        <!-- Booking Sidebar -->
        <div class="lg:col-span-1">
          <div class="bg-white border border-gray-200 rounded-xl p-6 sticky top-36">
            <h2 class="text-lg font-semibold text-gray-900 mb-4">Book a Consultation</h2>

            <div class="mb-6">
              <p class="text-sm text-gray-500">Consultation Fee</p>
              <p class="text-3xl font-bold text-blue-600">{{ formatPrice(dermatologist.consultation_fee) }}</p>
            </div>

            <!-- What's Included -->
            <div class="mb-6 space-y-3">
              <div class="flex items-start">
                <svg class="h-5 w-5 text-green-500 mt-0.5 mr-3 flex-shrink-0" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7" />
                </svg>
                <span class="text-sm text-gray-600">Online chat consultation</span>
              </div>
              <div class="flex items-start">
                <svg class="h-5 w-5 text-green-500 mt-0.5 mr-3 flex-shrink-0" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7" />
                </svg>
                <span class="text-sm text-gray-600">Share photos of your skin condition</span>
              </div>
              <div class="flex items-start">
                <svg class="h-5 w-5 text-green-500 mt-0.5 mr-3 flex-shrink-0" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7" />
                </svg>
                <span class="text-sm text-gray-600">Receive diagnosis and treatment plan</span>
              </div>
              <div class="flex items-start">
                <svg class="h-5 w-5 text-green-500 mt-0.5 mr-3 flex-shrink-0" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7" />
                </svg>
                <span class="text-sm text-gray-600">Product recommendations</span>
              </div>
            </div>

            <!-- Book Button -->
            <button
              @click="handleBook"
              class="w-full flex items-center justify-center px-6 py-3 bg-blue-600 text-white font-semibold rounded-xl hover:bg-blue-700 transition-colors"
            >
              <svg class="h-5 w-5 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M8 7V3m8 4V3m-9 8h10M5 21h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v12a2 2 0 002 2z" />
              </svg>
              Book Consultation
            </button>

            <p class="text-center text-sm text-gray-500 mt-4">
              Usually responds within 24 hours
            </p>
          </div>
        </div>
      </div>
    </div>

    <!-- Login Prompt Modal -->
    <teleport to="body">
      <transition
        enter-active-class="transition ease-out duration-200"
        enter-from-class="opacity-0"
        enter-to-class="opacity-100"
        leave-active-class="transition ease-in duration-150"
        leave-from-class="opacity-100"
        leave-to-class="opacity-0"
      >
        <div v-if="showLoginPrompt" class="fixed inset-0 z-50 flex items-center justify-center p-4" role="dialog" aria-modal="true" @keydown.esc="showLoginPrompt = false">
          <div class="absolute inset-0 bg-black/50" @click="showLoginPrompt = false"></div>
          <div class="relative bg-white rounded-2xl shadow-xl max-w-sm w-full p-6 z-10">
            <div class="text-center">
              <div class="flex items-center justify-center w-12 h-12 bg-blue-100 rounded-full mx-auto mb-4">
                <svg class="h-6 w-6 text-blue-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M16 7a4 4 0 11-8 0 4 4 0 018 0zM12 14a7 7 0 00-7 7h14a7 7 0 00-7-7z" />
                </svg>
              </div>
              <h3 class="text-lg font-semibold text-gray-900 mb-2">Log in to continue</h3>
              <p class="text-sm text-gray-500 mb-6">You need to be logged in to book a consultation.</p>
              <div class="flex flex-col gap-2">
                <router-link
                  :to="{ path: '/login', query: { redirect: $route.fullPath } }"
                  class="w-full px-4 py-3 bg-blue-600 text-white font-medium rounded-xl hover:bg-blue-700 transition-colors text-sm text-center"
                >
                  Log In
                </router-link>
                <router-link
                  to="/register"
                  class="w-full px-4 py-3 border border-gray-300 text-gray-700 font-medium rounded-xl hover:bg-gray-50 transition-colors text-sm text-center"
                >
                  Create Account
                </router-link>
                <button @click="showLoginPrompt = false" class="w-full px-4 py-2 text-gray-500 text-sm hover:text-gray-700">
                  Cancel
                </button>
              </div>
            </div>
          </div>
        </div>
      </transition>
    </teleport>
  </div>
</template>

<script setup>
import { ref, computed, onMounted } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import { useAuthStore } from '@/stores/auth'
import api from '@/services/api'

const route = useRoute()
const router = useRouter()
const authStore = useAuthStore()

const dermatologist = ref(null)
const loading = ref(true)
const error = ref(null)
const reviews = ref([])
const reviewsMeta = ref({ current_page: 0, last_page: 1, total: 0 })
const showLoginPrompt = ref(false)

const hasEducation = computed(() => {
  const edu = dermatologist.value?.education
  if (!edu) return false
  if (Array.isArray(edu)) return edu.length > 0
  return typeof edu === 'string' && edu.trim().length > 0
})

function toArray(val) {
  if (!val) return []
  if (Array.isArray(val)) return val
  if (typeof val === 'string') {
    try { const parsed = JSON.parse(val); if (Array.isArray(parsed)) return parsed } catch {}
    return val.split(',').map(s => s.trim()).filter(Boolean)
  }
  return []
}

function getInitials(name) {
  return name?.split(' ').map(n => n[0]).join('').toUpperCase().slice(0, 2) || 'DR'
}

function formatDoctorName(name) {
  return name?.startsWith('Dr.') ? name : 'Dr. ' + name
}

function formatPrice(price) {
  return '\u20B1' + Number(price || 0).toLocaleString('en-PH', { minimumFractionDigits: 2 })
}

function formatReviewDate(dateStr) {
  if (!dateStr) return ''
  return new Date(dateStr).toLocaleDateString('en-US', { month: 'short', day: 'numeric', year: 'numeric' })
}

function handleBook() {
  if (!authStore.isAuthenticated) {
    showLoginPrompt.value = true
    return
  }
  router.push(`/my-consultations/book/${dermatologist.value.id}`)
}

async function loadReviews(page = 1) {
  try {
    const response = await api.get(`/public/dermatologists/${route.params.id}/reviews`, { params: { page, per_page: 5 } })
    if (response.data.success) {
      if (page === 1) {
        reviews.value = response.data.data || []
      } else {
        reviews.value.push(...(response.data.data || []))
      }
      if (response.data.meta) {
        reviewsMeta.value = response.data.meta
      }
    }
  } catch (err) {
    // Reviews are optional
  }
}

function loadMoreReviews() {
  loadReviews(reviewsMeta.value.current_page + 1)
}

async function loadDermatologist() {
  try {
    loading.value = true
    error.value = null
    const response = await api.get(`/public/dermatologists/${route.params.id}`)
    if (response.data.success) {
      dermatologist.value = response.data.data
    } else {
      error.value = response.data.message || 'Failed to load dermatologist'
    }
  } catch (err) {
    error.value = err.friendlyMessage || err.message || 'Failed to load dermatologist'
  } finally {
    loading.value = false
  }
}

onMounted(async () => {
  await loadDermatologist()
  loadReviews()
})
</script>
