<template>
  <div>
    <div class="mb-8">
      <div class="flex items-center gap-4">
        <router-link to="/schedule" class="text-gray-500 hover:text-gray-700">
          <svg class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 19l-7-7 7-7" />
          </svg>
        </router-link>
        <div>
          <h1 class="text-3xl font-bold text-gray-900">Upcoming Consultations</h1>
          <p class="mt-2 text-sm text-gray-600">View and manage your scheduled consultations</p>
        </div>
      </div>
    </div>

    <!-- Calendar Navigation -->
    <div class="bg-white border border-gray-200 rounded-xl shadow-sm mb-6">
      <div class="p-4 border-b border-gray-200 flex items-center justify-between">
        <div class="flex items-center gap-4">
          <button
            @click="previousWeek"
            class="p-2 hover:bg-gray-100 rounded-lg transition-colors"
          >
            <svg class="h-5 w-5 text-gray-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 19l-7-7 7-7" />
            </svg>
          </button>
          <h2 class="text-lg font-semibold text-gray-900">{{ currentMonthYear }}</h2>
          <button
            @click="nextWeek"
            class="p-2 hover:bg-gray-100 rounded-lg transition-colors"
          >
            <svg class="h-5 w-5 text-gray-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5l7 7-7 7" />
            </svg>
          </button>
        </div>
        <div class="flex items-center gap-2">
          <button
            @click="goToToday"
            class="px-4 py-2 text-sm font-medium text-blue-600 hover:bg-blue-50 rounded-lg transition-colors"
          >
            Today
          </button>
          <select
            v-model="viewMode"
            class="px-3 py-2 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500 text-sm"
          >
            <option value="week">Week View</option>
            <option value="list">List View</option>
          </select>
        </div>
      </div>

      <!-- Week View -->
      <div v-if="viewMode === 'week'" class="overflow-x-auto">
        <div v-if="loading" class="flex justify-center items-center py-12">
          <div class="animate-spin rounded-full h-8 w-8 border-b-2 border-blue-600"></div>
        </div>
        
        <div v-else class="min-w-[800px]">
          <!-- Week Days Header -->
          <div class="grid grid-cols-7 border-b border-gray-200">
            <div
              v-for="day in weekDays"
              :key="day.dateStr"
              class="p-4 text-center border-r border-gray-200 last:border-r-0"
              :class="isToday(day.dateStr) ? 'bg-blue-50' : ''"
            >
              <div class="text-xs font-medium text-gray-500 uppercase">{{ day.dayName }}</div>
              <div
                class="mt-1 text-2xl font-semibold"
                :class="isToday(day.dateStr) ? 'text-blue-600' : 'text-gray-900'"
              >
                {{ day.dayNum }}
              </div>
              <div v-if="isBlockedDate(day.dateStr)" class="mt-1 text-xs text-red-500 font-medium">
                Blocked
              </div>
            </div>
          </div>

          <!-- Consultations Grid -->
          <div class="grid grid-cols-7 min-h-[400px]">
            <div
              v-for="day in weekDays"
              :key="day.dateStr + '-content'"
              class="border-r border-gray-200 last:border-r-0 p-2"
              :class="isToday(day.dateStr) ? 'bg-blue-50/50' : isBlockedDate(day.dateStr) ? 'bg-red-50/30' : ''"
            >
              <div
                v-for="consultation in getConsultationsForDay(day.dateStr)"
                :key="consultation.id"
                @click="viewConsultation(consultation.id)"
                class="mb-2 p-2 rounded-lg cursor-pointer transition-colors text-xs"
                :class="getConsultationClass(consultation.status)"
              >
                <div class="font-semibold truncate">{{ consultation.patient?.name || 'Patient' }}</div>
                <div class="text-gray-600 mt-0.5">{{ formatConsultationTime(consultation.scheduled_at) }}</div>
                <div class="mt-1">
                  <span class="inline-block px-1.5 py-0.5 rounded text-[10px] font-medium" :class="getStatusBadgeClass(consultation.status)">
                    {{ formatStatus(consultation.status) }}
                  </span>
                </div>
              </div>
              <div v-if="getConsultationsForDay(day.dateStr).length === 0 && !isBlockedDate(day.dateStr)" class="text-center text-gray-400 text-xs py-4">
                No consultations
              </div>
              <div v-if="isBlockedDate(day.dateStr)" class="text-center text-red-400 text-xs py-4">
                Unavailable
              </div>
            </div>
          </div>
        </div>
      </div>

      <!-- List View -->
      <div v-else>
        <div v-if="loading" class="flex justify-center items-center py-12">
          <div class="animate-spin rounded-full h-8 w-8 border-b-2 border-blue-600"></div>
        </div>

        <div v-else-if="allConsultations.length === 0" class="text-center py-12">
          <svg class="mx-auto h-12 w-12 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M8 7V3m8 4V3m-9 8h10M5 21h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v12a2 2 0 002 2z" />
          </svg>
          <h3 class="mt-2 text-sm font-semibold text-gray-900">No upcoming consultations</h3>
          <p class="mt-1 text-sm text-gray-500">No consultations scheduled for this period.</p>
        </div>

        <div v-else class="divide-y divide-gray-200">
          <div
            v-for="consultation in sortedConsultations"
            :key="consultation.id"
            @click="viewConsultation(consultation.id)"
            class="px-6 py-4 flex items-center justify-between hover:bg-gray-50 cursor-pointer transition-colors"
          >
            <div class="flex items-center gap-4">
              <div class="h-12 w-12 rounded-full bg-gradient-to-br from-blue-500 to-blue-600 flex items-center justify-center text-white font-semibold">
                {{ getInitials(consultation.patient?.name) }}
              </div>
              <div>
                <div class="font-medium text-gray-900">{{ consultation.patient?.name || 'Patient' }}</div>
                <div class="text-sm text-gray-500">
                  {{ formatFullDateTime(consultation.scheduled_at) }}
                </div>
                <div v-if="consultation.chief_complaint" class="text-sm text-gray-400 mt-0.5 truncate max-w-md">
                  {{ consultation.chief_complaint }}
                </div>
              </div>
            </div>
            <div class="flex items-center gap-4">
              <span class="inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-medium" :class="getStatusBadgeClass(consultation.status)">
                {{ formatStatus(consultation.status) }}
              </span>
              <svg class="h-5 w-5 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5l7 7-7 7" />
              </svg>
            </div>
          </div>
        </div>
      </div>
    </div>

    <!-- Stats Cards -->
    <div class="grid grid-cols-1 md:grid-cols-4 gap-4">
      <div class="bg-white border border-gray-200 rounded-xl shadow-sm p-6">
        <div class="flex items-center gap-4">
          <div class="h-12 w-12 bg-blue-100 rounded-lg flex items-center justify-center">
            <svg class="h-6 w-6 text-blue-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M8 7V3m8 4V3m-9 8h10M5 21h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v12a2 2 0 002 2z" />
            </svg>
          </div>
          <div>
            <div class="text-2xl font-bold text-gray-900">{{ stats.total }}</div>
            <div class="text-sm text-gray-500">Total This Week</div>
          </div>
        </div>
      </div>

      <div class="bg-white border border-gray-200 rounded-xl shadow-sm p-6">
        <div class="flex items-center gap-4">
          <div class="h-12 w-12 bg-yellow-100 rounded-lg flex items-center justify-center">
            <svg class="h-6 w-6 text-yellow-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8v4l3 3m6-3a9 9 0 11-18 0 9 9 0 0118 0z" />
            </svg>
          </div>
          <div>
            <div class="text-2xl font-bold text-gray-900">{{ stats.pending }}</div>
            <div class="text-sm text-gray-500">Pending</div>
          </div>
        </div>
      </div>

      <div class="bg-white border border-gray-200 rounded-xl shadow-sm p-6">
        <div class="flex items-center gap-4">
          <div class="h-12 w-12 bg-green-100 rounded-lg flex items-center justify-center">
            <svg class="h-6 w-6 text-green-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z" />
            </svg>
          </div>
          <div>
            <div class="text-2xl font-bold text-gray-900">{{ stats.inProgress }}</div>
            <div class="text-sm text-gray-500">In Progress</div>
          </div>
        </div>
      </div>

      <div class="bg-white border border-gray-200 rounded-xl shadow-sm p-6">
        <div class="flex items-center gap-4">
          <div class="h-12 w-12 bg-purple-100 rounded-lg flex items-center justify-center">
            <svg class="h-6 w-6 text-purple-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7" />
            </svg>
          </div>
          <div>
            <div class="text-2xl font-bold text-gray-900">{{ stats.completed }}</div>
            <div class="text-sm text-gray-500">Completed</div>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, computed, onMounted, watch } from 'vue'
