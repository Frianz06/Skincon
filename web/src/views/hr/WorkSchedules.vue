<template>
  <div class="p-6">
    <div class="flex justify-between items-center mb-6">
      <div>
        <h1 class="text-2xl font-bold text-gray-800">Work Schedules</h1>
        <p class="text-gray-500 mt-1">Manage employee work schedule templates</p>
      </div>
      <router-link v-if="canManage" to="/hr/work-schedules/create"
        class="bg-blue-600 text-white px-4 py-2 rounded-lg hover:bg-blue-700 text-sm font-medium">
        + New Schedule
      </router-link>
    </div>

    <!-- Loading -->
    <div v-if="loading" class="flex justify-center py-12">
      <div class="animate-spin h-8 w-8 border-4 border-blue-500 rounded-full border-t-transparent"></div>
    </div>

    <!-- Schedules Grid -->
    <div v-else-if="schedules.length" class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6">
      <div v-for="schedule in schedules" :key="schedule.id"
        class="bg-white rounded-lg shadow hover:shadow-md transition-shadow">
        <div class="p-5">
          <div class="flex justify-between items-start mb-3">
            <div>
              <h3 class="text-lg font-semibold text-gray-800">{{ schedule.name }}</h3>
              <p v-if="schedule.code" class="text-xs text-gray-400 font-mono">{{ schedule.code }}</p>
            </div>
            <div class="flex items-center space-x-2">
              <span v-if="schedule.is_default" class="text-xs bg-blue-100 text-blue-700 px-2 py-0.5 rounded-full">Default</span>
              <span :class="schedule.is_active ? 'bg-green-100 text-green-700' : 'bg-gray-100 text-gray-500'"
                class="text-xs px-2 py-0.5 rounded-full">
                {{ schedule.is_active ? 'Active' : 'Inactive' }}
              </span>
            </div>
          </div>

          <p v-if="schedule.description" class="text-sm text-gray-500 mb-3">{{ schedule.description }}</p>

          <!-- Weekly schedule mini-view -->
          <div class="flex space-x-1 mb-3">
            <div v-for="day in sortedDays(schedule.days)" :key="day.day_of_week"
              :class="day.is_rest_day ? 'bg-gray-100 text-gray-400' : 'bg-blue-50 text-blue-700'"
              class="flex-1 text-center py-1 rounded text-xs font-medium">
              {{ dayAbbr(day.day_of_week) }}
            </div>
          </div>

          <!-- Schedule details -->
          <div class="text-sm text-gray-600 space-y-1">
            <div class="flex justify-between">
              <span>Work Days</span>
              <span class="font-medium">{{ workDaysCount(schedule.days) }} days/week</span>
            </div>
            <div class="flex justify-between">
              <span>Weekly Hours</span>
              <span class="font-medium">{{ weeklyHours(schedule.days) }}h</span>
            </div>
            <div class="flex justify-between">
              <span>Employees</span>
              <span class="font-medium">{{ schedule.employees_count || 0 }}</span>
            </div>
          </div>
        </div>

        <div v-if="canManage" class="border-t px-5 py-3 flex justify-end space-x-3">
          <router-link :to="`/hr/work-schedules/${schedule.id}/edit`"
            class="text-sm text-blue-600 hover:text-blue-800">Edit</router-link>
          <button v-if="!schedule.employees_count" @click="confirmDeleteSchedule(schedule)"
            class="text-sm text-red-600 hover:text-red-800">Delete</button>
        </div>
      </div>
    </div>

    <!-- Empty State -->
    <div v-else class="bg-white rounded-lg shadow p-12 text-center">
      <h3 class="text-sm font-medium text-gray-900">No work schedules yet</h3>
      <p class="mt-1 text-sm text-gray-500">Create schedule templates to assign to employees.</p>
    </div>

    <!-- Delete Confirmation Modal -->
    <div v-if="showDeleteConfirm" class="fixed inset-0 z-50 flex items-center justify-center">
      <div class="absolute inset-0 bg-black/50" @click="showDeleteConfirm = false"></div>
      <div class="relative bg-white rounded-xl p-6 w-full max-w-sm shadow-xl">
        <p class="text-gray-800 mb-4">Delete "{{ scheduleToDelete?.name }}"?</p>
        <div class="flex justify-end gap-3">
          <button @click="showDeleteConfirm = false" class="px-4 py-2 text-gray-700 hover:bg-gray-100 rounded-lg">Cancel</button>
          <button @click="deleteSchedule" class="px-4 py-2 bg-red-600 text-white rounded-lg hover:bg-red-700">Delete</button>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, computed, onMounted } from 'vue'
import { useAuthStore } from '@/stores/auth'
import hrService from '@/services/hr'
import { useToast } from '@/composables/useToast'

const auth = useAuthStore()
const toast = useToast()
const loading = ref(true)
const schedules = ref([])
const scheduleToDelete = ref(null)
const showDeleteConfirm = ref(false)

const canManage = computed(() => auth.bypassesRbac || auth.hasPermission('manage_hr_schedules'))

const loadData = async () => {
  loading.value = true
  try {
    const res = await hrService.getWorkSchedules()
    schedules.value = res.data || []
  } catch (err) {
    console.error('Failed to load schedules:', err)
  } finally {
    loading.value = false
  }
}

const dayAbbr = (d) => ['Su', 'Mo', 'Tu', 'We', 'Th', 'Fr', 'Sa'][d]

const sortedDays = (days) => {
  if (!days) return []
  return [...days].sort((a, b) => a.day_of_week - b.day_of_week)
}

const workDaysCount = (days) => days ? days.filter(d => !d.is_rest_day).length : 0

const weeklyHours = (days) => {
  if (!days) return 0
  return days.filter(d => !d.is_rest_day).reduce((sum, d) => sum + (parseFloat(d.total_hours) || 0), 0)
}

const confirmDeleteSchedule = (schedule) => {
  scheduleToDelete.value = schedule
  showDeleteConfirm.value = true
}

const deleteSchedule = async () => {
  const schedule = scheduleToDelete.value
  showDeleteConfirm.value = false
  try {
    await hrService.deleteWorkSchedule(schedule.id)
    schedules.value = schedules.value.filter(s => s.id !== schedule.id)
  } catch (err) {
    toast.error(err.response?.data?.message || 'Failed to delete schedule')
  }
}

onMounted(loadData)
</script>
