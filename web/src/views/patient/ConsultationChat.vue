<template>
  <div class="h-[calc(100vh-4rem)] pb-16 lg:pb-0 lg:h-[calc(100vh-2rem)] flex flex-col bg-gray-50">
    <!-- Chat Header -->
    <div class="bg-white border-b border-gray-200 px-2 sm:px-4 py-2 sm:py-3 flex items-center gap-2 sm:gap-3">
      <button @click="$router.back()" class="p-1.5 -ml-1 hover:bg-gray-100 rounded-lg flex-shrink-0">
        <svg class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 19l-7-7 7-7" />
        </svg>
      </button>

      <div v-if="consultation?.dermatologist" class="flex items-center gap-2 sm:gap-3 flex-1 min-w-0">
        <div class="h-9 w-9 sm:h-10 sm:w-10 rounded-full bg-gradient-to-br from-blue-500 to-blue-600 flex items-center justify-center flex-shrink-0">
          <span class="text-white font-bold text-xs sm:text-sm">{{ getInitials(consultation.dermatologist.name) }}</span>
        </div>
        <div class="flex-1 min-w-0">
          <h2 class="font-semibold text-gray-900 truncate text-sm sm:text-base">{{ consultation.dermatologist.name.startsWith('Dr.') ? consultation.dermatologist.name : 'Dr. ' + consultation.dermatologist.name }}</h2>
          <p class="text-xs text-gray-500 truncate">{{ consultation.type === 'in_person' ? 'In-Person Consultation' : (consultation.dermatologist.specializations?.join(', ') || 'Dermatologist') }}</p>
        </div>
      </div>

      <span
        :class="[
          'px-2.5 py-1 text-xs font-medium rounded-full',
          getStatusStyles(consultation?.status)
        ]"
      >
        {{ formatStatus(consultation?.status) }}
      </span>

      <span
        v-if="consultation?.type"
        :class="[
          'px-2 py-0.5 text-xs font-medium rounded-full',
          getTypeStyles(consultation.type)
        ]"
      >
        {{ formatConsultationType(consultation.type) }}
      </span>

      <!-- Video Call Button (hidden for in-person or when waiting for scheduled time) -->
      <router-link
        v-if="consultation?.status === 'in_progress' && consultation?.type !== 'in_person' && !isScheduledWaiting"
        :to="`/my-consultations/${route.params.id}/video-call?autoStart=true`"
        class="p-1.5 sm:p-2 text-blue-500 hover:bg-blue-50 rounded-lg flex-shrink-0"
        title="Video Call"
      >
        <svg class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 10l4.553-2.276A1 1 0 0121 8.618v6.764a1 1 0 01-1.447.894L15 14M5 18h8a2 2 0 002-2V8a2 2 0 00-2-2H5a2 2 0 00-2 2v8a2 2 0 002 2z" />
        </svg>
      </router-link>

      <!-- More Options -->
      <button @click="showOptions = !showOptions" class="p-1.5 sm:p-2 hover:bg-gray-100 rounded-lg relative flex-shrink-0">
        <svg class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 5v.01M12 12v.01M12 19v.01M12 6a1 1 0 110-2 1 1 0 010 2zm0 7a1 1 0 110-2 1 1 0 010 2zm0 7a1 1 0 110-2 1 1 0 010 2z" />
        </svg>
        
        <!-- Dropdown -->
        <div
          v-if="showOptions"
          class="absolute right-0 top-full mt-1 w-48 bg-white rounded-xl shadow-lg border border-gray-200 py-2 z-10"
        >
          <button
            @click="viewDetails"
            class="w-full px-4 py-2 text-left text-sm text-gray-700 hover:bg-gray-100 flex items-center"
          >
            <svg class="h-4 w-4 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M13 16h-1v-4h-1m1-4h.01M21 12a9 9 0 11-18 0 9 9 0 0118 0z" />
            </svg>
            View Details
          </button>
          <button
            v-if="consultation?.has_diagnosis || diagnosisData"
            @click="viewDiagnosis"
            class="w-full px-4 py-2 text-left text-sm text-gray-700 hover:bg-gray-100 flex items-center"
          >
            <svg class="h-4 w-4 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z" />
            </svg>
            View Diagnosis
          </button>
        </div>
      </button>
    </div>

    <!-- In-Person Consultation Info -->
    <div v-if="consultation?.type === 'in_person'" class="bg-green-50 border-b border-green-200 px-3 sm:px-4 py-2.5">
      <div class="flex items-center gap-2 text-sm">
        <svg class="h-4 w-4 text-green-600 flex-shrink-0" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17.657 16.657L13.414 20.9a1.998 1.998 0 01-2.827 0l-4.244-4.243a8 8 0 1111.314 0z" />
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 11a3 3 0 11-6 0 3 3 0 016 0z" />
        </svg>
        <span class="font-medium text-green-800">In-Person Visit</span>
        <span v-if="consultation.clinic?.name" class="text-green-600">&mdash; {{ consultation.clinic.name }}<span v-if="consultation.clinic?.address">, {{ consultation.clinic.address }}</span></span>
      </div>
    </div>

    <!-- Messages Area -->
    <div ref="messagesContainer" class="flex-1 overflow-y-auto p-4 space-y-4">
      <!-- Loading -->
      <div v-if="loading" class="flex items-center justify-center py-8">
        <div class="animate-spin rounded-full h-8 w-8 border-b-2 border-blue-600"></div>
      </div>

      <!-- Messages -->
      <template v-else>
        <!-- Date Separator -->
        <div v-for="(group, date) in groupedMessages" :key="date">
          <div class="flex items-center gap-4 my-4">
            <div class="flex-1 h-px bg-gray-200"></div>
            <span class="text-xs text-gray-400 font-medium">{{ formatDateHeader(date) }}</span>
            <div class="flex-1 h-px bg-gray-200"></div>
          </div>

          <div
            v-for="message in group"
            :key="message.id"
          >
            <!-- System Message -->
            <div v-if="message.message_type === 'system'" class="flex justify-center my-3">
              <div class="bg-gray-100 border border-gray-200 rounded-full px-4 py-2 max-w-[80%]">
                <p class="text-xs text-gray-500 text-center">{{ message.message }}</p>
              </div>
            </div>

            <!-- Regular Message -->
            <div
              v-else
              :class="[
                'flex mb-3',
                isOwnMessage(message) ? 'justify-end' : 'justify-start'
              ]"
            >
              <div
                :class="[
                  'max-w-[80%] lg:max-w-[60%] rounded-2xl px-4 py-3',
                  isOwnMessage(message)
                    ? 'bg-blue-600 text-white rounded-br-md'
                    : 'bg-white border border-gray-200 text-gray-900 rounded-bl-md'
                ]"
              >
                <p v-if="message.is_auto_reply" class="inline-flex items-center gap-1 text-[10px] font-semibold uppercase tracking-wide text-amber-700 bg-amber-50 border border-amber-200 rounded-full px-2 py-0.5 mb-1">Automated reply</p>

                <!-- Recommendation Message -->
                <div v-if="message.message_type === 'recommendation'" class="space-y-2">
                  <div class="bg-white/10 rounded-xl p-3 border" :class="isOwnMessage(message) ? 'border-white/20' : 'border-gray-200'">
                    <p class="text-xs font-semibold mb-2 opacity-70">Recommendation</p>
                    <div v-if="message.product" class="flex items-center gap-3">
                      <img v-if="message.product.image_path" :src="getImageUrl(message.product.image_path)" class="w-12 h-12 rounded-lg object-cover" />
                      <div class="flex-1 min-w-0">
                        <p class="font-medium text-sm truncate">{{ message.product.name }}</p>
                        <p class="text-xs opacity-70">₱{{ parseFloat(message.product.price || 0).toFixed(2) }}</p>
                      </div>
                    </div>
                    <div v-else-if="message.service" class="flex items-center gap-3">
                      <div class="w-12 h-12 rounded-lg bg-blue-100 flex items-center justify-center flex-shrink-0">
                        <svg class="w-6 h-6 text-blue-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M13 10V3L4 14h7v7l9-11h-7z" />
                        </svg>
                      </div>
                      <div class="flex-1 min-w-0">
                        <p class="font-medium text-sm truncate">{{ message.service.name }}</p>
                        <p class="text-xs opacity-70">₱{{ parseFloat(message.service.price || 0).toFixed(2) }}</p>
                      </div>
                    </div>
                  </div>
                  <p v-if="message.message" class="whitespace-pre-wrap break-words text-sm">{{ message.message }}</p>
                </div>

                <!-- Image Message -->
                <div v-else-if="message.message_type === 'image' && message.image_path" class="mb-2">
                  <img
                    :src="getImageUrl(message.image_path)"
                    alt="Shared image"
                    class="max-w-full rounded-lg cursor-pointer"
                    @click="openImage(getImageUrl(message.image_path))"
                  />
                </div>

                <!-- Text Content -->
                <p v-if="message.message && message.message_type !== 'recommendation'" class="whitespace-pre-wrap break-words">{{ message.message }}</p>

                <!-- Timestamp -->
                <p
                  :class="[
                    'text-xs mt-1',
                    isOwnMessage(message) ? 'text-blue-200' : 'text-gray-400'
                  ]"
                >
                  {{ formatTime(message.created_at) }}
                </p>
              </div>
            </div>
          </div>
        </div>

        <!-- System Messages -->
        <div v-if="consultation?.status === 'completed'" class="flex justify-center my-4">
          <div class="bg-green-50 border border-green-200 rounded-xl px-4 py-3 text-center">
            <p class="text-green-700 font-medium">Consultation Completed</p>
            <p v-if="diagnosisData" class="text-sm text-green-600 mt-1">
              Your diagnosis is ready. 
              <button @click="viewDiagnosis" class="underline">View Diagnosis</button>
            </p>
          </div>
        </div>
      </template>
    </div>

    <!-- Diagnosis Banner -->
    <div
      v-if="diagnosisData && !diagnosisDismissed"
      @click="viewDiagnosis"
      class="bg-purple-50 border-t border-b border-purple-200 px-4 py-3 cursor-pointer hover:bg-purple-100 transition-colors"
    >
      <div class="flex items-center justify-between">
        <div class="flex items-center gap-3 min-w-0">
          <div class="h-8 w-8 rounded-full bg-purple-100 flex items-center justify-center flex-shrink-0">
            <svg class="h-4 w-4 text-purple-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z" />
            </svg>
          </div>
          <div class="min-w-0">
            <p class="text-sm font-semibold text-purple-900 truncate">{{ diagnosisData.condition_name }}</p>
            <div class="flex items-center gap-2 mt-0.5">
              <span
                v-if="diagnosisData.severity"
                :class="[
                  'text-xs font-medium px-1.5 py-0.5 rounded capitalize',
                  diagnosisSeverityClass
                ]"
              >
                {{ diagnosisData.severity }}
              </span>
              <span v-if="diagnosisMedCount" class="text-xs text-purple-600">
                {{ diagnosisMedCount }} medication{{ diagnosisMedCount > 1 ? 's' : '' }}
              </span>
            </div>
          </div>
        </div>
        <div class="flex items-center gap-2 flex-shrink-0">
          <span class="text-xs text-purple-600 font-medium">View Details</span>
          <svg class="h-4 w-4 text-purple-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5l7 7-7 7" />
          </svg>
        </div>
      </div>
    </div>

    <!-- Awaiting Payment Banner -->
    <div v-if="isAwaitingPayment" class="bg-amber-50 border-t border-amber-200 px-4 py-5">
      <div class="flex flex-col items-center text-center gap-3">
        <div class="h-12 w-12 rounded-full bg-amber-100 flex items-center justify-center">
          <svg class="h-6 w-6 text-amber-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8c-1.657 0-3 .895-3 2s1.343 2 3 2 3 .895 3 2-1.343 2-3 2m0-8c1.11 0 2.08.402 2.599 1M12 8V7m0 1v8m0 0v1m0-1c-1.11 0-2.08-.402-2.599-1M21 12a9 9 0 11-18 0 9 9 0 0118 0z" />
          </svg>
        </div>
        <div>
          <p class="font-semibold text-amber-800">Payment Required</p>
          <p class="text-sm text-amber-600 mt-1">Complete payment to start chatting with your dermatologist</p>
        </div>
        <router-link
          :to="`/my-consultations/${route.params.id}/payment`"
          class="px-6 py-2.5 bg-amber-500 text-white font-semibold rounded-xl hover:bg-amber-600 transition-colors"
        >
          Pay Now
        </router-link>
      </div>
    </div>

    <!-- Scheduled Waiting Banner -->
    <div v-else-if="isScheduledWaiting" class="bg-blue-50 border-t border-blue-200 px-4 py-5">
      <div class="flex flex-col items-center text-center gap-3">
        <div class="h-12 w-12 rounded-full bg-blue-100 flex items-center justify-center">
          <svg class="h-6 w-6 text-blue-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8v4l3 3m6-3a9 9 0 11-18 0 9 9 0 0118 0z" />
          </svg>
        </div>
        <div>
          <p class="font-semibold text-blue-800">Consultation Scheduled</p>
          <p class="text-sm text-blue-600 mt-1">
            Your consultation will begin on {{ formatScheduledDateTime(consultation.scheduled_at) }}
          </p>
          <p class="text-xs text-blue-500 mt-2">{{ countdownText }}</p>
        </div>
      </div>
    </div>

    <!-- Message Input -->
    <div v-else-if="canSendMessage" class="bg-white border-t border-gray-200 px-2 sm:px-4 py-2 sm:py-3">
      <div class="flex items-end gap-1.5 sm:gap-2">
        <!-- Attach Photo -->
        <label class="p-1.5 sm:p-2 text-gray-500 hover:text-blue-600 hover:bg-gray-100 rounded-lg cursor-pointer flex-shrink-0">
          <svg class="h-5 w-5 sm:h-6 sm:w-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 16l4.586-4.586a2 2 0 012.828 0L16 16m-2-2l1.586-1.586a2 2 0 012.828 0L20 14m-6-6h.01M6 20h12a2 2 0 002-2V6a2 2 0 00-2-2H6a2 2 0 00-2 2v12a2 2 0 002 2z" />
          </svg>
          <input
            type="file"
            accept="image/*"
            class="hidden"
            @change="sendImage"
          />
        </label>

        <!-- Text Input -->
        <div class="flex-1 relative">
          <textarea
            v-model="messageText"
            @keydown="handleKeydown"
            rows="1"
            class="w-full px-3 py-2 sm:px-4 sm:py-3 pr-10 sm:pr-12 border border-gray-300 rounded-xl focus:ring-2 focus:ring-blue-500 focus:border-blue-500 resize-none max-h-32 text-sm sm:text-base"
            placeholder="Type a message..."
            ref="messageInput"
          ></textarea>
        </div>

        <!-- Send Button -->
        <button
          @click="sendMessage"
          :disabled="!messageText.trim() || sending"
          class="p-2.5 sm:p-3 bg-blue-600 text-white rounded-xl hover:bg-blue-700 disabled:opacity-50 disabled:cursor-not-allowed flex-shrink-0"
        >
          <svg v-if="sending" class="h-5 w-5 animate-spin" fill="none" viewBox="0 0 24 24">
            <circle class="opacity-25" cx="12" cy="12" r="10" stroke="currentColor" stroke-width="4"></circle>
            <path class="opacity-75" fill="currentColor" d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4zm2 5.291A7.962 7.962 0 014 12H0c0 3.042 1.135 5.824 3 7.938l3-2.647z"></path>
          </svg>
          <svg v-else class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 19l9 2-9-18-9 18 9-2zm0 0v-8" />
          </svg>
        </button>
      </div>
    </div>

    <!-- Consultation Ended Message -->
    <div v-else-if="consultation?.status === 'completed' || consultation?.status === 'cancelled'" class="bg-gray-100 border-t border-gray-200 px-4 py-4 text-center">
      <p class="text-gray-500">This consultation has ended. You can no longer send messages.</p>
    </div>

    <!-- Incoming Call Overlay -->
    <div v-if="incomingCall" class="fixed inset-0 bg-black/70 z-50 flex items-center justify-center">
      <div class="bg-white rounded-2xl p-8 text-center max-w-sm mx-4 shadow-2xl">
        <div class="h-20 w-20 rounded-full bg-gradient-to-br from-green-500 to-green-600 flex items-center justify-center mx-auto mb-4 animate-bounce">
          <svg class="h-10 w-10 text-white" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 10l4.553-2.276A1 1 0 0121 8.618v6.764a1 1 0 01-1.447.894L15 14M5 18h8a2 2 0 002-2V8a2 2 0 00-2-2H5a2 2 0 00-2 2v8a2 2 0 002 2z" />
          </svg>
        </div>
        <h3 class="text-lg font-semibold text-gray-900">{{ incomingCall.callerName || 'Doctor' }}</h3>
        <p class="text-gray-500 mt-1">Incoming video call...</p>
        <div class="flex items-center justify-center gap-6 mt-6">
          <button @click="handleRejectCall" class="p-4 bg-red-600 text-white rounded-full hover:bg-red-700 shadow-lg">
            <svg class="h-7 w-7" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12" />
            </svg>
          </button>
          <button @click="handleAcceptCall" class="p-4 bg-green-600 text-white rounded-full hover:bg-green-700 shadow-lg animate-pulse">
            <svg class="h-7 w-7" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 10l4.553-2.276A1 1 0 0121 8.618v6.764a1 1 0 01-1.447.894L15 14M5 18h8a2 2 0 002-2V8a2 2 0 00-2-2H5a2 2 0 00-2 2v8a2 2 0 002 2z" />
            </svg>
          </button>
        </div>
      </div>
    </div>

    <!-- Image Modal -->
    <div
      v-if="selectedImage"
      class="fixed inset-0 bg-black/90 z-50 flex items-center justify-center p-4"
      @click="selectedImage = null"
    >
      <button class="absolute top-4 right-4 p-2 text-white hover:bg-white/20 rounded-lg">
        <svg class="h-6 w-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12" />
        </svg>
      </button>
      <img :src="selectedImage" alt="Full size" class="max-w-full max-h-full object-contain" />
    </div>
  </div>
