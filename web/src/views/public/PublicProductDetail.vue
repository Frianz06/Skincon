<template>
  <div>
    <!-- Loading State -->
    <div v-if="loading" class="flex items-center justify-center py-16">
      <div class="animate-spin rounded-full h-10 w-10 border-b-2 border-blue-600"></div>
    </div>

    <!-- Error State -->
    <div v-else-if="error" class="bg-red-50 border border-red-200 rounded-xl p-6 text-center">
      <p class="text-red-600">{{ error }}</p>
      <button @click="loadProduct" class="mt-4 text-blue-600 hover:underline">Try again</button>
    </div>

    <!-- Content -->
    <div v-else-if="product">
      <!-- Back Button -->
      <button @click="$router.back()" class="flex items-center text-gray-600 hover:text-gray-900 mb-6">
        <svg class="h-5 w-5 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 19l-7-7 7-7" />
        </svg>
        Back to Products
      </button>

      <div class="grid grid-cols-1 lg:grid-cols-2 gap-8">
        <!-- Product Images -->
        <div>
          <div class="bg-white border border-gray-200 rounded-xl overflow-hidden">
            <div class="relative aspect-square bg-gray-100">
              <img
                v-if="product.image_url || product.image || product.additional_images?.length"
                :src="currentImage"
                :alt="product.name"
                class="w-full h-full object-cover"
              />
              <div v-else class="w-full h-full flex items-center justify-center">
                <svg class="h-32 w-32 text-gray-300" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="1" d="M4 16l4.586-4.586a2 2 0 012.828 0L16 16m-2-2l1.586-1.586a2 2 0 012.828 0L20 14m-6-6h.01M6 20h12a2 2 0 002-2V6a2 2 0 00-2-2H6a2 2 0 00-2 2v12a2 2 0 002 2z" />
                </svg>
              </div>
              <span
                v-if="product.stock === 0"
                class="absolute top-4 right-4 px-3 py-1 bg-red-500 text-white text-sm font-semibold rounded-full"
              >
                Out of Stock
              </span>
            </div>
          </div>

          <!-- Thumbnail Gallery -->
          <div v-if="product.additional_images?.length > 1" class="flex gap-2 mt-4 overflow-x-auto pb-2">
            <button
              v-for="(img, index) in product.additional_images"
              :key="index"
              @click="selectedImageIndex = index"
              :class="[
                'w-20 h-20 rounded-lg overflow-hidden border-2 flex-shrink-0',
                selectedImageIndex === index ? 'border-blue-500' : 'border-gray-200'
              ]"
            >
              <img :src="img" :alt="`${product.name} ${index + 1}`" class="w-full h-full object-cover" />
            </button>
          </div>
        </div>

        <!-- Product Details -->
        <div class="space-y-6">
          <div>
            <p v-if="product.brand" class="text-sm text-gray-500 mb-1">{{ product.brand }}</p>
            <h1 class="text-2xl lg:text-3xl font-bold text-gray-900">{{ product.name }}</h1>

            <router-link v-if="product.clinic?.name" :to="`/marketplace/clinics/${product.clinic.id}`" class="inline-flex items-center gap-2 mt-2 text-blue-600 hover:text-blue-800 hover:underline transition-colors">
              <svg class="h-4 w-4" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17.657 16.657L13.414 20.9a1.998 1.998 0 01-2.827 0l-4.244-4.243a8 8 0 1111.314 0z" /><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 11a3 3 0 11-6 0 3 3 0 016 0z" /></svg>
              <span class="text-sm">{{ product.clinic.name }}</span>
            </router-link>

            <div v-if="product.rating" class="flex items-center mt-3">
              <div class="flex">
                <svg v-for="i in 5" :key="i" class="h-5 w-5" :class="i <= Math.round(product.rating) ? 'text-yellow-400 fill-current' : 'text-gray-300'" viewBox="0 0 20 20">
                  <path d="M10 15l-5.878 3.09 1.123-6.545L.489 6.91l6.572-.955L10 0l2.939 5.955 6.572.955-4.756 4.635 1.123 6.545z"/>
                </svg>
              </div>
              <span class="ml-2 text-gray-600">{{ product.rating.toFixed(1) }} ({{ product.review_count || 0 }} reviews)</span>
            </div>
          </div>

          <!-- Price -->
          <div class="bg-blue-50 border border-blue-100 rounded-xl p-4">
            <div class="flex items-center justify-between">
              <div>
                <p class="text-sm text-gray-500">Price</p>
                <div v-if="product.discounted_price && product.discounted_price < product.price">
                  <p class="text-lg text-gray-400 line-through">{{ formatPrice(product.price) }}</p>
                  <p class="text-3xl font-bold text-green-600">{{ formatPrice(product.discounted_price) }}</p>
                </div>
                <p v-else class="text-3xl font-bold text-blue-600">{{ formatPrice(product.price) }}</p>
              </div>
              <div v-if="product.stock > 0" class="text-right">
                <p class="text-sm text-gray-500">Available Stock</p>
                <p class="text-lg font-semibold text-gray-900">{{ product.stock }} units</p>
              </div>
            </div>
          </div>

          <!-- Quantity Selector -->
          <div v-if="product.stock > 0">
            <label class="block text-sm font-medium text-gray-700 mb-2">Quantity</label>
            <div class="flex items-center gap-3">
              <button
                @click="quantity > 1 && quantity--"
                class="w-10 h-10 rounded-lg border border-gray-300 flex items-center justify-center hover:bg-gray-50"
              >
                <svg class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M20 12H4" />
                </svg>
              </button>
              <span class="w-12 text-center text-lg font-semibold">{{ quantity }}</span>
              <button
                @click="quantity < product.stock && quantity++"
                class="w-10 h-10 rounded-lg border border-gray-300 flex items-center justify-center hover:bg-gray-50"
              >
                <svg class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 4v16m8-8H4" />
                </svg>
              </button>
            </div>
          </div>

          <!-- Action Buttons -->
          <div v-if="product.stock > 0" class="flex flex-col sm:flex-row gap-3">
            <button
              @click="handleAddToCart"
              class="flex-1 flex items-center justify-center px-6 py-4 border-2 border-blue-600 text-blue-600 font-semibold rounded-xl hover:bg-blue-50 transition-colors"
            >
              <svg class="h-5 w-5 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M3 3h2l.4 2M7 13h10l4-8H5.4M7 13L5.4 5M7 13l-2.293 2.293c-.63.63-.184 1.707.707 1.707H17m0 0a2 2 0 100 4 2 2 0 000-4zm-8 2a2 2 0 11-4 0 2 2 0 014 0z" />
              </svg>
              Add to Cart
            </button>
            <button
              @click="handleBuyNow"
              class="flex-1 flex items-center justify-center px-6 py-4 bg-blue-600 text-white font-semibold rounded-xl hover:bg-blue-700 transition-colors"
            >
              <svg class="h-5 w-5 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M13 10V3L4 14h7v7l9-11h-7z" />
              </svg>
              Buy Now
            </button>
          </div>

          <button
            v-else
            disabled
            class="w-full flex items-center justify-center px-6 py-4 bg-gray-300 text-gray-500 font-semibold rounded-xl cursor-not-allowed"
          >
            Out of Stock
          </button>

          <!-- Recommended by Dermatologist -->
          <div v-if="product.dermatologist" class="flex items-center gap-3 p-4 bg-green-50 border border-green-100 rounded-xl">
            <svg class="h-8 w-8 text-green-600 flex-shrink-0" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z" />
            </svg>
            <div>
              <p class="text-sm font-medium text-green-800">Recommended by</p>
              <p class="text-green-700">Dr. {{ product.dermatologist.name }}</p>
            </div>
          </div>

          <!-- Description -->
          <div>
            <h2 class="text-lg font-semibold text-gray-900 mb-3">Description</h2>
            <p class="text-gray-600 whitespace-pre-line">{{ product.description || 'No description available.' }}</p>
          </div>

          <!-- Ingredients -->
          <div v-if="product.ingredients">
            <h2 class="text-lg font-semibold text-gray-900 mb-3">Key Ingredients</h2>
            <p class="text-gray-600">{{ product.ingredients }}</p>
          </div>

          <!-- How to Use -->
          <div v-if="product.how_to_use">
            <h2 class="text-lg font-semibold text-gray-900 mb-3">How to Use</h2>
            <p class="text-gray-600 whitespace-pre-line">{{ product.how_to_use }}</p>
          </div>
        </div>
      </div>

      <!-- Reviews Section -->
      <div class="mt-8 bg-white border border-gray-200 rounded-xl p-6">
        <div class="flex items-center justify-between mb-6">
          <h2 class="text-xl font-bold text-gray-900">Customer Reviews</h2>
          <div v-if="reviewStats.total_reviews > 0" class="flex items-center gap-2">
            <div class="flex">
              <svg v-for="i in 5" :key="i" class="h-5 w-5" :class="i <= Math.round(reviewStats.average_rating) ? 'text-yellow-400' : 'text-gray-300'" fill="currentColor" viewBox="0 0 20 20">
                <path d="M9.049 2.927c.3-.921 1.603-.921 1.902 0l1.07 3.292a1 1 0 00.95.69h3.462c.969 0 1.371 1.24.588 1.81l-2.8 2.034a1 1 0 00-.364 1.118l1.07 3.292c.3.921-.755 1.688-1.54 1.118l-2.8-2.034a1 1 0 00-1.175 0l-2.8 2.034c-.784.57-1.838-.197-1.539-1.118l1.07-3.292a1 1 0 00-.364-1.118L2.98 8.72c-.783-.57-.38-1.81.588-1.81h3.461a1 1 0 00.951-.69l1.07-3.292z" />
              </svg>
            </div>
            <span class="text-lg font-semibold text-gray-900">{{ reviewStats.average_rating }}</span>
            <span class="text-gray-500">({{ reviewStats.total_reviews }} reviews)</span>
          </div>
        </div>

        <div v-if="loadingReviews" class="flex justify-center py-8">
          <div class="animate-spin rounded-full h-8 w-8 border-b-2 border-blue-600"></div>
        </div>

        <div v-else-if="reviews.length === 0" class="text-center py-8">
          <svg class="h-12 w-12 text-gray-300 mx-auto mb-3" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="1.5" d="M8 12h.01M12 12h.01M16 12h.01M21 12c0 4.418-4.03 8-9 8a9.863 9.863 0 01-4.255-.949L3 20l1.395-3.72C3.512 15.042 3 13.574 3 12c0-4.418 4.03-8 9-8s9 3.582 9 8z" />
          </svg>
          <p class="text-gray-500">No reviews yet</p>
          <p class="text-sm text-gray-400">Be the first to review this product</p>
        </div>

        <div v-else class="space-y-6">
          <div v-for="review in reviews" :key="review.id" class="border-b border-gray-100 pb-5 last:border-0 last:pb-0">
            <div class="flex items-start justify-between mb-2">
              <div class="flex items-center gap-3">
                <div class="w-9 h-9 rounded-full bg-blue-100 flex items-center justify-center text-blue-600 font-semibold text-sm">
                  {{ review.user?.name?.charAt(0) || '?' }}
                </div>
                <div>
                  <p class="font-medium text-gray-900 text-sm">{{ review.user?.name || 'Anonymous' }}</p>
                  <div class="flex items-center gap-1">
                    <svg v-for="i in 5" :key="i" class="h-3.5 w-3.5" :class="i <= review.review_rating ? 'text-yellow-400' : 'text-gray-300'" fill="currentColor" viewBox="0 0 20 20">
                      <path d="M9.049 2.927c.3-.921 1.603-.921 1.902 0l1.07 3.292a1 1 0 00.95.69h3.462c.969 0 1.371 1.24.588 1.81l-2.8 2.034a1 1 0 00-.364 1.118l1.07 3.292c.3.921-.755 1.688-1.54 1.118l-2.8-2.034a1 1 0 00-1.175 0l-2.8 2.034c-.784.57-1.838-.197-1.539-1.118l1.07-3.292a1 1 0 00-.364-1.118L2.98 8.72c-.783-.57-.38-1.81.588-1.81h3.461a1 1 0 00.951-.69l1.07-3.292z" />
                    </svg>
                  </div>
                </div>
              </div>
              <span class="text-xs text-gray-400">{{ formatReviewDate(review.reviewed_at) }}</span>
            </div>
            <p v-if="review.review_comment" class="text-gray-600 text-sm ml-12">{{ review.review_comment }}</p>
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
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M3 3h2l.4 2M7 13h10l4-8H5.4M7 13L5.4 5M7 13l-2.293 2.293c-.63.63-.184 1.707.707 1.707H17m0 0a2 2 0 100 4 2 2 0 000-4zm-8 2a2 2 0 11-4 0 2 2 0 014 0z" />
                </svg>
              </div>
              <h3 class="text-lg font-semibold text-gray-900 mb-2">Log in to continue</h3>
              <p class="text-sm text-gray-500 mb-6">You need to be logged in to purchase products.</p>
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
import { ref, reactive, computed, onMounted } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import { useAuthStore } from '@/stores/auth'
import api from '@/services/api'

