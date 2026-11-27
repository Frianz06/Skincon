<template>
  <div class="min-h-screen bg-gray-50 flex flex-col">
    <!-- Navbar -->
    <header class="bg-white border-b border-gray-200 sticky top-0 z-40">
      <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div class="flex items-center justify-between h-16">
          <!-- Logo -->
          <router-link to="/marketplace" class="flex items-center flex-shrink-0">
            <div class="h-9 w-9 bg-blue-600 rounded-xl flex items-center justify-center">
              <svg class="h-5 w-5 text-white" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m5.618-4.016A11.955 11.955 0 0112 2.944a11.955 11.955 0 01-8.618 3.04A12.02 12.02 0 003 9c0 5.591 3.824 10.29 9 11.622 5.176-1.332 9-6.03 9-11.622 0-1.042-.133-2.052-.382-3.016z" />
              </svg>
            </div>
            <span class="ml-2.5 text-xl font-bold text-gray-900">DermaApp</span>
          </router-link>

          <!-- Search Bar (desktop) -->
          <div class="hidden md:flex flex-1 max-w-xl mx-8">
            <div class="relative w-full">
              <svg class="absolute left-3 top-1/2 -translate-y-1/2 h-5 w-5 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M21 21l-6-6m2-5a7 7 0 11-14 0 7 7 0 0114 0z" />
              </svg>
              <input
                v-model="searchQuery"
                type="text"
                placeholder="Search dermatologists, products, services..."
                class="w-full pl-10 pr-4 py-2 border border-gray-300 rounded-lg bg-gray-50 focus:bg-white focus:ring-2 focus:ring-blue-500 focus:border-transparent text-sm"
                @keydown.enter="handleSearch"
              />
            </div>
          </div>

          <!-- Right Side -->
          <div class="flex items-center gap-3">
            <!-- Not logged in -->
            <template v-if="!authStore.isAuthenticated">
              <router-link
                to="/login"
                class="hidden sm:inline-flex items-center px-4 py-2 text-sm font-medium text-gray-700 hover:text-gray-900 transition-colors"
              >
                Log In
              </router-link>
              <router-link
                to="/register"
                class="inline-flex items-center px-4 py-2 bg-blue-600 text-white text-sm font-medium rounded-lg hover:bg-blue-700 transition-colors"
              >
                Sign Up
              </router-link>
            </template>

            <!-- Logged in -->
            <template v-else>
              <!-- Cart Icon -->
              <router-link to="/cart" class="relative p-2 text-gray-600 hover:text-gray-900 transition-colors">
                <svg class="h-6 w-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M3 3h2l.4 2M7 13h10l4-8H5.4M7 13L5.4 5M7 13l-2.293 2.293c-.63.63-.184 1.707.707 1.707H17m0 0a2 2 0 100 4 2 2 0 000-4zm-8 2a2 2 0 11-4 0 2 2 0 014 0z" />
                </svg>
                <span
                  v-if="cartCount > 0"
                  class="absolute -top-0.5 -right-0.5 h-5 w-5 flex items-center justify-center bg-red-500 text-white text-xs font-bold rounded-full"
                >
                  {{ cartCount > 99 ? '99+' : cartCount }}
                </span>
              </router-link>

              <!-- User Avatar Dropdown -->
              <div class="relative" ref="dropdownRef">
                <button
                  @click="dropdownOpen = !dropdownOpen"
                  class="flex items-center gap-2 p-1.5 rounded-lg hover:bg-gray-100 transition-colors"
                >
                  <div class="h-8 w-8 rounded-full bg-blue-600 flex items-center justify-center text-white text-sm font-semibold">
                    {{ userInitials }}
                  </div>
                  <svg class="h-4 w-4 text-gray-500 hidden sm:block" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 9l-7 7-7-7" />
                  </svg>
                </button>

                <transition
                  enter-active-class="transition ease-out duration-100"
                  enter-from-class="opacity-0 scale-95"
                  enter-to-class="opacity-100 scale-100"
                  leave-active-class="transition ease-in duration-75"
                  leave-from-class="opacity-100 scale-100"
                  leave-to-class="opacity-0 scale-95"
                >
                  <div
                    v-if="dropdownOpen"
                    class="absolute right-0 mt-2 w-56 bg-white border border-gray-200 rounded-xl shadow-lg py-2 z-50"
                  >
                    <div class="px-4 py-2 border-b border-gray-100">
                      <p class="text-sm font-medium text-gray-900 truncate">{{ authStore.user?.name }}</p>
                      <p class="text-xs text-gray-500 truncate">{{ authStore.user?.email }}</p>
                    </div>
                    <router-link to="/" class="flex items-center px-4 py-2 text-sm text-gray-700 hover:bg-gray-50" @click="dropdownOpen = false">
                      <svg class="h-4 w-4 mr-3 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M3 12l2-2m0 0l7-7 7 7M5 10v10a1 1 0 001 1h3m10-11l2 2m-2-2v10a1 1 0 01-1 1h-3m-6 0a1 1 0 001-1v-4a1 1 0 011-1h2a1 1 0 011 1v4a1 1 0 001 1m-6 0h6" />
                      </svg>
                      Dashboard
                    </router-link>
                    <router-link to="/my-orders" class="flex items-center px-4 py-2 text-sm text-gray-700 hover:bg-gray-50" @click="dropdownOpen = false">
                      <svg class="h-4 w-4 mr-3 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M16 11V7a4 4 0 00-8 0v4M5 9h14l1 12H4L5 9z" />
                      </svg>
                      My Orders
                    </router-link>
                    <div class="border-t border-gray-100 mt-1 pt-1">
                      <button @click="handleLogout" class="flex items-center w-full px-4 py-2 text-sm text-red-600 hover:bg-red-50">
                        <svg class="h-4 w-4 mr-3" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17 16l4-4m0 0l-4-4m4 4H7m6 4v1a3 3 0 01-3 3H6a3 3 0 01-3-3V7a3 3 0 013-3h4a3 3 0 013 3v1" />
                        </svg>
                        Log Out
                      </button>
                    </div>
                  </div>
                </transition>
              </div>
            </template>

            <!-- Mobile menu toggle -->
            <button @click="mobileMenuOpen = !mobileMenuOpen" class="md:hidden p-2 text-gray-600 hover:text-gray-900">
              <svg v-if="!mobileMenuOpen" class="h-6 w-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 6h16M4 12h16M4 18h16" />
              </svg>
              <svg v-else class="h-6 w-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12" />
              </svg>
            </button>
          </div>
        </div>

        <!-- Mobile Search (shown below navbar on mobile) -->
        <div class="md:hidden pb-3" v-if="mobileMenuOpen">
          <div class="relative">
            <svg class="absolute left-3 top-1/2 -translate-y-1/2 h-5 w-5 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M21 21l-6-6m2-5a7 7 0 11-14 0 7 7 0 0114 0z" />
            </svg>
            <input
              v-model="searchQuery"
              type="text"
              placeholder="Search..."
              class="w-full pl-10 pr-4 py-2 border border-gray-300 rounded-lg bg-gray-50 focus:bg-white focus:ring-2 focus:ring-blue-500 focus:border-transparent text-sm"
              @keydown.enter="handleSearch"
            />
          </div>
          <!-- Mobile auth links -->
          <div v-if="!authStore.isAuthenticated" class="flex gap-2 mt-3">
            <router-link to="/login" class="flex-1 text-center px-4 py-2 border border-gray-300 text-sm font-medium text-gray-700 rounded-lg hover:bg-gray-50">Log In</router-link>
            <router-link to="/register" class="flex-1 text-center px-4 py-2 bg-blue-600 text-white text-sm font-medium rounded-lg hover:bg-blue-700">Sign Up</router-link>
          </div>
        </div>
      </div>
    </header>

    <!-- Category Bar -->
    <nav class="bg-white border-b border-gray-200 sticky top-16 z-30">
      <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div class="flex items-center gap-1 overflow-x-auto py-2 -mx-1 scrollbar-hide">
          <router-link
            v-for="cat in categories"
            :key="cat.path"
            :to="cat.path"
            :class="[
              'px-4 py-1.5 text-sm font-medium rounded-full whitespace-nowrap transition-colors',
              isActiveCategory(cat.path)
                ? 'bg-blue-600 text-white'
                : 'text-gray-600 hover:bg-gray-100 hover:text-gray-900'
            ]"
          >
            {{ cat.label }}
          </router-link>
        </div>
      </div>
    </nav>

    <!-- Main Content -->
    <main class="flex-1">
      <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-6">
        <router-view />
      </div>
    </main>

    <!-- Footer -->
    <footer class="bg-white border-t border-gray-200 mt-auto">
      <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-12">
        <div class="grid grid-cols-2 md:grid-cols-4 gap-8">
          <!-- About -->
          <div>
            <h3 class="text-sm font-semibold text-gray-900 mb-4">About</h3>
            <ul class="space-y-3">
              <li><router-link to="/welcome" class="text-sm text-gray-500 hover:text-gray-700">About DermaApp</router-link></li>
              <li><router-link to="/careers" class="text-sm text-gray-500 hover:text-gray-700">Careers</router-link></li>
              <li><a href="#" class="text-sm text-gray-500 hover:text-gray-700">Contact Us</a></li>
            </ul>
          </div>

          <!-- Quick Links -->
          <div>
            <h3 class="text-sm font-semibold text-gray-900 mb-4">Quick Links</h3>
            <ul class="space-y-3">
              <li><router-link to="/marketplace/dermatologists" class="text-sm text-gray-500 hover:text-gray-700">Find a Dermatologist</router-link></li>
              <li><router-link to="/marketplace/products" class="text-sm text-gray-500 hover:text-gray-700">Shop Products</router-link></li>
              <li><router-link to="/marketplace/services" class="text-sm text-gray-500 hover:text-gray-700">Book Services</router-link></li>
            </ul>
          </div>

          <!-- For Clinics -->
          <div>
            <h3 class="text-sm font-semibold text-gray-900 mb-4">For Clinics</h3>
            <ul class="space-y-3">
              <li><router-link to="/register" class="text-sm text-gray-500 hover:text-gray-700">Register Your Clinic</router-link></li>
              <li><a href="#" class="text-sm text-gray-500 hover:text-gray-700">Partner With Us</a></li>
              <li><a href="#" class="text-sm text-gray-500 hover:text-gray-700">Clinic Resources</a></li>
            </ul>
          </div>

          <!-- Legal -->
          <div>
            <h3 class="text-sm font-semibold text-gray-900 mb-4">Legal</h3>
            <ul class="space-y-3">
              <li><a href="#" class="text-sm text-gray-500 hover:text-gray-700">Terms of Service</a></li>
              <li><a href="#" class="text-sm text-gray-500 hover:text-gray-700">Privacy Policy</a></li>
              <li><a href="#" class="text-sm text-gray-500 hover:text-gray-700">Cookie Policy</a></li>
            </ul>
          </div>
        </div>

        <!-- Download App -->
        <div class="mt-8 pt-8 border-t border-gray-200 app-download-section">
          <div class="flex flex-col sm:flex-row items-center justify-between gap-4">
            <div>
              <p class="text-sm font-semibold text-gray-900">Download the DermaApp Mobile App</p>
              <p class="text-xs text-gray-500">Get a better experience on your phone</p>
            </div>
            <a href="/downloads/dermaapp.apk" class="inline-flex items-center gap-2 px-4 py-2 bg-blue-600 text-white text-sm font-medium rounded-lg hover:bg-blue-700 transition-colors">
              <svg class="h-5 w-5" viewBox="0 0 24 24" fill="currentColor"><path d="M17.523 2.078l-1.89 3.27a8.18 8.18 0 00-7.266 0L6.477 2.078a.498.498 0 00-.862.498l1.86 3.22A8.101 8.101 0 004 12.5h16a8.101 8.101 0 00-3.475-6.704l1.86-3.22a.498.498 0 00-.862-.498zM8.5 10a1 1 0 110-2 1 1 0 010 2zm7 0a1 1 0 110-2 1 1 0 010 2zM4 13.5v6A2.5 2.5 0 006.5 22h11a2.5 2.5 0 002.5-2.5v-6H4z"/></svg>
              Download for Android
            </a>
          </div>
        </div>

        <!-- Copyright -->
        <div class="mt-8 pt-8 border-t border-gray-200">
          <p class="text-sm text-gray-400 text-center">
            &copy; {{ new Date().getFullYear() }} DermaApp. All rights reserved.
          </p>
        </div>
      </div>
    </footer>

    <!-- Logout Confirmation -->
    <ConfirmDialog
      :show="showLogoutConfirm"
      title="Log out?"
      message="Are you sure you want to log out of your account?"
      confirm-text="Logout"
      @confirm="confirmLogout"
      @cancel="showLogoutConfirm = false"
    />
  </div>