</template>

<script setup>
import { ref, computed, watch, onMounted, onUnmounted, nextTick } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import { useAuthStore } from '@/stores/auth'
import { useVideoCall } from '@/composables/useVideoCall'
import api from '@/services/api'
import { useToast } from '@/composables/useToast'

const route = useRoute()
const router = useRouter()
const authStore = useAuthStore()
const toast = useToast()
const { connectSocket, incomingCall, acceptCall, rejectCall, disconnectSocket } = useVideoCall()

const consultation = ref(null)
const messages = ref([])
const loading = ref(true)
const messageText = ref('')
const sending = ref(false)
const showOptions = ref(false)
const selectedImage = ref(null)
const diagnosisDismissed = ref(false)
const diagnosisData = ref(null)
const messagesContainer = ref(null)
const messageInput = ref(null)

let refreshInterval = null
let diagnosisInterval = null
let countdownInterval = null
const countdownText = ref('')

const isAwaitingPayment = computed(() => {
  return consultation.value?.status === 'assigned' && !consultation.value?.is_paid
})

const canSendMessage = computed(() => {
  return consultation.value?.status === 'in_progress' && !consultation.value?.is_scheduled_waiting
})

const isScheduledWaiting = computed(() => {
  return consultation.value?.is_scheduled_waiting === true
})

