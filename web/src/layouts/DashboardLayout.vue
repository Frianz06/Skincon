<template>
  <div class="flex h-screen bg-gray-50">
    <!-- Mobile Overlay -->
    <div 
      v-if="sidebarOpen" 
      class="fixed inset-0 bg-gray-900/50 z-40 lg:hidden"
      @click="sidebarOpen = false"
    ></div>
    
    <!-- Sidebar -->
    <div
      :class="[
        'fixed inset-y-0 left-0 z-50 bg-white border-r border-gray-200 transform transition-all duration-300 ease-in-out lg:translate-x-0 lg:static lg:z-auto',
        sidebarOpen ? 'translate-x-0' : '-translate-x-full',
        sidebarCollapsed ? 'lg:w-16 sidebar-collapsed' : 'lg:w-64',
        'w-64'
      ]"
    >
      <div class="flex flex-col h-full">
        <!-- Logo -->
        <div class="flex items-center justify-between h-16 border-b border-gray-200" :class="sidebarCollapsed ? 'lg:px-3 px-6' : 'px-6'">
          <div class="flex items-center" :class="sidebarCollapsed ? 'lg:justify-center lg:w-full' : ''">
            <div class="h-10 w-10 bg-blue-600 rounded-xl flex items-center justify-center flex-shrink-0">
              <svg class="h-6 w-6 text-white" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m5.618-4.016A11.955 11.955 0 0112 2.944a11.955 11.955 0 01-8.618 3.04A12.02 12.02 0 003 9c0 5.591 3.824 10.29 9 11.622 5.176-1.332 9-6.03 9-11.622 0-1.042-.133-2.052-.382-3.016z" />
              </svg>
            </div>
            <span v-if="!sidebarCollapsed" class="ml-3 text-lg font-bold text-gray-900 lg:block hidden">DermaApp</span>
            <span class="ml-3 text-lg font-bold text-gray-900 lg:hidden">DermaApp</span>
          </div>
          <!-- Close button for mobile -->
          <button
            @click="sidebarOpen = false"
            class="lg:hidden p-2 rounded-lg text-gray-500 hover:bg-gray-100"
          >
            <svg class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12" />
            </svg>
          </button>
          <!-- Collapse toggle for desktop -->
          <button
            @click="toggleSidebarCollapse"
            class="hidden lg:flex p-1.5 rounded-lg text-gray-400 hover:bg-gray-100 hover:text-gray-600"
            :class="sidebarCollapsed ? 'mx-auto' : ''"
          >
            <svg class="h-4 w-4 transition-transform duration-200" :class="sidebarCollapsed ? 'rotate-180' : ''" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M11 19l-7-7 7-7m8 14l-7-7 7-7" />
            </svg>
          </button>
        </div>

        <!-- Tenant Selector for Super Admin (outside scrollable nav to prevent dropdown clipping) -->
        <div v-if="authStore.isSuperAdmin" class="px-4 py-3 border-b border-gray-200 tenant-selector-collapsed">
          <TenantSelector />
        </div>

        <!-- Navigation -->
        <nav :class="['flex-1 py-6 space-y-1 overflow-y-auto', sidebarCollapsed ? 'lg:px-2 px-3' : 'px-3']">
          <!-- Patient Navigation Items -->
          <template v-if="isPatient">
            <!-- Discover / Marketplace -->
            <router-link to="/discover" class="flex items-center px-3 py-2.5 text-sm font-medium text-gray-700 rounded-lg hover:bg-gray-100 transition-colors" active-class="bg-blue-50 text-blue-600 hover:bg-blue-50" @click="closeSidebarOnMobile">
              <svg class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M21 21l-6-6m2-5a7 7 0 11-14 0 7 7 0 0114 0z" />
              </svg>
              <span class="ml-3">Discover</span>
            </router-link>
            
            <!-- My Consultations -->
            <router-link to="/my-consultations" class="flex items-center px-3 py-2.5 text-sm font-medium text-gray-700 rounded-lg hover:bg-gray-100 transition-colors" active-class="bg-blue-50 text-blue-600 hover:bg-blue-50" @click="closeSidebarOnMobile">
              <svg class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M8 10h.01M12 10h.01M16 10h.01M9 16H5a2 2 0 01-2-2V6a2 2 0 012-2h14a2 2 0 012 2v8a2 2 0 01-2 2h-5l-5 5v-5z" />
              </svg>
              <span class="ml-3">My Consultations</span>
            </router-link>
            
            <!-- My Appointments -->
            <router-link to="/my-appointments" class="flex items-center px-3 py-2.5 text-sm font-medium text-gray-700 rounded-lg hover:bg-gray-100 transition-colors" active-class="bg-blue-50 text-blue-600 hover:bg-blue-50" @click="closeSidebarOnMobile">
              <svg class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M8 7V3m8 4V3m-9 8h10M5 21h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v12a2 2 0 002 2z" />
              </svg>
              <span class="ml-3">My Appointments</span>
            </router-link>
            
            <!-- Medical Records -->
            <router-link to="/medical-records" class="flex items-center px-3 py-2.5 text-sm font-medium text-gray-700 rounded-lg hover:bg-gray-100 transition-colors" active-class="bg-blue-50 text-blue-600 hover:bg-blue-50" @click="closeSidebarOnMobile">
              <svg class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z" />
              </svg>
              <span class="ml-3">Medical Records</span>
            </router-link>

            <!-- My Orders -->
            <router-link to="/my-orders" class="flex items-center px-3 py-2.5 text-sm font-medium text-gray-700 rounded-lg hover:bg-gray-100 transition-colors" active-class="bg-blue-50 text-blue-600 hover:bg-blue-50" @click="closeSidebarOnMobile">
              <svg class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M16 11V7a4 4 0 00-8 0v4M5 9h14l1 12H4L5 9z" />
              </svg>
              <span class="ml-3">My Orders</span>
            </router-link>

            <!-- My Cart -->
            <router-link to="/cart" class="flex items-center px-3 py-2.5 text-sm font-medium text-gray-700 rounded-lg hover:bg-gray-100 transition-colors" active-class="bg-blue-50 text-blue-600 hover:bg-blue-50" @click="closeSidebarOnMobile">
              <svg class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M3 3h2l.4 2M7 13h10l4-8H5.4M7 13L5.4 5M7 13l-2.293 2.293c-.63.63-.184 1.707.707 1.707H17m0 0a2 2 0 100 4 2 2 0 000-4zm-8 2a2 2 0 11-4 0 2 2 0 014 0z" />
              </svg>
              <span class="ml-3">My Cart</span>
              <span v-if="cartStore.itemCount > 0" class="ml-auto inline-flex items-center justify-center px-2 py-0.5 text-xs font-bold text-white bg-red-500 rounded-full">{{ cartStore.itemCount }}</span>
            </router-link>
            
            <!-- Support -->
            <router-link to="/support" class="flex items-center px-3 py-2.5 text-sm font-medium text-gray-700 rounded-lg hover:bg-gray-100 transition-colors" active-class="bg-blue-50 text-blue-600 hover:bg-blue-50" @click="closeSidebarOnMobile">
              <svg class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M18.364 5.636l-3.536 3.536m0 5.656l3.536 3.536M9.172 9.172L5.636 5.636m3.536 9.192l-3.536 3.536M21 12a9 9 0 11-18 0 9 9 0 0118 0zm-5 0a4 4 0 11-8 0 4 4 0 018 0z" />
              </svg>
              <span class="ml-3">Support</span>
              <span v-if="supportUnreadCount > 0" class="ml-auto inline-flex items-center justify-center px-2 py-0.5 text-xs font-bold text-white bg-red-500 rounded-full">{{ supportUnreadCount > 99 ? '99+' : supportUnreadCount }}</span>
            </router-link>

            <!-- Profile -->
            <router-link to="/profile" class="flex items-center px-3 py-2.5 text-sm font-medium text-gray-700 rounded-lg hover:bg-gray-100 transition-colors" active-class="bg-blue-50 text-blue-600 hover:bg-blue-50" @click="closeSidebarOnMobile">
              <svg class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M16 7a4 4 0 11-8 0 4 4 0 018 0zM12 14a7 7 0 00-7 7h14a7 7 0 00-7-7z" />
              </svg>
              <span class="ml-3">Profile</span>
            </router-link>

            <!-- Notifications -->
            <router-link to="/notifications" class="flex items-center px-3 py-2.5 text-sm font-medium text-gray-700 rounded-lg hover:bg-gray-100 relative transition-colors" active-class="bg-blue-50 text-blue-600 hover:bg-blue-50" @click="closeSidebarOnMobile">
              <svg class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 17h5l-1.405-1.405A2.032 2.032 0 0118 14.158V11a6.002 6.002 0 00-4-5.659V5a2 2 0 10-4 0v.341C7.67 6.165 6 8.388 6 11v3.159c0 .538-.214 1.055-.595 1.436L4 17h5m6 0v1a3 3 0 11-6 0v-1m6 0H9" />
              </svg>
              <span class="ml-3">Notifications</span>
              <span v-if="unreadNotifications > 0" class="ml-auto inline-flex items-center justify-center px-2 py-0.5 text-xs font-bold text-white bg-red-500 rounded-full">{{ unreadNotifications > 99 ? '99+' : unreadNotifications }}</span>
            </router-link>
          </template>
          
          <!-- Admin/Staff Navigation Items -->
          <template v-if="!isPatient">

            <!-- ── OVERVIEW ── -->
            <p class="px-3 mb-1 text-xs font-semibold text-gray-400 uppercase tracking-wider">Overview</p>

            <!-- Dashboard - Everyone -->
            <router-link to="/" class="flex items-center px-3 py-2.5 text-sm font-medium text-gray-700 rounded-lg hover:bg-gray-100 transition-colors" active-class="bg-blue-50 text-blue-600 hover:bg-blue-50" @click="closeSidebarOnMobile">
              <svg class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M3 12l2-2m0 0l7-7 7 7M5 10v10a1 1 0 001 1h3m10-11l2 2m-2-2v10a1 1 0 01-1 1h-3m-6 0a1 1 0 001-1v-4a1 1 0 011-1h2a1 1 0 011 1v4a1 1 0 001 1m-6 0h6" />
              </svg>
              <span class="ml-3">Dashboard</span>
            </router-link>

            <!-- Analytics -->
            <router-link v-if="canAccess(['platform_admin', 'owner', 'branch_manager', 'dermatologist'], ['view_dashboard_consultations', 'view_dashboard_revenue'])" to="/analytics" class="flex items-center px-3 py-2.5 text-sm font-medium text-gray-700 rounded-lg hover:bg-gray-100 transition-colors" active-class="bg-blue-50 text-blue-600 hover:bg-blue-50" @click="closeSidebarOnMobile">
              <svg class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 19v-6a2 2 0 00-2-2H5a2 2 0 00-2 2v6a2 2 0 002 2h2a2 2 0 002-2zm0 0V9a2 2 0 012-2h2a2 2 0 012 2v10m-6 0a2 2 0 002 2h2a2 2 0 002-2m0 0V5a2 2 0 012-2h2a2 2 0 012 2v14a2 2 0 01-2 2h-2a2 2 0 01-2-2z" />
              </svg>
              <span class="ml-3">Analytics</span>
            </router-link>

            <!-- ── CLINIC OPERATIONS ── -->
            <div v-if="canAccess(['platform_admin', 'owner', 'branch_manager', 'dermatologist'], ['view_clinic', 'manage_clinic', 'view_all_consultations', 'conduct_consultation', 'manage_appointments', 'view_clinic_appointments'])" class="mt-4 pt-4 border-t border-gray-200">
              <p class="px-3 mb-1 text-xs font-semibold text-gray-400 uppercase tracking-wider">Clinic</p>

              <!-- Clinics -->
              <router-link v-if="canAccess(['platform_admin', 'owner', 'branch_manager'], ['manage_clinic', 'view_clinic'])" to="/clinics" class="flex items-center px-3 py-2.5 text-sm font-medium text-gray-700 rounded-lg hover:bg-gray-100 transition-colors" active-class="bg-blue-50 text-blue-600 hover:bg-blue-50" @click="closeSidebarOnMobile">
                <svg class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 21V5a2 2 0 00-2-2H7a2 2 0 00-2 2v16m14 0h2m-2 0h-5m-9 0H3m2 0h5M9 7h1m-1 4h1m4-4h1m-1 4h1m-5 10v-5a1 1 0 011-1h2a1 1 0 011 1v5m-4 0h4" />
                </svg>
                <span class="ml-3">Clinics</span>
              </router-link>

              <!-- Consultations -->
              <router-link v-if="authStore.canAccessConsultations" to="/consultations" class="flex items-center px-3 py-2.5 text-sm font-medium text-gray-700 rounded-lg hover:bg-gray-100 transition-colors" active-class="bg-blue-50 text-blue-600 hover:bg-blue-50" @click="closeSidebarOnMobile">
                <svg class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M8 10h.01M12 10h.01M16 10h.01M9 16H5a2 2 0 01-2-2V6a2 2 0 012-2h14a2 2 0 012 2v8a2 2 0 01-2 2h-5l-5 5v-5z" />
                </svg>
                <span class="ml-3">Consultations</span>
                <span v-if="newConsultationsCount > 0" class="ml-auto inline-flex items-center justify-center px-2 py-0.5 text-xs font-bold text-white bg-red-500 rounded-full">{{ newConsultationsCount > 99 ? '99+' : newConsultationsCount }}</span>
              </router-link>
              <!-- Consultations (disabled for unverified dermatologist) -->
              <div v-else-if="hasRole('dermatologist') && !authStore.isDermatologistVerified" class="flex items-center px-3 py-2.5 text-sm font-medium text-gray-400 rounded-lg cursor-not-allowed" title="Submit credentials to unlock">
                <svg class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M8 10h.01M12 10h.01M16 10h.01M9 16H5a2 2 0 01-2-2V6a2 2 0 012-2h14a2 2 0 012 2v8a2 2 0 01-2 2h-5l-5 5v-5z" />
                </svg>
                <span class="ml-3">Consultations</span>
                <svg class="h-4 w-4 ml-auto text-amber-500" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 15v2m-6 4h12a2 2 0 002-2v-6a2 2 0 00-2-2H6a2 2 0 00-2 2v6a2 2 0 002 2zm10-10V7a4 4 0 00-8 0v4h8z" /></svg>
              </div>
              <!-- Consultations (disabled for owner-dermatologist not yet verified) -->
              <div v-else-if="authStore.isOwnerDermatologist && !authStore.isOwnerDermatologistVerified" class="flex items-center px-3 py-2.5 text-sm font-medium text-gray-400 rounded-lg cursor-not-allowed" title="Complete dermatologist verification to unlock">
                <svg class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M8 10h.01M12 10h.01M16 10h.01M9 16H5a2 2 0 01-2-2V6a2 2 0 012-2h14a2 2 0 012 2v8a2 2 0 01-2 2h-5l-5 5v-5z" />
                </svg>
                <span class="ml-3">Consultations</span>
                <svg class="h-4 w-4 ml-auto text-amber-500" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 15v2m-6 4h12a2 2 0 002-2v-6a2 2 0 00-2-2H6a2 2 0 00-2 2v6a2 2 0 002 2zm10-10V7a4 4 0 00-8 0v4h8z" /></svg>
              </div>

              <!-- Service Bookings -->
              <router-link v-if="canAccess(['platform_admin', 'owner', 'branch_manager'], ['manage_appointments', 'view_clinic_appointments'])" to="/appointments" class="flex items-center px-3 py-2.5 text-sm font-medium text-gray-700 rounded-lg hover:bg-gray-100 transition-colors" active-class="bg-blue-50 text-blue-600 hover:bg-blue-50" @click="closeSidebarOnMobile">
                <svg class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5H7a2 2 0 00-2 2v12a2 2 0 002 2h10a2 2 0 002-2V7a2 2 0 00-2-2h-2M9 5a2 2 0 002 2h2a2 2 0 002-2M9 5a2 2 0 012-2h2a2 2 0 012 2m-6 9l2 2 4-4" />
                </svg>
                <span class="ml-3">Service Bookings</span>
              </router-link>

              <!-- My Availability - Dermatologist only (verified) -->
              <router-link v-if="(hasRole('dermatologist') && authStore.isDermatologistVerified) || authStore.isOwnerDermatologistVerified" to="/schedule" class="flex items-center px-3 py-2.5 text-sm font-medium text-gray-700 rounded-lg hover:bg-gray-100 transition-colors" active-class="bg-blue-50 text-blue-600 hover:bg-blue-50" @click="closeSidebarOnMobile">
                <svg class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M8 7V3m8 4V3m-9 8h10M5 21h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v12a2 2 0 002 2z" />
                </svg>
                <span class="ml-3">My Availability</span>
              </router-link>
              <!-- My Availability (disabled for unverified dermatologist) -->
              <div v-else-if="hasRole('dermatologist') && !authStore.isDermatologistVerified" class="flex items-center px-3 py-2.5 text-sm font-medium text-gray-400 rounded-lg cursor-not-allowed" title="Submit credentials to unlock">
                <svg class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M8 7V3m8 4V3m-9 8h10M5 21h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v12a2 2 0 002 2z" />
                </svg>
                <span class="ml-3">My Availability</span>
                <svg class="h-4 w-4 ml-auto text-amber-500" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 15v2m-6 4h12a2 2 0 002-2v-6a2 2 0 00-2-2H6a2 2 0 00-2 2v6a2 2 0 002 2zm10-10V7a4 4 0 00-8 0v4h8z" /></svg>
              </div>
              <!-- My Availability (disabled for owner-dermatologist not yet verified) -->
              <div v-else-if="authStore.isOwnerDermatologist && !authStore.isOwnerDermatologistVerified" class="flex items-center px-3 py-2.5 text-sm font-medium text-gray-400 rounded-lg cursor-not-allowed" title="Complete dermatologist verification to unlock">
                <svg class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M8 7V3m8 4V3m-9 8h10M5 21h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v12a2 2 0 002 2z" />
                </svg>
                <span class="ml-3">My Availability</span>
                <svg class="h-4 w-4 ml-auto text-amber-500" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 15v2m-6 4h12a2 2 0 002-2v-6a2 2 0 00-2-2H6a2 2 0 00-2 2v6a2 2 0 002 2zm10-10V7a4 4 0 00-8 0v4h8z" /></svg>
              </div>

              <!-- Referrals -->
              <router-link v-if="(hasRole('dermatologist') && authStore.isDermatologistVerified) || authStore.isOwnerDermatologistVerified" to="/referrals" class="flex items-center px-3 py-2.5 text-sm font-medium text-gray-700 rounded-lg hover:bg-gray-100 transition-colors" active-class="bg-blue-50 text-blue-600 hover:bg-blue-50" @click="closeSidebarOnMobile">
                <svg class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M8 7h12m0 0l-4-4m4 4l-4 4m0 6H4m0 0l4 4m-4-4l4-4" />
                </svg>
                <span class="ml-3">Referrals</span>
              </router-link>

              <!-- My Derma Credentials (Owner-Dermatologist only) -->
              <router-link v-if="authStore.isOwnerDermatologist" to="/owner/dermatologist-credentials" class="flex items-center px-3 py-2.5 text-sm font-medium text-gray-700 rounded-lg hover:bg-gray-100 transition-colors" active-class="bg-blue-50 text-blue-600 hover:bg-blue-50" @click="closeSidebarOnMobile">
                <svg class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m5.618-4.016A11.955 11.955 0 0112 2.944a11.955 11.955 0 01-8.618 3.04A12.02 12.02 0 003 9c0 5.591 3.824 10.29 9 11.622 5.176-1.332 9-6.03 9-11.622 0-1.042-.133-2.052-.382-3.016z" />
                </svg>
                <span class="ml-3">My Derma Credentials</span>
                <!-- Status dot: amber for pending, red for rejected, green for approved -->
                <span
                  v-if="authStore.ownerDermatologistStatus === 'pending' || authStore.ownerDermatologistStatus === 'under_review'"
                  class="ml-auto h-2.5 w-2.5 rounded-full bg-amber-400 flex-shrink-0"
                  title="Under review"
                ></span>
                <span
                  v-else-if="authStore.ownerDermatologistStatus === 'rejected'"
                  class="ml-auto h-2.5 w-2.5 rounded-full bg-red-500 flex-shrink-0"
                  title="Rejected"
                ></span>
                <span
                  v-else-if="authStore.ownerDermatologistStatus === 'approved'"
                  class="ml-auto h-2.5 w-2.5 rounded-full bg-green-500 flex-shrink-0"
                  title="Verified"
                ></span>
              </router-link>
            </div>

            <!-- ── CATALOG & ORDERS ── -->
            <div v-if="canAccess(['platform_admin', 'owner', 'branch_manager'], ['manage_products', 'view_products', 'manage_services', 'view_services', 'manage_orders', 'view_clinic_orders'])" class="mt-4 pt-4 border-t border-gray-200">
              <p class="px-3 mb-1 text-xs font-semibold text-gray-400 uppercase tracking-wider">Catalog & Orders</p>

              <!-- Products -->
              <router-link v-if="canAccess(['platform_admin', 'owner', 'branch_manager'], ['manage_products', 'view_products'])" to="/products" class="flex items-center px-3 py-2.5 text-sm font-medium text-gray-700 rounded-lg hover:bg-gray-100 transition-colors" active-class="bg-blue-50 text-blue-600 hover:bg-blue-50" @click="closeSidebarOnMobile">
                <svg class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M16 11V7a4 4 0 00-8 0v4M5 9h14l1 12H4L5 9z" />
                </svg>
                <span class="ml-3">Products</span>
              </router-link>

              <!-- Services -->
              <router-link v-if="canAccess(['platform_admin', 'owner', 'branch_manager'], ['manage_services', 'view_services'])" to="/services" class="flex items-center px-3 py-2.5 text-sm font-medium text-gray-700 rounded-lg hover:bg-gray-100 transition-colors" active-class="bg-blue-50 text-blue-600 hover:bg-blue-50" @click="closeSidebarOnMobile">
                <svg class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 11H5m14 0a2 2 0 012 2v6a2 2 0 01-2 2H5a2 2 0 01-2-2v-6a2 2 0 012-2m14 0V9a2 2 0 00-2-2M5 11V9a2 2 0 012-2m0 0V5a2 2 0 012-2h6a2 2 0 012 2v2M7 7h10" />
                </svg>
                <span class="ml-3">Services</span>
              </router-link>

              <!-- Orders -->
              <router-link v-if="canAccess(['platform_admin', 'owner', 'branch_manager'], ['manage_orders', 'view_clinic_orders'])" to="/orders" class="flex items-center px-3 py-2.5 text-sm font-medium text-gray-700 rounded-lg hover:bg-gray-100 transition-colors" active-class="bg-blue-50 text-blue-600 hover:bg-blue-50" @click="closeSidebarOnMobile">
                <svg class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5H7a2 2 0 00-2 2v12a2 2 0 002 2h10a2 2 0 002-2V7a2 2 0 00-2-2h-2M9 5a2 2 0 002 2h2a2 2 0 002-2M9 5a2 2 0 012-2h2a2 2 0 012 2" />
                </svg>
                <span class="ml-3">Orders</span>
              </router-link>
            </div>

            <!-- ── CRM ── -->
            <div v-if="canAccess(['platform_admin', 'owner', 'branch_manager', 'dermatologist'], ['view_crm_customers', 'view_crm_conversations'])" class="mt-4 pt-4 border-t border-gray-200">
              <p class="px-3 mb-1 text-xs font-semibold text-gray-400 uppercase tracking-wider">CRM</p>

              <router-link v-if="canAccess(['platform_admin', 'owner', 'branch_manager'], ['view_crm_customers'])" to="/crm" class="flex items-center px-3 py-2.5 text-sm font-medium text-gray-700 rounded-lg hover:bg-gray-100 transition-colors" active-class="bg-blue-50 text-blue-600 hover:bg-blue-50" @click="closeSidebarOnMobile">
                <svg class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 6a2 2 0 012-2h2a2 2 0 012 2v2a2 2 0 01-2 2H6a2 2 0 01-2-2V6zM14 6a2 2 0 012-2h2a2 2 0 012 2v2a2 2 0 01-2 2h-2a2 2 0 01-2-2V6zM4 16a2 2 0 012-2h2a2 2 0 012 2v2a2 2 0 01-2 2H6a2 2 0 01-2-2v-2zM14 16a2 2 0 012-2h2a2 2 0 012 2v2a2 2 0 01-2 2h-2a2 2 0 01-2-2v-2z" />
                </svg>
                <span class="ml-3">Dashboard</span>
              </router-link>

              <router-link v-if="canAccess(['platform_admin', 'owner', 'branch_manager', 'dermatologist'], ['view_crm_customers'])" to="/crm/customers" class="flex items-center px-3 py-2.5 text-sm font-medium text-gray-700 rounded-lg hover:bg-gray-100 transition-colors" active-class="bg-blue-50 text-blue-600 hover:bg-blue-50" @click="closeSidebarOnMobile">
                <svg class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17 20h5v-2a3 3 0 00-5.356-1.857M17 20H7m10 0v-2c0-.656-.126-1.283-.356-1.857M7 20H2v-2a3 3 0 015.356-1.857M7 20v-2c0-.656.126-1.283.356-1.857m0 0a5.002 5.002 0 019.288 0M15 7a3 3 0 11-6 0 3 3 0 016 0z" />
                </svg>
                <span class="ml-3">Customers</span>
              </router-link>

              <router-link v-if="canAccess(['platform_admin', 'owner', 'branch_manager'], ['view_crm_tasks'])" to="/crm/tasks" class="flex items-center px-3 py-2.5 text-sm font-medium text-gray-700 rounded-lg hover:bg-gray-100 transition-colors" active-class="bg-blue-50 text-blue-600 hover:bg-blue-50" @click="closeSidebarOnMobile">
                <svg class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5H7a2 2 0 00-2 2v12a2 2 0 002 2h10a2 2 0 002-2V7a2 2 0 00-2-2h-2M9 5a2 2 0 002 2h2a2 2 0 002-2M9 5a2 2 0 012-2h2a2 2 0 012 2m-6 9l2 2 4-4" />
                </svg>
                <span class="ml-3">Tasks</span>
              </router-link>

              <router-link v-if="canAccess(['platform_admin', 'owner', 'branch_manager'], ['view_crm_conversations'])" to="/crm/conversations" class="flex items-center px-3 py-2.5 text-sm font-medium text-gray-700 rounded-lg hover:bg-gray-100 transition-colors" active-class="bg-blue-50 text-blue-600 hover:bg-blue-50" @click="closeSidebarOnMobile">
                <svg class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M8 10h.01M12 10h.01M16 10h.01M9 16H5a2 2 0 01-2-2V6a2 2 0 012-2h14a2 2 0 012 2v8a2 2 0 01-2 2h-5l-5 5v-5z" />
                </svg>
                <span class="ml-3">Conversations</span>
              </router-link>

              <router-link v-if="canAccess(['platform_admin', 'owner', 'branch_manager'], ['view_crm_customers'])" to="/crm/reports" class="flex items-center px-3 py-2.5 text-sm font-medium text-gray-700 rounded-lg hover:bg-gray-100 transition-colors" active-class="bg-blue-50 text-blue-600 hover:bg-blue-50" @click="closeSidebarOnMobile">
                <svg class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 19v-6a2 2 0 00-2-2H5a2 2 0 00-2 2v6a2 2 0 002 2h2a2 2 0 002-2zm0 0V9a2 2 0 012-2h2a2 2 0 012 2v10m-6 0a2 2 0 002 2h2a2 2 0 002-2m0 0V5a2 2 0 012-2h2a2 2 0 012 2v14a2 2 0 01-2 2h-2a2 2 0 01-2-2z" />
                </svg>
                <span class="ml-3">Reports</span>
              </router-link>
            </div>

            <!-- ── SUPPLY CHAIN ── -->
            <div v-if="canAccess(['platform_admin', 'owner', 'branch_manager', 'clinic_admin', 'clinic_manager'], ['view_scm_suppliers', 'view_scm_purchase_orders', 'view_scm_stock_movements'])" class="mt-4 pt-4 border-t border-gray-200">
              <p class="px-3 mb-1 text-xs font-semibold text-gray-400 uppercase tracking-wider">Supply Chain</p>

              <router-link v-if="canAccess(['platform_admin', 'owner', 'branch_manager', 'clinic_admin', 'clinic_manager'], ['view_scm_suppliers'])" to="/scm" class="flex items-center px-3 py-2.5 text-sm font-medium text-gray-700 rounded-lg hover:bg-gray-100 transition-colors" active-class="bg-blue-50 text-blue-600 hover:bg-blue-50" @click="closeSidebarOnMobile">
                <svg class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 6a2 2 0 012-2h2a2 2 0 012 2v2a2 2 0 01-2 2H6a2 2 0 01-2-2V6zM14 6a2 2 0 012-2h2a2 2 0 012 2v2a2 2 0 01-2 2h-2a2 2 0 01-2-2V6zM4 16a2 2 0 012-2h2a2 2 0 012 2v2a2 2 0 01-2 2H6a2 2 0 01-2-2v-2zM14 16a2 2 0 012-2h2a2 2 0 012 2v2a2 2 0 01-2 2h-2a2 2 0 01-2-2v-2z" />
                </svg>
                <span class="ml-3">Dashboard</span>
              </router-link>

              <router-link v-if="canAccess(['platform_admin', 'owner', 'branch_manager', 'clinic_admin', 'clinic_manager'], ['view_scm_suppliers'])" to="/scm/suppliers" class="flex items-center px-3 py-2.5 text-sm font-medium text-gray-700 rounded-lg hover:bg-gray-100 transition-colors" active-class="bg-blue-50 text-blue-600 hover:bg-blue-50" @click="closeSidebarOnMobile">
                <svg class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M8 14v3m4-3v3m4-3v3M3 21h18M3 10h18M3 7l9-4 9 4M4 10h16v11H4V10z" />
                </svg>
                <span class="ml-3">Suppliers</span>
              </router-link>

              <router-link v-if="canAccess(['platform_admin', 'owner', 'branch_manager', 'clinic_admin', 'clinic_manager'], ['view_scm_purchase_orders'])" to="/scm/purchase-orders" class="flex items-center px-3 py-2.5 text-sm font-medium text-gray-700 rounded-lg hover:bg-gray-100 transition-colors" active-class="bg-blue-50 text-blue-600 hover:bg-blue-50" @click="closeSidebarOnMobile">
                <svg class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5H7a2 2 0 00-2 2v12a2 2 0 002 2h10a2 2 0 002-2V7a2 2 0 00-2-2h-2M9 5a2 2 0 002 2h2a2 2 0 002-2M9 5a2 2 0 012-2h2a2 2 0 012 2" />
                </svg>
                <span class="ml-3">Purchase Orders</span>
              </router-link>

              <router-link v-if="canAccess(['platform_admin', 'owner', 'branch_manager', 'clinic_admin', 'clinic_manager'], ['view_scm_stock_movements'])" to="/scm/stock-movements" class="flex items-center px-3 py-2.5 text-sm font-medium text-gray-700 rounded-lg hover:bg-gray-100 transition-colors" active-class="bg-blue-50 text-blue-600 hover:bg-blue-50" @click="closeSidebarOnMobile">
                <svg class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M7 16V4m0 0L3 8m4-4l4 4m6 0v12m0 0l4-4m-4 4l-4-4" />
                </svg>
                <span class="ml-3">Stock Movements</span>
              </router-link>

              <router-link v-if="canAccess(['platform_admin', 'owner', 'branch_manager', 'clinic_admin', 'clinic_manager'], ['view_scm_stock_movements'])" to="/scm/low-stock" class="flex items-center px-3 py-2.5 text-sm font-medium text-gray-700 rounded-lg hover:bg-gray-100 transition-colors" active-class="bg-blue-50 text-blue-600 hover:bg-blue-50" @click="closeSidebarOnMobile">
                <svg class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 9v2m0 4h.01M5 19h14a2 2 0 001.84-2.75L13.74 4a2 2 0 00-3.48 0l-7.1 12.25A2 2 0 004.99 19z" />
                </svg>
                <span class="ml-3">Low Stock Summary</span>
              </router-link>

              <router-link v-if="canAccess(['platform_admin', 'owner', 'branch_manager', 'clinic_admin', 'clinic_manager'], ['view_scm_stock_movements'])" to="/scm/reports" class="flex items-center px-3 py-2.5 text-sm font-medium text-gray-700 rounded-lg hover:bg-gray-100 transition-colors" active-class="bg-blue-50 text-blue-600 hover:bg-blue-50" @click="closeSidebarOnMobile">
                <svg class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 19v-6a2 2 0 00-2-2H5a2 2 0 00-2 2v6a2 2 0 002 2h2a2 2 0 002-2zm0 0V9a2 2 0 012-2h2a2 2 0 012 2v10m-6 0a2 2 0 002 2h2a2 2 0 002-2m0 0V5a2 2 0 012-2h2a2 2 0 012 2v14a2 2 0 01-2 2h-2a2 2 0 01-2-2z" />
                </svg>
                <span class="ml-3">Reports</span>
              </router-link>
            </div>

            <!-- ── FINANCE ── -->
            <div v-if="canAccess(['platform_admin', 'owner', 'branch_manager'], ['view_platform_finance', 'view_tenant_finance'])" class="mt-4 pt-4 border-t border-gray-200">
              <p class="px-3 mb-1 text-xs font-semibold text-gray-400 uppercase tracking-wider">Finance</p>

              <!-- Platform Finance - Super Admin only -->
              <router-link v-if="hasRole('platform_admin')" to="/platform/finance" class="flex items-center px-3 py-2.5 text-sm font-medium text-gray-700 rounded-lg hover:bg-gray-100 transition-colors" active-class="bg-blue-50 text-blue-600 hover:bg-blue-50" @click="closeSidebarOnMobile">
                <svg class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8c-1.657 0-3 .895-3 2s1.343 2 3 2 3 .895 3 2-1.343 2-3 2m0-8c1.11 0 2.08.402 2.599 1M12 8V7m0 1v8m0 0v1m0-1c-1.11 0-2.08-.402-2.599-1M21 12a9 9 0 11-18 0 9 9 0 0118 0z" />
                </svg>
                <span class="ml-3">Platform Finance</span>
              </router-link>

              <!-- Platform Settings - Super Admin only -->
              <router-link v-if="hasRole('platform_admin')" to="/platform/settings" class="flex items-center px-3 py-2.5 text-sm font-medium text-gray-700 rounded-lg hover:bg-gray-100 transition-colors" active-class="bg-blue-50 text-blue-600 hover:bg-blue-50" @click="closeSidebarOnMobile">
                <svg class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M10.325 4.317c.426-1.756 2.924-1.756 3.35 0a1.724 1.724 0 002.573 1.066c1.543-.94 3.31.826 2.37 2.37a1.724 1.724 0 001.066 2.573c1.756.426 1.756 2.924 0 3.35a1.724 1.724 0 00-1.066 2.573c.94 1.543-.826 3.31-2.37 2.37a1.724 1.724 0 00-2.573 1.066c-.426 1.756-2.924 1.756-3.35 0a1.724 1.724 0 00-2.573-1.066c-1.543.94-3.31-.826-2.37-2.37a1.724 1.724 0 00-1.066-2.573c-1.756-.426-1.756-2.924 0-3.35a1.724 1.724 0 001.066-2.573c-.94-1.543.826-3.31 2.37-2.37.996.608 2.296.07 2.572-1.065z" />
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 12a3 3 0 11-6 0 3 3 0 016 0z" />
                </svg>
                <span class="ml-3">Platform Settings</span>
              </router-link>

              <!-- Platform Subscriptions - Super Admin only -->
              <router-link v-if="hasRole('platform_admin')" to="/platform/subscriptions" class="flex items-center px-3 py-2.5 text-sm font-medium text-gray-700 rounded-lg hover:bg-gray-100 transition-colors" active-class="bg-blue-50 text-blue-600 hover:bg-blue-50" @click="closeSidebarOnMobile">
                <svg class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5H7a2 2 0 00-2 2v12a2 2 0 002 2h10a2 2 0 002-2V7a2 2 0 00-2-2h-2M9 5a2 2 0 002 2h2a2 2 0 002-2M9 5a2 2 0 012-2h2a2 2 0 012 2m-3 7h3m-3 4h3m-6-4h.01M9 16h.01" />
                </svg>
                <span class="ml-3">Subscriptions</span>
              </router-link>

              <!-- Tenant Finance - Owner / Clinic Admin -->
              <router-link v-if="canAccess(['owner', 'branch_manager'], ['view_tenant_finance'])" to="/finance" class="flex items-center px-3 py-2.5 text-sm font-medium text-gray-700 rounded-lg hover:bg-gray-100 transition-colors" active-class="bg-blue-50 text-blue-600 hover:bg-blue-50" @click="closeSidebarOnMobile">
                <svg class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 19v-6a2 2 0 00-2-2H5a2 2 0 00-2 2v6a2 2 0 002 2h2a2 2 0 002-2zm0 0V9a2 2 0 012-2h2a2 2 0 012 2v10m-6 0a2 2 0 002 2h2a2 2 0 002-2m0 0V5a2 2 0 012-2h2a2 2 0 012 2v14a2 2 0 01-2 2h-2a2 2 0 01-2-2z" />
                </svg>
                <span class="ml-3">Finance</span>
              </router-link>

              <!-- Subscription Plan - Owner only -->
              <router-link v-if="hasRole('owner')" to="/finance/subscription" class="flex items-center px-3 py-2.5 text-sm font-medium text-gray-700 rounded-lg hover:bg-gray-100 transition-colors" active-class="bg-blue-50 text-blue-600 hover:bg-blue-50" @click="closeSidebarOnMobile">
                <svg class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 3v4M3 5h4M6 17v4m-2-2h4m5-16l2.286 6.857L21 12l-5.714 2.143L13 21l-2.286-6.857L5 12l5.714-2.143L13 3z" />
                </svg>
                <span class="ml-3">Subscription Plan</span>
              </router-link>
            </div>

            <!-- ── HR & PAYROLL ── -->
            <div v-if="canAccess(['platform_admin', 'owner', 'branch_manager', 'dermatologist', 'staff'], ['view_hr_employees', 'view_hr_positions', 'view_hr_job_postings', 'view_hr_attendance', 'clock_in_out', 'view_hr_leaves', 'request_leave', 'view_hr_payroll', 'view_own_payslips'])" class="mt-4 pt-4 border-t border-gray-200">
              <p class="px-3 mb-1 text-xs font-semibold text-gray-400 uppercase tracking-wider">HR & Payroll</p>

              <!-- HR Dashboard -->
              <router-link v-if="canAccess(['platform_admin', 'owner', 'branch_manager'], ['view_hr_employees'])" to="/hr" class="flex items-center px-3 py-2.5 text-sm font-medium text-gray-700 rounded-lg hover:bg-gray-100 transition-colors" active-class="bg-blue-50 text-blue-600 hover:bg-blue-50" @click="closeSidebarOnMobile">
                <svg class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 21V5a2 2 0 00-2-2H7a2 2 0 00-2 2v16m14 0h2m-2 0h-5m-9 0H3m2 0h5M9 7h1m-1 4h1m4-4h1m-1 4h1m-5 10v-5a1 1 0 011-1h2a1 1 0 011 1v5m-4 0h4" />
                </svg>
                <span class="ml-3">HR Dashboard</span>
              </router-link>

              <!-- ─ People ─ -->
              <p v-if="canAccess(['platform_admin', 'owner', 'branch_manager'], ['manage_clinic_staff', 'view_hr_employees', 'view_hr_positions', 'view_hr_job_postings'])" class="px-3 mt-3 mb-1 text-[10px] font-semibold text-gray-300 uppercase tracking-wider">People</p>

              <router-link v-if="canAccess(['platform_admin', 'owner', 'branch_manager'], ['manage_clinic_staff', 'view_hr_employees'])" to="/hr/employees" class="flex items-center px-3 py-2 text-sm font-medium text-gray-700 rounded-lg hover:bg-gray-100 transition-colors" active-class="bg-blue-50 text-blue-600 hover:bg-blue-50" @click="closeSidebarOnMobile">
                <svg class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17 20h5v-2a3 3 0 00-5.356-1.857M17 20H7m10 0v-2c0-.656-.126-1.283-.356-1.857M7 20H2v-2a3 3 0 015.356-1.857M7 20v-2c0-.656.126-1.283.356-1.857m0 0a5.002 5.002 0 019.288 0M15 7a3 3 0 11-6 0 3 3 0 016 0zm6 3a2 2 0 11-4 0 2 2 0 014 0zM7 10a2 2 0 11-4 0 2 2 0 014 0z" />
                </svg>
                <span class="ml-3">Employees</span>
              </router-link>

              <router-link v-if="canAccess(['platform_admin', 'owner', 'branch_manager'], ['view_hr_positions'])" to="/hr/positions" class="flex items-center px-3 py-2 text-sm font-medium text-gray-700 rounded-lg hover:bg-gray-100 transition-colors" active-class="bg-blue-50 text-blue-600 hover:bg-blue-50" @click="closeSidebarOnMobile">
                <svg class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M21 13.255A23.931 23.931 0 0112 15c-3.183 0-6.22-.62-9-1.745M16 6V4a2 2 0 00-2-2h-4a2 2 0 00-2 2v2m4 6h.01M5 20h14a2 2 0 002-2V8a2 2 0 00-2-2H5a2 2 0 00-2 2v10a2 2 0 002 2z" />
                </svg>
                <span class="ml-3">Positions</span>
              </router-link>

              <router-link v-if="canAccess(['platform_admin', 'owner', 'branch_manager'], ['view_hr_schedules', 'manage_hr_schedules'])" to="/hr/work-schedules" class="flex items-center px-3 py-2 text-sm font-medium text-gray-700 rounded-lg hover:bg-gray-100 transition-colors" active-class="bg-blue-50 text-blue-600 hover:bg-blue-50" @click="closeSidebarOnMobile">
                <svg class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8v4l3 3m6-3a9 9 0 11-18 0 9 9 0 0118 0z" />
                </svg>
                <span class="ml-3">Work Schedules</span>
              </router-link>

              <router-link v-if="canAccess(['platform_admin', 'owner', 'branch_manager'], ['view_hr_job_postings'])" to="/hr/recruitment" class="flex items-center px-3 py-2 text-sm font-medium text-gray-700 rounded-lg hover:bg-gray-100 transition-colors" active-class="bg-blue-50 text-blue-600 hover:bg-blue-50" @click="closeSidebarOnMobile">
                <svg class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M21 13.255A23.931 23.931 0 0112 15c-3.183 0-6.22-.62-9-1.745M16 6V4a2 2 0 00-2-2h-4a2 2 0 00-2 2v2m4 6h.01M5 20h14a2 2 0 002-2V8a2 2 0 00-2-2H5a2 2 0 00-2 2v10a2 2 0 002 2z" />
                </svg>
                <span class="ml-3">Recruitment</span>
              </router-link>

              <router-link v-if="canAccess(['platform_admin', 'owner', 'branch_manager'], ['view_hr_interviews'])" to="/hr/interviews" class="flex items-center px-3 py-2 text-sm font-medium text-gray-700 rounded-lg hover:bg-gray-100 transition-colors" active-class="bg-blue-50 text-blue-600 hover:bg-blue-50" @click="closeSidebarOnMobile">
                <svg class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M8 7V3m8 4V3m-9 8h10M5 21h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v12a2 2 0 002 2z" />
                </svg>
                <span class="ml-3">Interviews</span>
              </router-link>

              <!-- ─ Time & Leave ─ -->
              <p v-if="canAccess(['platform_admin', 'owner', 'branch_manager', 'dermatologist', 'staff'], ['view_hr_attendance', 'clock_in_out', 'view_hr_leaves', 'request_leave', 'view_clinic_holidays'])" class="px-3 mt-3 mb-1 text-[10px] font-semibold text-gray-300 uppercase tracking-wider">Time & Leave</p>

              <router-link v-if="canAccess(['platform_admin', 'owner', 'branch_manager', 'dermatologist', 'staff'], ['clock_in_out'])" to="/hr/attendance/clock" class="flex items-center px-3 py-2 text-sm font-medium text-gray-700 rounded-lg hover:bg-gray-100 transition-colors" active-class="bg-blue-50 text-blue-600 hover:bg-blue-50" @click="closeSidebarOnMobile">
                <svg class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M11.933 12.8a1 1 0 000-1.6L6.6 7.2A1 1 0 005 8v8a1 1 0 001.6.8l5.333-4zM19.933 12.8a1 1 0 000-1.6l-5.333-4A1 1 0 0013 8v8a1 1 0 001.6.8l5.333-4z" />
                </svg>
                <span class="ml-3">Clock In / Out</span>
              </router-link>

              <router-link v-if="canAccess(['platform_admin', 'owner', 'branch_manager', 'dermatologist', 'staff'], ['clock_in_out'])" to="/hr/attendance/my" class="flex items-center px-3 py-2 text-sm font-medium text-gray-700 rounded-lg hover:bg-gray-100 transition-colors" active-class="bg-blue-50 text-blue-600 hover:bg-blue-50" @click="closeSidebarOnMobile">
                <svg class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5H7a2 2 0 00-2 2v12a2 2 0 002 2h10a2 2 0 002-2V7a2 2 0 00-2-2h-2M9 5a2 2 0 002 2h2a2 2 0 002-2M9 5a2 2 0 012-2h2a2 2 0 012 2" />
                </svg>
                <span class="ml-3">My Attendance</span>
              </router-link>

              <router-link v-if="canAccess(['platform_admin', 'owner', 'branch_manager', 'dermatologist'], ['view_hr_attendance'])" to="/hr/attendance" class="flex items-center px-3 py-2 text-sm font-medium text-gray-700 rounded-lg hover:bg-gray-100 transition-colors" active-class="bg-blue-50 text-blue-600 hover:bg-blue-50" @click="closeSidebarOnMobile">
                <svg class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8v4l3 3m6-3a9 9 0 11-18 0 9 9 0 0118 0z" />
                </svg>
                <span class="ml-3">Attendance Records</span>
              </router-link>

              <router-link v-if="canAccess(['platform_admin', 'owner', 'branch_manager', 'dermatologist', 'staff'], ['request_leave'])" to="/hr/leave/request" class="flex items-center px-3 py-2 text-sm font-medium text-gray-700 rounded-lg hover:bg-gray-100 transition-colors" active-class="bg-blue-50 text-blue-600 hover:bg-blue-50" @click="closeSidebarOnMobile">
                <svg class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 9v3m0 0v3m0-3h3m-3 0H9m12 0a9 9 0 11-18 0 9 9 0 0118 0z" />
                </svg>
                <span class="ml-3">Request Leave</span>
              </router-link>

              <router-link v-if="canAccess(['platform_admin', 'owner', 'branch_manager', 'dermatologist', 'staff'], ['request_leave'])" to="/hr/leave/my" class="flex items-center px-3 py-2 text-sm font-medium text-gray-700 rounded-lg hover:bg-gray-100 transition-colors" active-class="bg-blue-50 text-blue-600 hover:bg-blue-50" @click="closeSidebarOnMobile">
                <svg class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z" />
                </svg>
                <span class="ml-3">My Leaves</span>
              </router-link>

              <router-link v-if="canAccess(['platform_admin', 'owner', 'branch_manager', 'dermatologist'], ['view_hr_leaves', 'manage_hr_leaves'])" to="/hr/leaves" class="flex items-center px-3 py-2 text-sm font-medium text-gray-700 rounded-lg hover:bg-gray-100 transition-colors" active-class="bg-blue-50 text-blue-600 hover:bg-blue-50" @click="closeSidebarOnMobile">
                <svg class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M8 7V3m8 4V3m-9 8h10M5 21h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v12a2 2 0 002 2z" />
                </svg>
                <span class="ml-3">Leave Management</span>
              </router-link>

              <router-link v-if="canAccess(['platform_admin', 'owner', 'branch_manager'], ['view_hr_leave_types'])" to="/hr/leave-types" class="flex items-center px-3 py-2 text-sm font-medium text-gray-700 rounded-lg hover:bg-gray-100 transition-colors" active-class="bg-blue-50 text-blue-600 hover:bg-blue-50" @click="closeSidebarOnMobile">
                <svg class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M7 7h.01M7 3h5c.512 0 1.024.195 1.414.586l7 7a2 2 0 010 2.828l-7 7a2 2 0 01-2.828 0l-7-7A2 2 0 013 12V7a4 4 0 014-4z" />
                </svg>
                <span class="ml-3">Leave Types</span>
              </router-link>

              <router-link v-if="canAccess(['platform_admin', 'owner', 'branch_manager'], ['manage_hr_leaves'])" to="/hr/leave-balances" class="flex items-center px-3 py-2 text-sm font-medium text-gray-700 rounded-lg hover:bg-gray-100 transition-colors" active-class="bg-blue-50 text-blue-600 hover:bg-blue-50" @click="closeSidebarOnMobile">
                <svg class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 7h6m0 10v-3m-3 3h.01M9 17h.01M9 14h.01M12 14h.01M15 11h.01M12 11h.01M9 11h.01M7 21h10a2 2 0 002-2V5a2 2 0 00-2-2H7a2 2 0 00-2 2v14a2 2 0 002 2z" />
                </svg>
                <span class="ml-3">Leave Balances</span>
              </router-link>

              <router-link v-if="canAccess(['platform_admin', 'owner', 'branch_manager'], ['view_clinic_holidays'])" to="/hr/holidays" class="flex items-center px-3 py-2 text-sm font-medium text-gray-700 rounded-lg hover:bg-gray-100 transition-colors" active-class="bg-blue-50 text-blue-600 hover:bg-blue-50" @click="closeSidebarOnMobile">
                <svg class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M8 7V3m8 4V3m-9 8h10M5 21h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v12a2 2 0 002 2z" />
                </svg>
                <span class="ml-3">Clinic Holidays</span>
              </router-link>

              <!-- ─ Compensation ─ -->
              <p v-if="canAccess(['platform_admin', 'owner', 'branch_manager', 'dermatologist', 'staff'], ['view_hr_payroll', 'view_own_payslips'])" class="px-3 mt-3 mb-1 text-[10px] font-semibold text-gray-300 uppercase tracking-wider">Compensation</p>

              <router-link v-if="canAccess(['platform_admin', 'owner', 'branch_manager'], ['view_hr_payroll'])" to="/hr/payroll" class="flex items-center px-3 py-2 text-sm font-medium text-gray-700 rounded-lg hover:bg-gray-100 transition-colors" active-class="bg-blue-50 text-blue-600 hover:bg-blue-50" @click="closeSidebarOnMobile">
                <svg class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17 9V7a2 2 0 00-2-2H5a2 2 0 00-2 2v6a2 2 0 002 2h2m2 4h10a2 2 0 002-2v-6a2 2 0 00-2-2H9a2 2 0 00-2 2v6a2 2 0 002 2zm7-5a2 2 0 11-4 0 2 2 0 014 0z" />
                </svg>
                <span class="ml-3">Payroll</span>
              </router-link>

              <router-link v-if="canAccess(['platform_admin', 'owner'], ['manage_hr_payroll_config'])" to="/hr/payroll-config" class="flex items-center px-3 py-2 text-sm font-medium text-gray-700 rounded-lg hover:bg-gray-100 transition-colors" active-class="bg-blue-50 text-blue-600 hover:bg-blue-50" @click="closeSidebarOnMobile">
                <svg class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M10.325 4.317c.426-1.756 2.924-1.756 3.35 0a1.724 1.724 0 002.573 1.066c1.543-.94 3.31.826 2.37 2.37a1.724 1.724 0 001.066 2.573c1.756.426 1.756 2.924 0 3.35a1.724 1.724 0 00-1.066 2.573c.94 1.543-.826 3.31-2.37 2.37a1.724 1.724 0 00-2.573 1.066c-.426 1.756-2.924 1.756-3.35 0a1.724 1.724 0 00-2.573-1.066c-1.543.94-3.31-.826-2.37-2.37a1.724 1.724 0 00-1.066-2.573c-1.756-.426-1.756-2.924 0-3.35a1.724 1.724 0 001.066-2.573c-.94-1.543.826-3.31 2.37-2.37.996.608 2.296.07 2.572-1.065z" />
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 12a3 3 0 11-6 0 3 3 0 016 0z" />
                </svg>
                <span class="ml-3">Payroll Config</span>
              </router-link>

              <router-link v-if="canAccess(['platform_admin', 'owner', 'branch_manager'], ['view_hr_salary_components'])" to="/hr/salary-components" class="flex items-center px-3 py-2 text-sm font-medium text-gray-700 rounded-lg hover:bg-gray-100 transition-colors" active-class="bg-blue-50 text-blue-600 hover:bg-blue-50" @click="closeSidebarOnMobile">
                <svg class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8c-1.657 0-3 .895-3 2s1.343 2 3 2 3 .895 3 2-1.343 2-3 2m0-8c1.11 0 2.08.402 2.599 1M12 8V7m0 1v8m0 0v1m0-1c-1.11 0-2.08-.402-2.599-1M21 12a9 9 0 11-18 0 9 9 0 0118 0z" />
                </svg>
                <span class="ml-3">Salary Components</span>
              </router-link>

              <router-link v-if="canAccess(['platform_admin', 'owner', 'branch_manager', 'dermatologist', 'staff'], ['view_own_payslips'])" to="/hr/my-payslips" class="flex items-center px-3 py-2 text-sm font-medium text-gray-700 rounded-lg hover:bg-gray-100 transition-colors" active-class="bg-blue-50 text-blue-600 hover:bg-blue-50" @click="closeSidebarOnMobile">
                <svg class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z" />
                </svg>
                <span class="ml-3">My Payslips</span>
              </router-link>

              <!-- ─ HR Admin ─ -->
              <p v-if="canAccess(['platform_admin', 'owner'], ['view_approval_hierarchy'])" class="px-3 mt-3 mb-1 text-[10px] font-semibold text-gray-300 uppercase tracking-wider">HR Admin</p>

              <router-link v-if="canAccess(['platform_admin', 'owner'], ['view_approval_hierarchy'])" to="/hr/approval-hierarchy" class="flex items-center px-3 py-2 text-sm font-medium text-gray-700 rounded-lg hover:bg-gray-100 transition-colors" active-class="bg-blue-50 text-blue-600 hover:bg-blue-50" @click="closeSidebarOnMobile">
                <svg class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5H7a2 2 0 00-2 2v12a2 2 0 002 2h10a2 2 0 002-2V7a2 2 0 00-2-2h-2M9 5a2 2 0 002 2h2a2 2 0 002-2M9 5a2 2 0 012-2h2a2 2 0 012 2m-6 9l2 2 4-4" />
                </svg>
                <span class="ml-3">Approval Hierarchy</span>
              </router-link>
            </div>

            <!-- ── SUPPORT ── -->
            <div v-if="hasPermission('view_support_tickets') || hasPermission('create_support_ticket') || hasPermission('view_own_support_tickets')" class="mt-4 pt-4 border-t border-gray-200">
              <p class="px-3 mb-1 text-xs font-semibold text-gray-400 uppercase tracking-wider">Support</p>

              <router-link v-if="hasPermission('view_support_tickets')" to="/support/tickets" class="flex items-center px-3 py-2.5 text-sm font-medium text-gray-700 rounded-lg hover:bg-gray-100 transition-colors" active-class="bg-blue-50 text-blue-600 hover:bg-blue-50" @click="closeSidebarOnMobile">
                <svg class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M18.364 5.636l-3.536 3.536m0 5.656l3.536 3.536M9.172 9.172L5.636 5.636m3.536 9.192l-3.536 3.536M21 12a9 9 0 11-18 0 9 9 0 0118 0zm-5 0a4 4 0 11-8 0 4 4 0 018 0z" />
                </svg>
                <span class="ml-3">Support Tickets</span>
              </router-link>

              <router-link v-if="!hasRole('platform_admin') && (hasPermission('create_support_ticket') || hasPermission('view_own_support_tickets'))" to="/support/my-tickets" class="flex items-center px-3 py-2.5 text-sm font-medium text-gray-700 rounded-lg hover:bg-gray-100 transition-colors" active-class="bg-blue-50 text-blue-600 hover:bg-blue-50" @click="closeSidebarOnMobile">
                <svg class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M7 8h10M7 12h4m1 8l-4-4H5a2 2 0 01-2-2V6a2 2 0 012-2h14a2 2 0 012 2v8a2 2 0 01-2 2h-3l-4 4z" />
                </svg>
                <span class="ml-3">My Tickets</span>
              </router-link>
            </div>

            <!-- ── ADMINISTRATION ── -->
            <div v-if="canAccess(['platform_admin', 'owner', 'branch_manager'], ['view_audit_logs'])" class="mt-4 pt-4 border-t border-gray-200">
              <p class="px-3 mb-1 text-xs font-semibold text-gray-400 uppercase tracking-wider">Administration</p>

              <!-- Tenants Management - Super Admin only -->
              <router-link v-if="hasRole('platform_admin')" to="/tenants" class="flex items-center px-3 py-2.5 text-sm font-medium text-gray-700 rounded-lg hover:bg-gray-100 transition-colors" active-class="bg-blue-50 text-blue-600 hover:bg-blue-50" @click="closeSidebarOnMobile">
                <svg class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 21V5a2 2 0 00-2-2H7a2 2 0 00-2 2v16m14 0h2m-2 0h-5m-9 0H3m2 0h5M9 7h1m-1 4h1m4-4h1m-1 4h1m-5 10v-5a1 1 0 011-1h2a1 1 0 011 1v5m-4 0h4" />
                </svg>
                <span class="ml-3">Tenants</span>
              </router-link>

              <!-- Credential Reviews - Super Admin only -->
              <router-link v-if="hasRole('platform_admin')" to="/credentials" class="flex items-center px-3 py-2.5 text-sm font-medium text-gray-700 rounded-lg hover:bg-gray-100 relative transition-colors" active-class="bg-blue-50 text-blue-600 hover:bg-blue-50" @click="closeSidebarOnMobile">
                <svg class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m5.618-4.016A11.955 11.955 0 0112 2.944a11.955 11.955 0 01-8.618 3.04A12.02 12.02 0 003 9c0 5.591 3.824 10.29 9 11.622 5.176-1.332 9-6.03 9-11.622 0-1.042-.133-2.052-.382-3.016z" />
                </svg>
                <span class="ml-3">Credential Reviews</span>
                <span v-if="pendingCount > 0" class="ml-auto inline-flex items-center justify-center px-2 py-0.5 text-xs font-bold text-white bg-red-500 rounded-full">{{ pendingCount }}</span>
              </router-link>

              <!-- Roles & Permissions - Super Admin only -->
              <router-link v-if="hasRole('platform_admin')" to="/roles" class="flex items-center px-3 py-2.5 text-sm font-medium text-gray-700 rounded-lg hover:bg-gray-100 transition-colors" active-class="bg-blue-50 text-blue-600 hover:bg-blue-50" @click="closeSidebarOnMobile">
                <svg class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 15v2m-6 4h12a2 2 0 002-2v-6a2 2 0 00-2-2H6a2 2 0 00-2 2v6a2 2 0 002 2zm10-10V7a4 4 0 00-8 0v4h8z" />
                </svg>
                <span class="ml-3">Roles & Permissions</span>
              </router-link>

              <!-- Audit Logs - Super Admin, Owner, Clinic Admin -->
              <router-link v-if="canAccess(['platform_admin', 'owner', 'branch_manager'], ['view_audit_logs'])" to="/audit-logs" class="flex items-center px-3 py-2.5 text-sm font-medium text-gray-700 rounded-lg hover:bg-gray-100 transition-colors" active-class="bg-blue-50 text-blue-600 hover:bg-blue-50" @click="closeSidebarOnMobile">
                <svg class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z" />
                </svg>
                <span class="ml-3">Audit Logs</span>
              </router-link>
            </div>
          </template>
        </nav>
        
        <!-- User Profile -->
        <div class="p-4 border-t border-gray-200">
          <!-- Owner-Dermatologist Rejected Credentials Alert -->
          <div v-if="authStore.ownerDermatologistNeedsAction" class="mx-0 mb-2 p-2 bg-red-50 border border-red-200 rounded-lg">
            <p class="text-xs text-red-800 font-medium">Dermatologist credentials rejected</p>
            <router-link to="/owner/dermatologist-credentials" class="text-xs text-red-600 hover:text-red-800 underline">Resubmit credentials &rarr;</router-link>
          </div>

          <!-- Credential Alert for Dermatologists -->
          <router-link
            v-if="authStore.needsCredentialSubmission"
            to="/credential-submission"
            class="flex items-center gap-2 p-3 mb-3 bg-amber-50 border border-amber-200 rounded-lg hover:bg-amber-100 transition-colors"
          >
            <div class="p-1.5 bg-amber-100 rounded-full">
              <svg class="h-4 w-4 text-amber-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 9v2m0 4h.01m-6.938 4h13.856c1.54 0 2.502-1.667 1.732-3L13.732 4c-.77-1.333-2.694-1.333-3.464 0L3.34 16c-.77 1.333.192 3 1.732 3z" />
              </svg>
            </div>
            <div class="flex-1 min-w-0">
              <p class="text-xs font-medium text-amber-800">Verification Required</p>
              <p class="text-xs text-amber-600">Submit credentials to get verified</p>
            </div>
            <svg class="h-4 w-4 text-amber-500" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5l7 7-7 7" />
            </svg>
          </router-link>

          <div class="flex items-center mb-3 user-profile-section">
            <div class="flex-shrink-0 relative user-avatar">
              <div class="h-10 w-10 rounded-full bg-gradient-to-br from-blue-500 to-blue-600 flex items-center justify-center shadow-sm">
                <span class="text-white font-semibold text-sm">{{ userInitials }}</span>
              </div>
              <!-- Unverified indicator dot -->
              <span
                v-if="authStore.needsCredentialSubmission"
                class="absolute -top-0.5 -right-0.5 h-3.5 w-3.5 bg-amber-500 border-2 border-white rounded-full"
                title="Unverified"
              ></span>
              <!-- Owner-Dermatologist pending/rejected indicator dot -->
              <span
                v-else-if="authStore.isOwnerDermatologist && !authStore.isOwnerDermatologistVerified && authStore.ownerDermatologistStatus !== 'none'"
                class="absolute -top-0.5 -right-0.5 h-3.5 w-3.5 bg-amber-500 border-2 border-white rounded-full"
                :title="authStore.ownerDermatologistStatus === 'rejected' ? 'Dermatologist credentials rejected' : 'Dermatologist verification pending'"
              ></span>
            </div>
            <div class="ml-3 flex-1 min-w-0 user-profile-details">
              <p class="text-sm font-medium text-gray-900 truncate">{{ authStore.user?.name }}</p>
              <div class="flex items-center gap-1.5 flex-wrap">
                <p class="text-xs text-gray-500 capitalize">{{ userRoleDisplay }}</p>
                <!-- Clinic/Branch tag -->
                <span v-if="userClinicName" class="inline-flex items-center px-1.5 py-0.5 text-xs font-medium bg-blue-50 text-blue-700 rounded truncate max-w-[120px]" :title="userClinicName">
                  {{ userClinicName }}
                </span>
                <!-- Unverified badge -->
                <span
                  v-if="authStore.needsCredentialSubmission"
                  class="inline-flex items-center px-1.5 py-0.5 text-xs font-medium bg-amber-100 text-amber-700 rounded"
                >
                  Unverified
                </span>
              </div>
              <!-- Owner-Dermatologist Status Badges -->
              <template v-if="authStore.isOwnerDermatologist">
                <!-- Pending / Under Review -->
                <span v-if="authStore.ownerDermatologistStatus === 'pending' || authStore.ownerDermatologistStatus === 'under_review'" class="inline-flex items-center px-2 py-0.5 rounded-full text-xs font-medium bg-amber-100 text-amber-800">
                  <svg class="w-3 h-3 mr-1" fill="currentColor" viewBox="0 0 20 20"><path fill-rule="evenodd" d="M10 18a8 8 0 100-16 8 8 0 000 16zm1-12a1 1 0 10-2 0v4a1 1 0 00.293.707l2.828 2.829a1 1 0 101.415-1.415L11 9.586V6z" clip-rule="evenodd"/></svg>
                  Derma Pending
                </span>
                <!-- Rejected -->
                <router-link v-else-if="authStore.ownerDermatologistStatus === 'rejected'" to="/owner/dermatologist-credentials" class="inline-flex items-center px-2 py-0.5 rounded-full text-xs font-medium bg-red-100 text-red-800 hover:bg-red-200 cursor-pointer">
                  <svg class="w-3 h-3 mr-1" fill="currentColor" viewBox="0 0 20 20"><path fill-rule="evenodd" d="M10 18a8 8 0 100-16 8 8 0 000 16zM8.707 7.293a1 1 0 00-1.414 1.414L8.586 10l-1.293 1.293a1 1 0 101.414 1.414L10 11.414l1.293 1.293a1 1 0 001.414-1.414L11.414 10l1.293-1.293a1 1 0 00-1.414-1.414L10 8.586 8.707 7.293z" clip-rule="evenodd"/></svg>
                  Derma Rejected - Resubmit
                </router-link>
                <!-- Approved -->
                <span v-else-if="authStore.ownerDermatologistStatus === 'approved'" class="inline-flex items-center px-2 py-0.5 rounded-full text-xs font-medium bg-green-100 text-green-800">
                  <svg class="w-3 h-3 mr-1" fill="currentColor" viewBox="0 0 20 20"><path fill-rule="evenodd" d="M10 18a8 8 0 100-16 8 8 0 000 16zm3.707-9.293a1 1 0 00-1.414-1.414L9 10.586 7.707 9.293a1 1 0 00-1.414 1.414l2 2a1 1 0 001.414 0l4-4z" clip-rule="evenodd"/></svg>
                  Verified Dermatologist
                </span>
              </template>
            </div>
          </div>
          <button @click="handleLogout" class="w-full flex items-center justify-center px-3 py-2 text-sm font-medium text-gray-700 bg-gray-100 rounded-lg hover:bg-gray-200 transition-colors">
            <svg class="h-4 w-4" :class="sidebarCollapsed ? '' : 'mr-2'" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17 16l4-4m0 0l-4-4m4 4H7m6 4v1a3 3 0 01-3 3H6a3 3 0 01-3-3V7a3 3 0 013-3h4a3 3 0 013 3v1" />
            </svg>
            <span class="logout-text">Logout</span>
          </button>
        </div>
      </div>
    </div>
    
    <!-- Main Content -->
    <div class="flex-1 flex flex-col min-w-0 min-h-0">
      <!-- Mobile Header -->
      <header class="lg:hidden sticky top-0 z-30 bg-white border-b border-gray-200 px-4 h-16 flex items-center justify-between">
        <button 
          @click="sidebarOpen = true"
          class="p-2 rounded-lg text-gray-500 hover:bg-gray-100"
        >
          <svg class="h-6 w-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 6h16M4 12h16M4 18h16" />
          </svg>
        </button>
        <div class="flex items-center">
          <div class="h-8 w-8 bg-blue-600 rounded-lg flex items-center justify-center">
            <svg class="h-5 w-5 text-white" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m5.618-4.016A11.955 11.955 0 0112 2.944a11.955 11.955 0 01-8.618 3.04A12.02 12.02 0 003 9c0 5.591 3.824 10.29 9 11.622 5.176-1.332 9-6.03 9-11.622 0-1.042-.133-2.052-.382-3.016z" />
            </svg>
          </div>
          <span class="ml-2 text-lg font-bold text-gray-900">DermaApp</span>
        </div>
        <div class="flex items-center space-x-2">
          <!-- Cart icon for patients -->
          <router-link v-if="isPatient" to="/cart" class="p-2 rounded-lg text-gray-500 hover:bg-gray-100 relative">
            <svg class="h-6 w-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M3 3h2l.4 2M7 13h10l4-8H5.4M7 13L5.4 5M7 13l-2.293 2.293c-.63.63-.184 1.707.707 1.707H17m0 0a2 2 0 100 4 2 2 0 000-4zm-8 2a2 2 0 11-4 0 2 2 0 014 0z" />
            </svg>
            <span v-if="cartStore.itemCount > 0" class="absolute -top-1 -right-1 h-5 w-5 text-xs font-bold text-white bg-red-500 rounded-full flex items-center justify-center">
              {{ cartStore.itemCount }}
            </span>
          </router-link>
          <!-- Notifications -->
          <router-link to="/notifications" class="p-2 rounded-lg text-gray-500 hover:bg-gray-100 relative">
            <svg class="h-6 w-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 17h5l-1.405-1.405A2.032 2.032 0 0118 14.158V11a6.002 6.002 0 00-4-5.659V5a2 2 0 10-4 0v.341C7.67 6.165 6 8.388 6 11v3.159c0 .538-.214 1.055-.595 1.436L4 17h5m6 0v1a3 3 0 11-6 0v-1m6 0H9" />
            </svg>
            <span v-if="unreadNotifications > 0" class="absolute -top-1 -right-1 h-5 w-5 text-xs font-bold text-white bg-red-500 rounded-full flex items-center justify-center">
              {{ unreadNotifications > 99 ? '99+' : unreadNotifications }}
            </span>
          </router-link>
        </div>
      </header>
      
      <!-- Tenant Context Banner for Super Admin -->
      <TenantContextBanner v-if="authStore.isSuperAdmin" />
      
      <!-- Page Content -->
      <main class="flex-1 overflow-y-auto">
        <div class="p-4 sm:p-6 lg:p-8">
          <RouterView />
        </div>
      </main>
      
      <!-- Mobile Bottom Navigation for Patients -->
      <MobileBottomNav v-if="isPatient" />
    </div>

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
import { ref, watch, onMounted, onUnmounted, computed } from 'vue'
import { useRouter, useRoute } from 'vue-router'
import { useAuthStore } from '@/stores/auth'
import { useTenantStore } from '@/stores/tenant'
import { consultationService, credentialService, notificationService, supportChatService } from '@/services'
import { useCartStore } from '@/stores/cart'
import { getRoleDisplayName, getRoleDisplayNames } from '@/utils/roleDisplay'
import MobileBottomNav from '@/components/common/MobileBottomNav.vue'
import TenantSelector from '@/components/common/TenantSelector.vue'
import TenantContextBanner from '@/components/common/TenantContextBanner.vue'
import ConfirmDialog from '@/components/common/ConfirmDialog.vue'

