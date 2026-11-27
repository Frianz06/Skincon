<template>
  <div class="space-y-6">
    <!-- Schedule Overview -->
    <div v-if="schedule" class="bg-white border border-gray-200 rounded-xl shadow-sm p-6">
      <div class="flex items-center justify-between mb-4">
        <h3 class="text-lg font-semibold text-gray-900">My Schedule</h3>
        <router-link to="/schedule" class="text-sm text-blue-600 hover:text-blue-700">Manage Availability →</router-link>
      </div>
      <div class="grid grid-cols-2 gap-4">
        <div class="bg-gradient-to-br from-blue-50 to-blue-100 rounded-lg p-4">
          <div class="flex items-center gap-3">
            <div :class="schedule.today_available ? 'bg-green-500' : 'bg-gray-400'" class="w-3 h-3 rounded-full"></div>
            <span class="text-sm font-medium text-gray-700">
              {{ schedule.today_available ? 'Available Today' : 'Not Available Today' }}
            </span>
          </div>
          <div v-if="schedule.today_hours" class="mt-2 text-lg font-semibold text-blue-700">
            {{ schedule.today_hours.start }} - {{ schedule.today_hours.end }}
          </div>
          <div v-else class="mt-2 text-sm text-gray-500">No hours set</div>
        </div>
        <div class="bg-gradient-to-br from-purple-50 to-purple-100 rounded-lg p-4">
          <p class="text-3xl font-bold text-purple-700">{{ schedule.available_days }}</p>
          <p class="text-sm text-purple-600">Available Days Per Week</p>
        </div>
      </div>
    </div>

    <!-- Consultation Stats -->
    <div v-if="consultations" class="bg-white border border-gray-200 rounded-xl shadow-sm p-6">
      <div class="flex items-center justify-between mb-4">
        <h3 class="text-lg font-semibold text-gray-900">My Consultations</h3>
        <router-link to="/consultations" class="text-sm text-blue-600 hover:text-blue-700">View All →</router-link>
      </div>
      <div class="grid grid-cols-3 gap-4 mb-4">
        <div class="text-center p-4 bg-yellow-50 rounded-lg">
          <p class="text-3xl font-bold text-yellow-600">{{ consultations.pending }}</p>
          <p class="text-sm text-gray-600">Pending</p>
        </div>
        <div class="text-center p-4 bg-purple-50 rounded-lg">
          <p class="text-3xl font-bold text-purple-600">{{ consultations.in_progress }}</p>
          <p class="text-sm text-gray-600">In Progress</p>
        </div>
        <div class="text-center p-4 bg-orange-50 rounded-lg">
          <p class="text-3xl font-bold text-orange-600">{{ consultations.today }}</p>
          <p class="text-sm text-gray-600">Today</p>
        </div>
      </div>
      <div class="flex justify-between text-sm text-gray-600 px-2">
        <span>Assigned: {{ consultations.assigned }}</span>
        <span>Completed: {{ consultations.completed }}</span>
        <span>Total: {{ consultations.total }}</span>
      </div>

      <!-- Upcoming Consultations -->
      <div v-if="consultations.upcoming?.length" class="mt-6">
        <h4 class="text-sm font-medium text-gray-700 mb-3">Upcoming Consultations</h4>
        <div class="space-y-2">
          <div v-for="item in consultations.upcoming" :key="item.id" 
               class="flex items-center justify-between p-3 bg-gray-50 rounded-lg hover:bg-gray-100 transition-colors">
            <div class="flex items-center gap-3">
              <div class="w-10 h-10 bg-blue-100 rounded-full flex items-center justify-center">
                <span class="text-sm font-medium text-blue-600">{{ getInitials(item.patient_name) }}</span>
              </div>
              <div>
                <p class="text-sm font-medium text-gray-900">{{ item.patient_name }}</p>
                <p class="text-xs text-gray-500">{{ formatDateTime(item.scheduled_date, item.scheduled_time) }}</p>
              </div>
            </div>
            <span :class="getStatusClass(item.status)" class="px-2 py-1 rounded text-xs font-medium">
              {{ formatStatus(item.status) }}
            </span>
          </div>
        </div>
      </div>
      <div v-else class="mt-6 text-center py-4 bg-gray-50 rounded-lg">
        <p class="text-gray-500 text-sm">No upcoming consultations</p>
      </div>
    </div>

    <!-- Schedule Stats (if they have it) -->
    <div v-if="schedule?.upcoming_consultations !== undefined" class="bg-white border border-gray-200 rounded-xl shadow-sm p-6">
      <h3 class="text-lg font-semibold text-gray-900 mb-4">Quick Stats</h3>
      <div class="flex items-center justify-center">
        <div class="text-center p-6">
          <p class="text-4xl font-bold text-blue-600">{{ schedule.upcoming_consultations }}</p>
          <p class="text-sm text-gray-600 mt-1">Upcoming Consultations</p>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
defineProps({
  schedule: Object,
  consultations: Object,
})

const getInitials = (name) => {
  if (!name) return '?'
  return name.split(' ').map(n => n[0]).join('').toUpperCase().slice(0, 2)
}

const formatDateTime = (date, time) => {
  if (!date) return ''
  const d = new Date(date)
  const dateStr = d.toLocaleDateString('en-US', { weekday: 'short', month: 'short', day: 'numeric' })
  return time ? `${dateStr} at ${time}` : dateStr
}

const formatStatus = (status) => {
  return status?.replace(/_/g, ' ').replace(/\b\w/g, l => l.toUpperCase())
}

const getStatusClass = (status) => {
  const classes = {
    pending: 'bg-yellow-100 text-yellow-800',
    assigned: 'bg-blue-100 text-blue-800',
    in_progress: 'bg-purple-100 text-purple-800',
    completed: 'bg-green-100 text-green-800',
    cancelled: 'bg-red-100 text-red-800',
  }
  return classes[status] || 'bg-gray-100 text-gray-800'
}
</script>