function formatScheduledDateTime(dateStr) {
  if (!dateStr) return ''
  const d = new Date(dateStr)
  return d.toLocaleDateString('en-PH', { weekday: 'long', month: 'long', day: 'numeric', year: 'numeric', timeZone: 'Asia/Manila' })
    + ' at ' + d.toLocaleTimeString('en-PH', { hour: '2-digit', minute: '2-digit', timeZone: 'Asia/Manila' })
}

function updateCountdown() {
  if (!consultation.value?.scheduled_at) return
  const scheduled = new Date(consultation.value.scheduled_at)
  const now = new Date()
  const diff = scheduled - now
  if (diff <= 0) {
    countdownText.value = 'Starting now...'
    return
  }
  const days = Math.floor(diff / 86400000)
  const hours = Math.floor((diff % 86400000) / 3600000)
  const minutes = Math.floor((diff % 3600000) / 60000)
  if (days > 0) countdownText.value = `${days}d ${hours}h ${minutes}m remaining`
  else if (hours > 0) countdownText.value = `${hours}h ${minutes}m remaining`
  else countdownText.value = `${minutes}m remaining`
}

const diagnosisSeverityClass = computed(() => {
  const classes = {
    mild: 'bg-green-100 text-green-800',
    moderate: 'bg-yellow-100 text-yellow-800',
    severe: 'bg-orange-100 text-orange-800',
    critical: 'bg-red-100 text-red-800'
  }
  return classes[diagnosisData.value?.severity] || 'bg-gray-100 text-gray-800'
})