const router = useRouter()
const route = useRoute()
const authStore = useAuthStore()
const tenantStore = useTenantStore()
const cartStore = useCartStore()
const sidebarOpen = ref(false)
const sidebarCollapsed = ref(localStorage.getItem('sidebar-collapsed') === 'true')
const pendingCount = ref(0)
const unreadNotifications = ref(0)
const newConsultationsCount = ref(0)
const supportUnreadCount = ref(0)
let intervalId = null

const userInitials = computed(() => {
  const name = authStore.user?.name || ''
  return name.split(' ').map(n => n[0]).join('').toUpperCase().slice(0, 2)
})

const userClinicName = computed(() => {
  // For owners: show owned clinic name
  const ownedClinic = authStore.user?.owned_clinic
  if (ownedClinic?.name) return ownedClinic.name
  // For staff/dermatologist: show first assigned clinic
  const clinics = authStore.user?.clinics
  if (clinics?.length > 0) return clinics[0].name
  // For tenant-based users: show tenant name
  const tenant = authStore.user?.tenant
  if (tenant?.name) return tenant.name
  return null
})

const userRoleDisplay = computed(() => {
  const roles = authStore.user?.roles || []
  const userType = authStore.user?.user_type

  if (roles.length > 0) {
    return getRoleDisplayNames(roles)
  }

  // Fallback to user_type if no Spatie roles
  return getRoleDisplayName(userType)
})