import { useRouter } from 'vue-router'
import { scheduleService } from '@/services/schedule'
import { consultationService } from '@/services/consultations'

const router = useRouter()
const loading = ref(true)
const viewMode = ref('week')
const currentDate = ref(new Date())
const allConsultations = ref([])
const blockedDates = ref([])

// Get the start of the current week (Sunday)
const getWeekStart = (date) => {
  const d = new Date(date)
  const day = d.getDay()
  d.setDate(d.getDate() - day)
  d.setHours(0, 0, 0, 0)
  return d
}

// Get week days array
const weekDays = computed(() => {
  const start = getWeekStart(currentDate.value)
  const days = []
  for (let i = 0; i < 7; i++) {
    const d = new Date(start)
    d.setDate(start.getDate() + i)
    // Use local date string instead of UTC
    const localDateStr = d.getFullYear() + '-' + 
      String(d.getMonth() + 1).padStart(2, '0') + '-' + 
      String(d.getDate()).padStart(2, '0')
    days.push({
      date: d,
      dateStr: localDateStr,
      dayName: d.toLocaleDateString('en-US', { weekday: 'short' }),
      dayNum: d.getDate()
    })
  }
  return days
})

const currentMonthYear = computed(() => {
  const start = weekDays.value[0].date
  const end = weekDays.value[6].date
  const startMonth = start.toLocaleDateString('en-US', { month: 'long', year: 'numeric' })
  const endMonth = end.toLocaleDateString('en-US', { month: 'long', year: 'numeric' })
  
  if (startMonth === endMonth) {
    return startMonth
  }
  return `${start.toLocaleDateString('en-US', { month: 'short' })} - ${end.toLocaleDateString('en-US', { month: 'short', year: 'numeric' })}`
})