const diagnosisMedCount = computed(() => {
  return diagnosisData.value?.prescription?.items?.length || 0
})

const groupedMessages = computed(() => {
  const groups = {}
  messages.value.forEach(msg => {
    const date = new Date(msg.created_at).toDateString()
    if (!groups[date]) {
      groups[date] = []
    }
    groups[date].push(msg)
  })
  return groups
})

function getInitials(name) {
  return name?.split(' ').map(n => n[0]).join('').toUpperCase().slice(0, 2) || 'DR'
}

function isOwnMessage(message) {
  return message.sender_id === authStore.user?.id
}

function getImageUrl(path) {
  if (!path) return ''
  if (path.startsWith('http')) return path
  const baseUrl = (import.meta.env.VITE_API_BASE_URL || 'http://127.0.0.1:8000/api').replace(/\/api$/, '')
  return `${baseUrl}/storage/${path}`
}

function getStatusStyles(status) {
  const styles = {
    pending: 'bg-yellow-100 text-yellow-800',
    assigned: 'bg-blue-100 text-blue-800',
    in_progress: 'bg-purple-100 text-purple-800',
    completed: 'bg-green-100 text-green-800',
    cancelled: 'bg-red-100 text-red-800'
  }
  return styles[status] || 'bg-gray-100 text-gray-800'
}