const isPatient = computed(() => {
  const roles = authStore.user?.roles || []
  const userType = authStore.user?.user_type
  // Only show patient navigation if user is ONLY a patient
  return (roles.length === 1 && roles.includes('patient')) || 
         (roles.length === 0 && userType === 'patient')
})

function hasRole(role) {
  const userRoles = authStore.user?.roles || []
  const userType = authStore.user?.user_type
  
  if (Array.isArray(role)) {
    return role.some(r => userRoles.includes(r) || userType === r)
  }
  return userRoles.includes(role) || userType === role
}

function hasPermission(permission) {
  // Users with access_level = 0 bypass all permission checks
  if (authStore.user?.access_level === 0) return true
  if (hasRole('platform_admin')) return true
  
  const userPermissions = authStore.user?.permissions || []
  if (Array.isArray(permission)) {
    return permission.some(p => userPermissions.includes(p))
  }
  return userPermissions.includes(permission)
}

function canAccess(roles, permissions = []) {
  // Users with access_level = 0 can access everything
  if (authStore.user?.access_level === 0) return true
  return hasRole(roles) || (permissions.length > 0 && hasPermission(permissions))
}

function closeSidebarOnMobile() {
  if (window.innerWidth < 1024) {
    sidebarOpen.value = false
  }
}