const route = useRoute()
const router = useRouter()
const authStore = useAuthStore()

const product = ref(null)
const loading = ref(true)
const error = ref(null)
const reviews = ref([])
const reviewStats = reactive({ average_rating: 0, total_reviews: 0 })
const loadingReviews = ref(false)
const quantity = ref(1)
const selectedImageIndex = ref(0)
const showLoginPrompt = ref(false)

const currentImage = computed(() => {
  if (product.value?.images?.length) {
    return product.value.images[selectedImageIndex.value]
  }
  return product.value?.image_url || product.value?.image || null
})

function formatPrice(price) {
  return '\u20B1' + Number(price || 0).toLocaleString('en-PH', { minimumFractionDigits: 2 })
}

function formatReviewDate(date) {
  if (!date) return ''
  return new Date(date).toLocaleDateString('en-US', { year: 'numeric', month: 'short', day: 'numeric' })
}

function requireAuth() {
  if (!authStore.isAuthenticated) {
    showLoginPrompt.value = true
    return false
  }
  return true
}

function handleAddToCart() {
  if (!requireAuth()) return
  // Redirect to the authenticated product detail page where cart logic lives
  router.push(`/discover/products/${product.value.id}`)
}

function handleBuyNow() {
  if (!requireAuth()) return
  router.push(`/discover/products/${product.value.id}`)
}

async function loadProduct() {
  try {
    loading.value = true
    error.value = null
    const response = await api.get(`/public/products/${route.params.id}`)
    if (response.data.success) {
      const data = response.data.data
      if (data.stock === undefined && data.stock_quantity !== undefined) {
        data.stock = data.stock_quantity
      }
      product.value = data
    } else {
      error.value = response.data.message || 'Failed to load product'
    }
  } catch (err) {
    error.value = err.friendlyMessage || err.message || 'Failed to load product'
  } finally {
    loading.value = false
  }
}

async function loadReviews() {
  try {
    loadingReviews.value = true
    const response = await api.get(`/public/products/${route.params.id}/reviews`)
    if (response.data.success) {
      reviews.value = response.data.data.reviews || response.data.data || []
      reviewStats.average_rating = response.data.data.average_rating || 0
      reviewStats.total_reviews = response.data.data.total_reviews || 0
    }
  } catch (err) {
    console.error('Failed to load reviews:', err)
  } finally {
    loadingReviews.value = false
  }
}

onMounted(() => {
  loadProduct()
  loadReviews()
})
</script>