function formatStatus(status) {
  return status?.replace(/_/g, ' ').replace(/\b\w/g, l => l.toUpperCase()) || 'Unknown'
}

function getTypeStyles(type) {
  const styles = { online_chat: 'bg-blue-100 text-blue-800', online_video: 'bg-purple-100 text-purple-800', in_person: 'bg-green-100 text-green-800' }
  return styles[type] || 'bg-gray-100 text-gray-800'
}

function formatConsultationType(type) {
  const labels = { online_chat: 'Online Chat', online_video: 'Video Call', in_person: 'In-Person' }
  return labels[type] || type || ''
}

function formatDateHeader(dateStr) {
  const date = new Date(dateStr)
  const today = new Date()
  const yesterday = new Date(today)
  yesterday.setDate(yesterday.getDate() - 1)

  if (date.toDateString() === today.toDateString()) return 'Today'
  if (date.toDateString() === yesterday.toDateString()) return 'Yesterday'
  
  return date.toLocaleDateString('en-PH', { weekday: 'long', month: 'short', day: 'numeric' })
}

function formatTime(dateStr) {
  return new Date(dateStr).toLocaleTimeString('en-PH', { hour: '2-digit', minute: '2-digit' })
}

function openImage(url) {
  selectedImage.value = url
}

function viewDetails() {
  showOptions.value = false
  router.push(`/my-consultations/${route.params.id}`)
}

