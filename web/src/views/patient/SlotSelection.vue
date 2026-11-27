<template>
  <div class="pb-20 lg:pb-0 max-w-3xl mx-auto">
    <!-- Loading -->
    <div v-if="loadingService" class="flex items-center justify-center py-16">
      <div class="animate-spin rounded-full h-10 w-10 border-b-2 border-blue-600"></div>
    </div>

    <div v-else-if="service" class="space-y-6">
      <!-- Header -->
      <div class="mb-6">
        <button @click="$router.back()" class="flex items-center text-gray-600 hover:text-gray-900 mb-2">
          <svg class="h-5 w-5 mr-1" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 19l-7-7 7-7" />
          </svg>
          Back
        </button>
        <h1 class="text-2xl font-bold text-gray-900">Select Time Slot</h1>
        <p class="text-gray-500">Choose your preferred appointment date and time</p>
      </div>

      <!-- Service Summary -->
      <div class="bg-white border border-gray-200 rounded-xl p-4">
        <div class="flex items-center gap-4">
          <div class="h-12 w-12 rounded-lg bg-blue-100 flex items-center justify-center">
            <svg class="h-6 w-6 text-blue-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19.428 15.428a2 2 0 00-1.022-.547l-2.387-.477a6 6 0 00-3.86.517l-.318.158a6 6 0 01-3.86.517L6.05 15.21a2 2 0 00-1.806.547M8 4h8l-1 1v5.172a2 2 0 00.586 1.414l5 5c1.26 1.26.367 3.414-1.415 3.414H4.828c-1.782 0-2.674-2.154-1.414-3.414l5-5A2 2 0 009 10.172V5L8 4z" />
            </svg>
          </div>
          <div class="flex-1">
            <h3 class="font-semibold text-gray-900">{{ service.name }}</h3>
            <p class="text-sm text-gray-500">{{ service.clinic?.name }} • {{ service.duration }} mins</p>
          </div>
          <span class="text-lg font-bold text-blue-600">₱{{ formatPrice(service.price) }}</span>
        </div>
      </div>

      <!-- Date Selection -->
      <div class="bg-white border border-gray-200 rounded-xl p-6">
        <h3 class="font-semibold text-gray-900 mb-4">Select Date</h3>
        
        <!-- Month Navigation -->
        <div class="flex items-center justify-between mb-4">
          <button @click="previousMonth" class="p-2 hover:bg-gray-100 rounded-lg">
            <svg class="h-5 w-5 text-gray-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 19l-7-7 7-7" />
            </svg>
          </button>
          <span class="font-medium text-gray-900">{{ currentMonthYear }}</span>
          <button @click="nextMonth" class="p-2 hover:bg-gray-100 rounded-lg">
            <svg class="h-5 w-5 text-gray-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5l7 7-7 7" />
            </svg>
          </button>
        </div>

        <!-- Day of Week Headers -->
        <div class="grid grid-cols-7 gap-1 mb-2">
          <div v-for="day in ['Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat']" :key="day" class="text-center text-sm font-medium text-gray-500 py-2">
            {{ day }}
          </div>
        </div>

        <!-- Calendar Days -->
        <div class="grid grid-cols-7 gap-1">
          <button
            v-for="date in calendarDays"
            :key="date.dateString"
            :disabled="date.disabled || date.empty"
            @click="selectDate(date)"
            :class="[
              'py-2 rounded-lg text-sm font-medium transition-colors',
              date.empty ? 'invisible' : '',
              date.disabled ? 'text-gray-300 cursor-not-allowed' : 'hover:bg-blue-50',
              selectedDate === date.dateString ? 'bg-blue-600 text-white hover:bg-blue-700' : 'text-gray-700',
              date.isToday && selectedDate !== date.dateString ? 'ring-2 ring-blue-200' : ''
            ]"
          >
            {{ date.day }}
          </button>
        </div>
      </div>

      <!-- Time Slots -->
      <div class="bg-white border border-gray-200 rounded-xl p-6">
        <h3 class="font-semibold text-gray-900 mb-4">
          Available Time Slots
          <span v-if="selectedDate" class="font-normal text-gray-500">- {{ formatDateDisplay(selectedDate) }}</span>
        </h3>
        
        <div v-if="!selectedDate" class="text-center py-8 text-gray-500">
          Please select a date first
        </div>
        
        <div v-else-if="loadingSlots" class="flex items-center justify-center py-8">
          <div class="animate-spin rounded-full h-8 w-8 border-b-2 border-blue-600"></div>
        </div>
        
        <div v-else-if="timeSlots.length === 0" class="text-center py-8">
          <svg class="h-12 w-12 text-gray-300 mx-auto mb-3" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8v4l3 3m6-3a9 9 0 11-18 0 9 9 0 0118 0z" />
          </svg>
          <p class="text-gray-500">{{ slotsMessage || 'No available slots for this date' }}</p>
          <p class="text-sm text-gray-400 mt-1">Please select another date</p>
        </div>
        
        <div v-else class="grid grid-cols-3 sm:grid-cols-4 gap-2">
          <button
            v-for="slot in timeSlots"
            :key="slot.start_time"
            :disabled="!slot.is_available"
            @click="selectSlot(slot)"
            :class="[
              'py-3 px-2 rounded-lg text-sm font-medium transition-all',
              !slot.is_available ? 'bg-gray-100 text-gray-400 cursor-not-allowed line-through' : '',
              slot.is_available && selectedSlot?.start_time !== slot.start_time ? 'border border-gray-200 hover:border-blue-400 hover:bg-blue-50' : '',
              selectedSlot?.start_time === slot.start_time ? 'bg-blue-600 text-white' : 'text-gray-700'
            ]"
          >
            {{ slot.formatted_start || formatTime(slot.start_time) }}
          </button>
        </div>
      </div>

      <!-- Continue Button -->
      <button
        @click="proceedToBooking"
        :disabled="!selectedDate || !selectedSlot"
        class="w-full px-6 py-4 bg-blue-600 text-white font-semibold rounded-xl hover:bg-blue-700 disabled:opacity-50 disabled:cursor-not-allowed"
      >
        Continue to Booking
      </button>
    </div>
  </div>