function toggleSidebarCollapse() {
  sidebarCollapsed.value = !sidebarCollapsed.value
  localStorage.setItem('sidebar-collapsed', sidebarCollapsed.value)
}

const fetchPendingCount = async () => {
  // Allow super_admin role or access_level = 0
  if (!hasRole('platform_admin') && authStore.user?.access_level !== 0) {
    pendingCount.value = 0
    return
  }
  
  try {
    // Fetch both 'pending' and 'under_review' statuses
    const response = await credentialService.getSubmissions({ status: 'pending,under_review', per_page: 1 })
    if (response.success) {
      pendingCount.value = response.meta?.total || 0
    }
  } catch (error) {
    console.error('Error fetching pending count:', error)
  }
}

const fetchUnreadNotifications = async () => {
  try {
    const response = await notificationService.getUnreadCount()
    if (response.success) {
      unreadNotifications.value = response.data?.count || 0
    }
  } catch (error) {
    console.error('Error fetching notification count:', error)
  }
}

const fetchNewConsultationsCount = async () => {
  if (isPatient.value) return
  try {
    const response = await consultationService.getNewCount()
    if (response.success) {
      newConsultationsCount.value = response.data?.count || 0
    }
  } catch (error) {
    // Silently fail - non-critical
  }
}

const fetchSupportUnreadCount = async () => {
  if (!isPatient.value) return
  try {
    const response = await supportChatService.getSupportUnreadCount()
    if (response.success) {
      supportUnreadCount.value = response.data?.count || 0
    }
  } catch (error) {
    console.error('Error fetching support unread count:', error)
  }
}