function viewDiagnosis() {
  showOptions.value = false
  router.push(`/my-consultations/${route.params.id}/diagnosis`)
}

function handleKeydown(e) {
  if (e.key === 'Enter' && !e.shiftKey) {
    e.preventDefault()
    sendMessage()
  }
}

function scrollToBottom() {
  nextTick(() => {
    if (messagesContainer.value) {
      messagesContainer.value.scrollTop = messagesContainer.value.scrollHeight
    }
  })
}

async function loadConsultation() {
  try {
    loading.value = true
    const response = await api.get(`/patient/consultations/${route.params.id}`)
    if (response.data.success) {
      consultation.value = response.data.data
      messages.value = response.data.data.messages || []
      scrollToBottom()
    }
  } catch (err) {
    console.error('Failed to load consultation:', err)
  } finally {
    loading.value = false
  }
}

async function refreshMessages() {
  if (!canSendMessage.value && !isAwaitingPayment.value && !isScheduledWaiting.value) return

  // If awaiting payment or scheduled waiting, poll the consultation status
  if (isAwaitingPayment.value || isScheduledWaiting.value) {
    try {
      const res = await api.get(`/patient/consultations/${route.params.id}`)
      if (res.data.success) {
        consultation.value = res.data.data
        if (res.data.data.messages) {
          messages.value = res.data.data.messages
          scrollToBottom()
        }
      }
    } catch (err) {
      console.error('Failed to refresh consultation:', err)
    }
    return
  }
  
  try {
    const response = await api.get(`/patient/consultations/${route.params.id}/messages`)
    if (response.data.success) {
      const newMessages = response.data.data || []
      if (newMessages.length > messages.value.length) {
        messages.value = newMessages
        scrollToBottom()
      }
    }
  } catch (err) {
    console.error('Failed to refresh messages:', err)
  }
}

