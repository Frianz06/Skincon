<template>
  <!-- Mobile Bottom Navigation - Only visible on small screens for patients -->
  <nav class="lg:hidden fixed bottom-0 left-0 right-0 bg-white border-t border-gray-200 z-40 pb-safe">
    <div class="grid grid-cols-5 h-16">
      <!-- Discover -->
      <router-link 
        to="/discover" 
        class="flex flex-col items-center justify-center space-y-1"
        :class="isActive('/discover') ? 'text-blue-600' : 'text-gray-500'"
      >
        <svg class="h-6 w-6" fill="none" :stroke="isActive('/discover') ? 'currentColor' : 'currentColor'" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M21 21l-6-6m2-5a7 7 0 11-14 0 7 7 0 0114 0z" />
        </svg>
        <span class="text-xs font-medium">Discover</span>
      </router-link>

      <!-- Consultations -->
      <router-link 
        to="/my-consultations" 
        class="flex flex-col items-center justify-center space-y-1"
        :class="isActive('/my-consultations') ? 'text-blue-600' : 'text-gray-500'"
      >
        <svg class="h-6 w-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M8 10h.01M12 10h.01M16 10h.01M9 16H5a2 2 0 01-2-2V6a2 2 0 012-2h14a2 2 0 012 2v8a2 2 0 01-2 2h-5l-5 5v-5z" />
        </svg>
        <span class="text-xs font-medium">Consults</span>
      </router-link>

      <!-- Appointments -->
      <router-link 
        to="/my-appointments" 
        class="flex flex-col items-center justify-center space-y-1"
        :class="isActive('/my-appointments') ? 'text-blue-600' : 'text-gray-500'"
      >
        <svg class="h-6 w-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M8 7V3m8 4V3m-9 8h10M5 21h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v12a2 2 0 002 2z" />
        </svg>
        <span class="text-xs font-medium">Bookings</span>
      </router-link>

      <!-- Orders -->
      <router-link 
        to="/my-orders" 
        class="flex flex-col items-center justify-center space-y-1"
        :class="isActive('/my-orders') ? 'text-blue-600' : 'text-gray-500'"
      >
        <svg class="h-6 w-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M16 11V7a4 4 0 00-8 0v4M5 9h14l1 12H4L5 9z" />
        </svg>
        <span class="text-xs font-medium">Orders</span>
      </router-link>

      <!-- Profile -->
      <router-link 
        to="/profile" 
        class="flex flex-col items-center justify-center space-y-1"
        :class="isActive('/profile') ? 'text-blue-600' : 'text-gray-500'"
      >
        <svg class="h-6 w-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M16 7a4 4 0 11-8 0 4 4 0 018 0zM12 14a7 7 0 00-7 7h14a7 7 0 00-7-7z" />
        </svg>
        <span class="text-xs font-medium">Profile</span>
      </router-link>
    </div>
  </nav>
</template>

<script setup>
import { useRoute } from 'vue-router'

const route = useRoute()

function isActive(path) {
  return route.path === path || route.path.startsWith(path + '/')
}
</script>

<style scoped>
/* Safe area for devices with home indicators (iPhone X, etc.) */
.pb-safe {
  padding-bottom: env(safe-area-inset-bottom, 0);
}
</style>
