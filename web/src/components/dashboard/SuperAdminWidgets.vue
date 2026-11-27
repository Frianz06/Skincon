<template>
  <div class="space-y-6">
    <!-- Credential Stats -->
    <div v-if="credentials" class="bg-white border border-gray-200 rounded-xl shadow-sm p-6">
      <div class="flex items-center justify-between mb-4">
        <h3 class="text-lg font-semibold text-gray-900">Credential Verification</h3>
        <router-link to="/credentials" class="text-sm text-blue-600 hover:text-blue-700">View All →</router-link>
      </div>
      <div class="grid grid-cols-4 gap-4">
        <div class="text-center p-3 bg-blue-50 rounded-lg">
          <p class="text-2xl font-bold text-blue-600">{{ credentials.total }}</p>
          <p class="text-xs text-gray-600">Total</p>
        </div>
        <div class="text-center p-3 bg-yellow-50 rounded-lg">
          <p class="text-2xl font-bold text-yellow-600">{{ credentials.pending }}</p>
          <p class="text-xs text-gray-600">Pending</p>
        </div>
        <div class="text-center p-3 bg-green-50 rounded-lg">
          <p class="text-2xl font-bold text-green-600">{{ credentials.approved }}</p>
          <p class="text-xs text-gray-600">Approved</p>
        </div>
        <div class="text-center p-3 bg-red-50 rounded-lg">
          <p class="text-2xl font-bold text-red-600">{{ credentials.rejected }}</p>
          <p class="text-xs text-gray-600">Rejected</p>
        </div>
      </div>
      <!-- Recent Submissions -->
      <div v-if="credentials.recent?.length" class="mt-4">
        <h4 class="text-sm font-medium text-gray-700 mb-2">Recent Submissions</h4>
        <div class="space-y-2">
          <div v-for="item in credentials.recent" :key="item.id" class="flex items-center justify-between p-2 bg-gray-50 rounded-lg">
            <span class="text-sm text-gray-900">{{ item.user_name }}</span>
            <span :class="getStatusClass(item.status)" class="px-2 py-1 rounded text-xs font-medium">
              {{ item.status }}
            </span>
          </div>
        </div>
      </div>
    </div>

    <!-- User Stats -->
    <div v-if="users" class="bg-white border border-gray-200 rounded-xl shadow-sm p-6">
      <h3 class="text-lg font-semibold text-gray-900 mb-4">User Statistics</h3>
      <div class="grid grid-cols-5 gap-4">
        <div class="text-center p-3 bg-gray-50 rounded-lg">
          <p class="text-2xl font-bold text-gray-600">{{ users.total }}</p>
          <p class="text-xs text-gray-600">Total Users</p>
        </div>
        <div class="text-center p-3 bg-blue-50 rounded-lg">
          <p class="text-2xl font-bold text-blue-600">{{ users.patients }}</p>
          <p class="text-xs text-gray-600">Patients</p>
        </div>
        <div class="text-center p-3 bg-purple-50 rounded-lg">
          <p class="text-2xl font-bold text-purple-600">{{ users.dermatologists }}</p>
          <p class="text-xs text-gray-600">Dermatologists</p>
        </div>
        <div class="text-center p-3 bg-yellow-50 rounded-lg">
          <p class="text-2xl font-bold text-yellow-600">{{ users.pending_approval }}</p>
          <p class="text-xs text-gray-600">Pending Approval</p>
        </div>
        <div class="text-center p-3 bg-green-50 rounded-lg">
          <p class="text-2xl font-bold text-green-600">{{ users.new_this_week }}</p>
          <p class="text-xs text-gray-600">New This Week</p>
        </div>
      </div>
    </div>

    <!-- Clinic Stats -->
    <div v-if="clinics" class="bg-white border border-gray-200 rounded-xl shadow-sm p-6">
      <div class="flex items-center justify-between mb-4">
        <h3 class="text-lg font-semibold text-gray-900">Clinics</h3>
        <router-link to="/clinics" class="text-sm text-blue-600 hover:text-blue-700">Manage Clinics →</router-link>
      </div>
      <div class="grid grid-cols-3 gap-4">
        <div class="text-center p-3 bg-blue-50 rounded-lg">
          <p class="text-2xl font-bold text-blue-600">{{ clinics.total }}</p>
          <p class="text-xs text-gray-600">Total Clinics</p>
        </div>
        <div class="text-center p-3 bg-green-50 rounded-lg">
          <p class="text-2xl font-bold text-green-600">{{ clinics.active }}</p>
          <p class="text-xs text-gray-600">Active</p>
        </div>
        <div class="text-center p-3 bg-gray-50 rounded-lg">
          <p class="text-2xl font-bold text-gray-500">{{ clinics.inactive }}</p>
          <p class="text-xs text-gray-600">Inactive</p>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
defineProps({
  credentials: Object,
  users: Object,
  clinics: Object,
})

const getStatusClass = (status) => {
  const classes = {
    pending: 'bg-yellow-100 text-yellow-800',
    under_review: 'bg-blue-100 text-blue-800',
    approved: 'bg-green-100 text-green-800',
    rejected: 'bg-red-100 text-red-800',
  }
  return classes[status] || 'bg-gray-100 text-gray-800'
}
</script>