</template>

<script setup>
import { ref, computed, onMounted, watch } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import api from '@/services/api'
import { toLocalDateString } from '@/utils/localDate'

const route = useRoute()
const router = useRouter()

const serviceId = computed(() => route.params.id)
const service = ref(null)
const loadingService = ref(true)
const loadingSlots = ref(false)
const timeSlots = ref([])
const slotsMessage = ref('')

const selectedDate = ref(null)
const selectedSlot = ref(null)
const currentMonth = ref(new Date())

const currentMonthYear = computed(() => {
  return currentMonth.value.toLocaleDateString('en-PH', { month: 'long', year: 'numeric' })
})

const calendarDays = computed(() => {
  const year = currentMonth.value.getFullYear()
  const month = currentMonth.value.getMonth()
  const firstDay = new Date(year, month, 1)
  const lastDay = new Date(year, month + 1, 0)
  const today = new Date()
  today.setHours(0, 0, 0, 0)
  
  const days = []
  
  // Empty slots before first day
  for (let i = 0; i < firstDay.getDay(); i++) {
    days.push({ empty: true, dateString: `empty-${i}` })
  }
  
  // Actual days
  for (let day = 1; day <= lastDay.getDate(); day++) {
    const date = new Date(year, month, day)
    const dateString = toLocalDateString(date)
    days.push({
      day,
      dateString,
      disabled: date < today,
      isToday: date.getTime() === today.getTime(),
      empty: false
    })
  }
  
  return days
})

function previousMonth() {
  currentMonth.value = new Date(currentMonth.value.getFullYear(), currentMonth.value.getMonth() - 1, 1)
}

function nextMonth() {
  currentMonth.value = new Date(currentMonth.value.getFullYear(), currentMonth.value.getMonth() + 1, 1)
}

function selectDate(date) {
  if (date.disabled || date.empty) return
  selectedDate.value = date.dateString
  selectedSlot.value = null
  loadTimeSlots()
}

function selectSlot(slot) {
  if (!slot.is_available) return
  selectedSlot.value = slot
}

function formatPrice(price) {
  return Number(price || 0).toLocaleString('en-PH', { minimumFractionDigits: 2 })
}

function formatDateDisplay(dateStr) {
  return new Date(dateStr).toLocaleDateString('en-PH', {
    weekday: 'short',
    month: 'short',
    day: 'numeric'
  })
}

function formatTime(timeStr) {
  const [hours, minutes] = timeStr.split(':')
  const date = new Date()
  date.setHours(parseInt(hours), parseInt(minutes))
  return date.toLocaleTimeString('en-PH', { hour: 'numeric', minute: '2-digit', hour12: true })
}

async function loadService() {
  try {
    loadingService.value = true
    const response = await api.get(`/services/${serviceId.value}`)
    if (response.data.success) {
      service.value = response.data.data
    }
  } catch (err) {
    console.error('Failed to load service:', err)
  } finally {
    loadingService.value = false
  }
}

async function loadTimeSlots() {
  if (!selectedDate.value) return
  
  try {
    loadingSlots.value = true
    const response = await api.get(`/services/${serviceId.value}/available-slots`, {
      params: { date: selectedDate.value }
    })
    if (response.data.success) {
      timeSlots.value = response.data.data.slots || response.data.data || []
      slotsMessage.value = response.data.data.message || ''
    }
  } catch (err) {
    console.error('Failed to load time slots:', err)
    timeSlots.value = []
  } finally {
    loadingSlots.value = false
  }
}

function proceedToBooking() {
  if (!selectedDate.value || !selectedSlot.value) return
  
  router.push({
    path: `/discover/services/${serviceId.value}/book/confirm`,
    query: {
      date: selectedDate.value,
      time: selectedSlot.value.start_time
    }
  })
}

onMounted(() => {
  loadService()
})
</script>