const stats = computed(() => {
  return {
    total: allConsultations.value.length,
    pending: allConsultations.value.filter(c => c.status === 'pending' || c.status === 'assigned').length,
    inProgress: allConsultations.value.filter(c => c.status === 'in_progress').length,
    completed: allConsultations.value.filter(c => c.status === 'completed').length
  }
})

const sortedConsultations = computed(() => {
  return [...allConsultations.value].sort((a, b) => 
    new Date(a.scheduled_at) - new Date(b.scheduled_at)
  )
})

const isToday = (dateStr) => {
  const today = new Date()
  return dateStr === today.toISOString().split('T')[0]
}

const isBlockedDate = (dateStr) => {
  return blockedDates.value.some(bd => bd.blocked_date === dateStr)
}

const getConsultationsForDay = (dateStr) => {
  return allConsultations.value.filter(c => {
    if (!c.scheduled_at) return false
    // Parse the UTC datetime and get the local date string
    const date = new Date(c.scheduled_at)
    const localDateStr = date.getFullYear() + '-' + 
      String(date.getMonth() + 1).padStart(2, '0') + '-' + 
      String(date.getDate()).padStart(2, '0')
    return localDateStr === dateStr
  })
}

const formatConsultationTime = (dateTimeStr) => {
  if (!dateTimeStr) return ''
  const date = new Date(dateTimeStr)
  return date.toLocaleTimeString('en-US', {
    hour: 'numeric',
    minute: '2-digit',
    hour12: true,
    timeZone: 'Asia/Manila'
  })
}

const formatFullDateTime = (dateTimeStr) => {
  if (!dateTimeStr) return ''
  const date = new Date(dateTimeStr)
  return date.toLocaleDateString('en-US', {
    weekday: 'long',
    month: 'long',
    day: 'numeric',
    year: 'numeric',
    hour: 'numeric',
    minute: '2-digit',
    hour12: true,
    timeZone: 'Asia/Manila'
  })
}

const formatStatus = (status) => {
  const statusMap = {
    pending: 'Pending',
    assigned: 'Assigned',
    in_progress: 'In Progress',
    completed: 'Completed',
    cancelled: 'Cancelled'
  }
  return statusMap[status] || status
}

const getConsultationClass = (status) => {
  const classes = {
    pending: 'bg-yellow-100 hover:bg-yellow-200',
    assigned: 'bg-blue-100 hover:bg-blue-200',
    in_progress: 'bg-green-100 hover:bg-green-200',
    completed: 'bg-gray-100 hover:bg-gray-200',
    cancelled: 'bg-red-100 hover:bg-red-200'
  }
  return classes[status] || 'bg-gray-100 hover:bg-gray-200'
}

const getStatusBadgeClass = (status) => {
  const classes = {
    pending: 'bg-yellow-100 text-yellow-800',
    assigned: 'bg-blue-100 text-blue-800',
    in_progress: 'bg-green-100 text-green-800',
    completed: 'bg-gray-100 text-gray-800',
    cancelled: 'bg-red-100 text-red-800'
  }
  return classes[status] || 'bg-gray-100 text-gray-800'
}

const getInitials = (name) => {
  if (!name) return '?'
  return name.split(' ').map(n => n[0]).join('').toUpperCase().substring(0, 2)
}

const previousWeek = () => {
  const newDate = new Date(currentDate.value)
  newDate.setDate(newDate.getDate() - 7)
  currentDate.value = newDate
}

const nextWeek = () => {
  const newDate = new Date(currentDate.value)
  newDate.setDate(newDate.getDate() + 7)
  currentDate.value = newDate
}

const goToToday = () => {
  currentDate.value = new Date()
}

const viewConsultation = (id) => {
  router.push(`/consultations/${id}`)
}

const fetchData = async () => {
  loading.value = true
  try {
    const startDate = weekDays.value[0].dateStr
    const endDate = weekDays.value[6].dateStr

    const [consultationsResponse, blockedResponse] = await Promise.all([
      consultationService.getConsultations({
        start_date: startDate,
        end_date: endDate
      }),
      scheduleService.getBlockedDates()
    ])

    allConsultations.value = consultationsResponse.data || []
    blockedDates.value = (blockedResponse.data || []).filter(bd => 
      bd.blocked_date >= startDate && bd.blocked_date <= endDate
    )
  } catch (error) {
    console.error('Failed to fetch data:', error)
  } finally {
    loading.value = false
  }
}

watch(currentDate, () => {
  fetchData()
})

onMounted(() => {
  fetchData()
})
</script>