const showLogoutConfirm = ref(false)

const handleLogout = () => {
  showLogoutConfirm.value = true
}

const confirmLogout = async () => {
  showLogoutConfirm.value = false
  await authStore.logout()
  router.push('/login')
}

// Clear consultation badge immediately when navigating to consultations page
watch(() => route.path, (path) => {
  if (path === '/consultations') {
    newConsultationsCount.value = 0
  }
})

onMounted(() => {
  // Only fetch user once on initial load, not on every route change
  if (!authStore.user?.id) {
    authStore.fetchUser()
  }

  fetchPendingCount()
  fetchUnreadNotifications()
  fetchNewConsultationsCount()
  fetchSupportUnreadCount()
  // Fetch cart for patients
  if (isPatient.value) {
    cartStore.fetchCart()
  }
  intervalId = setInterval(() => {
    fetchPendingCount()
    fetchUnreadNotifications()
    fetchNewConsultationsCount()
    fetchSupportUnreadCount()
  }, 30000)
})

onUnmounted(() => {
  if (intervalId) {
    clearInterval(intervalId)
  }
})
</script>

<style scoped>
/* Hide nav text labels and section headers when sidebar is collapsed on desktop */
@media (min-width: 1024px) {
  .sidebar-collapsed nav span,
  .sidebar-collapsed nav p,
  .sidebar-collapsed .user-profile-details,
  .sidebar-collapsed .logout-text {
    display: none;
  }
  .sidebar-collapsed nav a,
  .sidebar-collapsed nav button,
  .sidebar-collapsed nav .router-link-active {
    justify-content: center;
    padding-left: 0.5rem;
    padding-right: 0.5rem;
  }
  .sidebar-collapsed nav a svg,
  .sidebar-collapsed nav button svg {
    margin-left: 0;
    margin-right: 0;
  }
  .sidebar-collapsed .user-profile-section {
    justify-content: center;
  }
  .sidebar-collapsed .user-profile-section .user-avatar {
    margin: 0 auto;
  }
  .sidebar-collapsed .tenant-selector-collapsed {
    display: none;
  }
}
</style>
