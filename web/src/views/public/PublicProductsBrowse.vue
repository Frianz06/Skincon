<template>
  <div>
    <!-- Header -->
    <div class="mb-6">
      <h1 class="text-2xl lg:text-3xl font-bold text-gray-900">Shop Products</h1>
      <p class="text-gray-500 mt-1">Browse dermatologist-recommended skincare products</p>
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
            placeholder="Search products..."
            class="w-full pl-10 pr-4 py-2.5 border border-gray-300 rounded-xl focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
          />
        </div>

        <!-- Category Filter -->
        <div class="flex gap-3 flex-wrap lg:flex-nowrap">
          <select
            v-model="selectedCategory"
            class="px-4 py-2.5 border border-gray-300 rounded-xl bg-white focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
          >
            <option value="">All Categories</option>
            <option v-for="cat in categories" :key="cat" :value="cat">{{ cat }}</option>
          </select>

          <!-- Price Range -->
          <input v-model="minPrice" type="number" min="0" placeholder="Min Price" @change="loadProducts" class="w-24 px-3 py-2.5 border border-gray-300 rounded-xl focus:ring-2 focus:ring-blue-500 text-sm" />
          <input v-model="maxPrice" type="number" min="0" placeholder="Max Price" @change="loadProducts" class="w-24 px-3 py-2.5 border border-gray-300 rounded-xl focus:ring-2 focus:ring-blue-500 text-sm" />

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
    <div v-if="loading" class="grid grid-cols-2 lg:grid-cols-4 gap-4">
      <div v-for="i in 8" :key="i" class="bg-white border border-gray-200 rounded-xl overflow-hidden animate-pulse">
        <div class="h-40 lg:h-48 bg-gray-200"></div>
        <div class="p-4">
          <div class="h-4 bg-gray-200 rounded w-3/4 mb-2"></div>
          <div class="h-3 bg-gray-200 rounded w-1/2 mb-3"></div>
          <div class="h-5 bg-gray-200 rounded w-1/4"></div>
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
      <button @click="loadProducts" class="px-4 py-2 bg-blue-600 text-white rounded-lg hover:bg-blue-700 transition-colors">
        Try Again
      </button>
    </div>

    <!-- Products Grid -->
    <div v-else-if="products.length" class="grid grid-cols-2 lg:grid-cols-4 gap-4">
      <div
        v-for="product in products"
        :key="product.id"
        class="bg-white border border-gray-200 rounded-xl overflow-hidden hover:shadow-lg transition-shadow"
      >
        <router-link :to="`/marketplace/products/${product.id}`">
          <!-- Product Image -->
          <div class="relative h-40 lg:h-48 bg-gray-100">
            <img
              v-if="product.image_url || product.image"
              :src="product.image_url || product.image"
              :alt="product.name"
              class="w-full h-full object-cover"
            />
            <div v-else class="w-full h-full flex items-center justify-center">
              <svg class="h-16 w-16 text-gray-300" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="1" d="M4 16l4.586-4.586a2 2 0 012.828 0L16 16m-2-2l1.586-1.586a2 2 0 012.828 0L20 14m-6-6h.01M6 20h12a2 2 0 002-2V6a2 2 0 00-2-2H6a2 2 0 00-2 2v12a2 2 0 002 2z" />
              </svg>
            </div>
            <span
              v-if="product.is_featured"
              class="absolute top-2 left-2 px-2 py-0.5 bg-yellow-400 text-yellow-900 text-xs font-semibold rounded-full"
            >
              Featured
            </span>
            <span
              v-if="product.stock_quantity === 0"
              class="absolute top-2 right-2 px-2 py-0.5 bg-red-500 text-white text-xs font-semibold rounded-full"
            >
              Out of Stock
            </span>
          </div>
        </router-link>

        <!-- Product Info -->
        <div class="p-4">
          <router-link :to="`/marketplace/products/${product.id}`">
            <h3 class="font-medium text-gray-900 line-clamp-2 mb-1">{{ product.name }}</h3>
          </router-link>
          <p v-if="product.brand" class="text-sm text-gray-500">{{ product.brand }}</p>
          <router-link v-if="product.clinic?.name" :to="`/marketplace/clinics/${product.clinic.id}`" class="text-xs text-gray-400 mb-2 flex items-center gap-1 hover:text-blue-600 transition-colors">
            <svg class="h-3 w-3" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17.657 16.657L13.414 20.9a1.998 1.998 0 01-2.827 0l-4.244-4.243a8 8 0 1111.314 0z" /><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 11a3 3 0 11-6 0 3 3 0 016 0z" /></svg>
            {{ product.clinic.name }}
          </router-link>
          <div class="flex items-center justify-between mb-3">
            <span v-if="product.discounted_price && product.discounted_price < product.price" class="flex flex-col">
              <span class="text-xs text-gray-400 line-through">{{ formatPrice(product.price) }}</span>
              <span class="text-lg font-bold text-green-600">{{ formatPrice(product.discounted_price) }}</span>
            </span>
            <span v-else class="text-lg font-bold text-blue-600">{{ formatPrice(product.price) }}</span>
            <div v-if="product.rating" class="flex items-center">
              <svg class="h-4 w-4 text-yellow-400 fill-current" viewBox="0 0 20 20">
                <path d="M10 15l-5.878 3.09 1.123-6.545L.489 6.91l6.572-.955L10 0l2.939 5.955 6.572.955-4.756 4.635 1.123 6.545z"/>
              </svg>
              <span class="ml-1 text-sm text-gray-600">{{ product.rating.toFixed(1) }}</span>
            </div>
          </div>

          <!-- Add to Cart button -->
          <button
            @click="handleAddToCart(product)"
            :disabled="product.stock_quantity === 0"
            class="w-full flex items-center justify-center px-3 py-2 text-sm font-medium border-2 border-blue-600 text-blue-600 rounded-lg hover:bg-blue-50 transition-colors disabled:opacity-50 disabled:cursor-not-allowed disabled:border-gray-300 disabled:text-gray-400"
          >
            <svg class="h-4 w-4 mr-1.5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M3 3h2l.4 2M7 13h10l4-8H5.4M7 13L5.4 5M7 13l-2.293 2.293c-.63.63-.184 1.707.707 1.707H17m0 0a2 2 0 100 4 2 2 0 000-4zm-8 2a2 2 0 11-4 0 2 2 0 014 0z" />
            </svg>
            {{ product.stock_quantity === 0 ? 'Out of Stock' : 'Add to Cart' }}
          </button>
        </div>
      </div>
    </div>

    <!-- Empty State -->
    <div v-else class="bg-white border border-gray-200 rounded-xl p-12 text-center">
      <svg class="h-16 w-16 mx-auto text-gray-300 mb-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="1.5" d="M16 11V7a4 4 0 00-8 0v4M5 9h14l1 12H4L5 9z" />
      </svg>
      <h3 class="text-lg font-medium text-gray-900 mb-2">No products found</h3>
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
              <h3 class="text-lg font-semibold text-gray-900 mb-2">Log in to add to cart</h3>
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
import { ref, watch, onMounted } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import { useAuthStore } from '@/stores/auth'
import api from '@/services/api'