async function sendMessage() {
  if (!messageText.value.trim() || sending.value) return

  const text = messageText.value.trim()
  messageText.value = ''

  try {
    sending.value = true
    const response = await api.post(`/patient/consultations/${route.params.id}/messages`, {
      message: text
    })
    if (response.data.success) {
      messages.value.push(response.data.data)
      scrollToBottom()
    }
  } catch (err) {
    console.error('Failed to send message:', err)
    messageText.value = text // Restore on error
  } finally {
    sending.value = false
  }
}

async function sendImage(event) {
  const file = event.target.files[0]
  if (!file) return

  if (file.size > 5 * 1024 * 1024) {
    toast.warning('File size must be less than 5MB')
    return
  }

  try {
    sending.value = true
    const formData = new FormData()
    formData.append('image', file)

    const response = await api.post(`/patient/consultations/${route.params.id}/messages`, formData, {
      headers: { 'Content-Type': 'multipart/form-data' }
    })
    if (response.data.success) {
      messages.value.push(response.data.data)
      scrollToBottom()
    }
  } catch (err) {
    console.error('Failed to send image:', err)
  } finally {
    sending.value = false
    event.target.value = ''
  }
}

// Close dropdown when clicking outside
function handleClickOutside(e) {
  if (showOptions.value && !e.target.closest('button')) {
    showOptions.value = false
  }
}

async function fetchDiagnosis() {
  try {
    const response = await api.get(`/patient/consultations/${route.params.id}/diagnosis`)
    if (response.data.success && response.data.data) {
      diagnosisData.value = response.data.data
    }
  } catch (err) {
    // 404 is expected when no diagnosis exists yet
    if (err.response?.status !== 404) {
      console.error('Failed to fetch diagnosis:', err)
    }
  }
}

function handleAcceptCall() {
  const call = incomingCall.value
  const consultationId = call?.consultationId || route.params.id
  const callerId = call?.callerId
  // Navigate to video call page with accept params — VideoCall.vue will handle the actual acceptance
  router.push(`/my-consultations/${consultationId}/video-call?accept=true&callerId=${callerId}`)
}

function handleRejectCall() {
  rejectCall()
}

onMounted(() => {
  loadConsultation()
  refreshInterval = setInterval(refreshMessages, 3000)
  // Poll for diagnosis every 10 seconds (auto-detect when derma submits)
  fetchDiagnosis()
  diagnosisInterval = setInterval(fetchDiagnosis, 10000)
  document.addEventListener('click', handleClickOutside)
  // Countdown timer for scheduled consultations
  updateCountdown()
  countdownInterval = setInterval(updateCountdown, 30000)
  // Connect to signaling server for incoming call notifications
  if (authStore.token) {
    connectSocket(authStore.token)
  }
})

onUnmounted(() => {
  if (refreshInterval) {
    clearInterval(refreshInterval)
  }
  if (diagnosisInterval) {
    clearInterval(diagnosisInterval)
  }
  if (countdownInterval) {
    clearInterval(countdownInterval)
  }
  document.removeEventListener('click', handleClickOutside)
})
</script>