</template>

<script setup>
import { ref, computed, onMounted, onBeforeUnmount } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import { useAuthStore } from '@/stores/auth'
import ConfirmDialog from '@/components/common/ConfirmDialog.vue'

const route = useRoute()
const router = useRouter()
const authStore = useAuthStore()

const searchQuery = ref('')
const dropdownOpen = ref(false)
const mobileMenuOpen = ref(false)
const dropdownRef = ref(null)
const cartCount = ref(0)

const categories = [
  { label: 'All', path: '/marketplace' },
  { label: 'Dermatologists', path: '/marketplace/dermatologists' },
  { label: 'Products', path: '/marketplace/products' },
  { label: 'Services', path: '/marketplace/services' }
]

const userInitials = computed(() => {
  const name = authStore.user?.name || ''
  return name.split(' ').map(n => n[0]).join('').toUpperCase().slice(0, 2) || '?'
})

function isActiveCategory(path) {
  if (path === '/marketplace') {
    return route.path === '/marketplace' || route.path === '/marketplace/'
  }
  return route.path.startsWith(path)
}

function handleSearch() {
  if (!searchQuery.value.trim()) return
  const currentPath = route.path
  // If on a specific category page, search within that category
  if (currentPath.includes('/dermatologists')) {
    router.push({ path: '/marketplace/dermatologists', query: { q: searchQuery.value } })
  } else if (currentPath.includes('/services')) {
    router.push({ path: '/marketplace/services', query: { q: searchQuery.value } })
  } else if (currentPath.includes('/products')) {
    router.push({ path: '/marketplace/products', query: { q: searchQuery.value } })
  } else {
    // On marketplace home ("All") — pass search to home for cross-category search
    router.push({ path: '/marketplace', query: { q: searchQuery.value } })
  }
}

const showLogoutConfirm = ref(false)

function handleLogout() {
  dropdownOpen.value = false
  showLogoutConfirm.value = true
}

async function confirmLogout() {
  showLogoutConfirm.value = false
  await authStore.logout()
  router.push('/marketplace')
}

function handleClickOutside(e) {
  if (dropdownRef.value && !dropdownRef.value.contains(e.target)) {
    dropdownOpen.value = false
  }
}

onMounted(() => {
  document.addEventListener('click', handleClickOutside)
})

onBeforeUnmount(() => {
  document.removeEventListener('click', handleClickOutside)
})
</script>