const route = useRoute()
const router = useRouter()
const authStore = useAuthStore()

const products = ref([])
const loading = ref(true)
const error = ref(null)
const searchQuery = ref('')
const selectedCategory = ref('')
const sortBy = ref('popular')
const minPrice = ref('')
const maxPrice = ref('')
const currentPage = ref(1)
const totalPages = ref(1)
const showLoginPrompt = ref(false)

const categories = [
  'Cleansers',
  'Moisturizers',
  'Sunscreens',
  'Serums',
  'Treatments',
  'Masks',
  'Toners',
  'Exfoliators'
]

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
  return '\u20B1' + Number(price || 0).toLocaleString('en-PH', { minimumFractionDigits: 2 })
}

function handleAddToCart(product) {
  if (!authStore.isAuthenticated) {
    showLoginPrompt.value = true
    return
  }
  router.push(`/marketplace/products/${product.id}`)
}

async function loadProducts() {
  try {
    loading.value = true
    error.value = null
    const params = {
      page: currentPage.value,
      per_page: 12,
      ...getSortParams()
    }
    if (searchQuery.value) params.search = searchQuery.value
    if (selectedCategory.value) params.category = selectedCategory.value
    if (minPrice.value) params.min_price = minPrice.value
    if (maxPrice.value) params.max_price = maxPrice.value

    const response = await api.get('/public/products', { params })
    if (response.data.success) {
      const data = response.data.data
      products.value = data.data || data
      totalPages.value = response.data.meta?.last_page || data.last_page || 1
    }
  } catch (err) {
    console.error('Failed to load products:', err)
    error.value = err.friendlyMessage || 'Failed to load products. Please try again.'
  } finally {
    loading.value = false
  }
}

let searchTimeout
watch(searchQuery, () => {
  clearTimeout(searchTimeout)
  searchTimeout = setTimeout(() => {
    currentPage.value = 1
    loadProducts()
  }, 400)
})

watch([selectedCategory, sortBy], () => {
  currentPage.value = 1
  loadProducts()
})

watch(currentPage, () => {
  loadProducts()
})

onMounted(() => {
  if (route.query.q) {
    searchQuery.value = route.query.q
  }
  loadProducts()
})
</script>
