<template>
  <div class="h-screen bg-gray-900 flex flex-col relative overflow-hidden">
    <!-- Top Bar -->
    <div class="absolute top-0 inset-x-0 z-20 flex items-center justify-between px-3 pt-3 safe-area-top">
      <div v-if="callState === 'connected'" class="flex items-center gap-2 bg-black/50 backdrop-blur-sm rounded-full px-3 py-1.5">
        <span :class="qualityDotClass" class="w-2 h-2 rounded-full"></span>
        <span class="text-xs text-white font-medium">{{ formatDuration(callDuration) }}</span>
      </div>
      <div v-else></div>
      <div class="bg-black/50 backdrop-blur-sm rounded-full px-3 py-1.5">
        <span class="text-xs text-white">{{ consultationNumber }}</span>
      </div>
    </div>

    <!-- Remote Video (Full Screen) -->
    <div class="flex-1 relative">
      <video
        v-if="remoteStream"
        ref="remoteVideoRef"
        autoplay
        playsinline
        class="w-full h-full object-cover"
      ></video>

      <!-- Remote user placeholder when no video -->
      <div v-if="!remoteStream || !remoteVideoEnabled" class="absolute inset-0 flex items-center justify-center bg-gray-800">
        <div class="text-center">
          <div class="h-24 w-24 sm:h-32 sm:w-32 rounded-full bg-gradient-to-br from-blue-500 to-blue-600 flex items-center justify-center mx-auto mb-4">
            <span class="text-white font-bold text-3xl sm:text-5xl">{{ getInitials(remoteName) }}</span>
          </div>
          <p class="text-white text-lg font-medium">{{ remoteName }}</p>
          <p v-if="!remoteVideoEnabled && callState === 'connected'" class="text-gray-400 text-sm mt-1">Camera off</p>
        </div>
      </div>

      <!-- Remote audio muted indicator -->
      <div v-if="!remoteAudioEnabled && callState === 'connected'" class="absolute top-14 left-3 z-20 bg-red-500/80 backdrop-blur-sm rounded-full px-2.5 py-1 flex items-center gap-1">
        <svg class="h-3.5 w-3.5 text-white" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5.586 15H4a1 1 0 01-1-1v-4a1 1 0 011-1h1.586l4.707-4.707C10.923 3.663 12 4.109 12 5v14c0 .891-1.077 1.337-1.707.707L5.586 15z" />
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17 14l2-2m0 0l2-2m-2 2l-2-2m2 2l2 2" />
        </svg>
        <span class="text-xs text-white">Muted</span>
      </div>

      <!-- Call Status Overlay -->
      <div v-if="callState !== 'connected'" class="absolute inset-0 flex items-center justify-center bg-gray-900/80 backdrop-blur-sm z-10">
        <div class="text-center">
          <!-- Ringing / Calling -->
          <div v-if="callState === 'ringing'" class="space-y-4">
            <div class="h-24 w-24 rounded-full bg-gradient-to-br from-blue-500 to-blue-600 flex items-center justify-center mx-auto animate-pulse">
              <span class="text-white font-bold text-3xl">{{ getInitials(remoteName) }}</span>
            </div>
            <p class="text-white text-xl font-medium">Calling {{ remoteName }}...</p>
            <p class="text-gray-400 text-sm">Waiting for answer</p>
            <button @click="hangup" class="mt-4 px-8 py-3 bg-red-600 text-white rounded-full hover:bg-red-700 font-medium">Cancel</button>
          </div>

          <!-- Incoming Call -->
          <div v-else-if="callState === 'incoming'" class="space-y-4">
            <div class="h-24 w-24 rounded-full bg-gradient-to-br from-green-500 to-green-600 flex items-center justify-center mx-auto animate-bounce">
              <svg class="h-10 w-10 text-white" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 10l4.553-2.276A1 1 0 0121 8.618v6.764a1 1 0 01-1.447.894L15 14M5 18h8a2 2 0 002-2V8a2 2 0 00-2-2H5a2 2 0 00-2 2v8a2 2 0 002 2z" />
              </svg>
            </div>
            <p class="text-white text-xl font-medium">{{ incomingCall?.callerName || 'Someone' }}</p>
            <p class="text-gray-400 text-sm">Incoming video call</p>
            <div class="flex items-center justify-center gap-6 mt-6">
              <button @click="rejectCall" class="p-4 bg-red-600 text-white rounded-full hover:bg-red-700">
                <svg class="h-8 w-8" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12" />
                </svg>
              </button>
              <button @click="acceptCall" class="p-4 bg-green-600 text-white rounded-full hover:bg-green-700 animate-pulse">
                <svg class="h-8 w-8" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 10l4.553-2.276A1 1 0 0121 8.618v6.764a1 1 0 01-1.447.894L15 14M5 18h8a2 2 0 002-2V8a2 2 0 00-2-2H5a2 2 0 00-2 2v8a2 2 0 002 2z" />
                </svg>
              </button>
            </div>
          </div>

          <!-- Connecting -->
          <div v-else-if="callState === 'connecting'" class="space-y-4">
            <div class="animate-spin rounded-full h-12 w-12 border-4 border-blue-500 border-t-transparent mx-auto"></div>
            <p class="text-white text-lg">Connecting...</p>
          </div>

          <!-- Ended -->
          <div v-else-if="callState === 'ended'" class="space-y-4">
            <p class="text-white text-xl font-medium">Call Ended</p>
            <p v-if="callDuration > 0" class="text-gray-400">Duration: {{ formatDuration(callDuration) }}</p>
            <button @click="goBack" class="mt-4 px-6 py-3 bg-blue-600 text-white rounded-full hover:bg-blue-700 font-medium">Back to Chat</button>
          </div>

          <!-- Error -->
          <div v-else-if="error" class="space-y-4">
            <div class="h-16 w-16 rounded-full bg-red-500/20 flex items-center justify-center mx-auto">
              <svg class="h-8 w-8 text-red-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 9v2m0 4h.01m-6.938 4h13.856c1.54 0 2.502-1.667 1.732-2.5L13.732 4c-.77-.833-1.964-.833-2.732 0L4.082 16.5c-.77.833.192 2.5 1.732 2.5z" />
              </svg>
            </div>
            <p class="text-white text-lg">{{ error }}</p>
            <button @click="goBack" class="mt-4 px-6 py-3 bg-blue-600 text-white rounded-full hover:bg-blue-700 font-medium">Go Back</button>
          </div>

          <!-- Idle (waiting to start) -->
          <div v-else class="space-y-4">
            <p class="text-white text-lg">Ready to call</p>
            <button @click="startCall" class="px-8 py-3 bg-green-600 text-white rounded-full hover:bg-green-700 font-medium flex items-center gap-2 mx-auto">
              <svg class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 10l4.553-2.276A1 1 0 0121 8.618v6.764a1 1 0 01-1.447.894L15 14M5 18h8a2 2 0 002-2V8a2 2 0 00-2-2H5a2 2 0 00-2 2v8a2 2 0 002 2z" />
              </svg>
              Start Video Call
            </button>
          </div>
        </div>
      </div>
    </div>

    <!-- Local Video (Picture-in-Picture) -->
    <div
      v-if="localStream && callState !== 'idle' && callState !== 'ended'"
      class="absolute bottom-28 sm:bottom-24 right-3 sm:right-4 z-20 w-24 h-32 sm:w-40 sm:h-56 rounded-xl sm:rounded-2xl overflow-hidden border-2 border-white/30 shadow-xl"
    >
      <video
        ref="localVideoRef"
        autoplay
        playsinline
        muted
        class="w-full h-full object-cover"
      ></video>
      <div v-if="!videoEnabled" class="absolute inset-0 bg-gray-800 flex items-center justify-center">
        <svg class="h-8 w-8 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 10l4.553-2.276A1 1 0 0121 8.618v6.764a1 1 0 01-1.447.894L15 14M5 18h8a2 2 0 002-2V8a2 2 0 00-2-2H5a2 2 0 00-2 2v8a2 2 0 002 2z" />
          <line x1="3" y1="3" x2="21" y2="21" stroke="currentColor" stroke-width="2" stroke-linecap="round" />
        </svg>
      </div>
    </div>

    <!-- Controls Bar -->
    <div v-if="callState === 'connected' || callState === 'connecting'" class="absolute bottom-0 inset-x-0 z-20">
      <div class="flex items-center justify-center gap-3 sm:gap-6 py-4 sm:py-6 pb-6 sm:pb-8 bg-gradient-to-t from-black/80 to-transparent safe-area-bottom">
        <!-- Toggle Audio -->
        <button
          @click="toggleAudio"
          :class="audioEnabled ? 'bg-white/20 hover:bg-white/30' : 'bg-red-600 hover:bg-red-700'"
          class="p-3 sm:p-4 rounded-full text-white transition-colors"
        >
          <svg v-if="audioEnabled" class="h-6 w-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 11a7 7 0 01-7 7m0 0a7 7 0 01-7-7m7 7v4m0 0H8m4 0h4m-4-8a3 3 0 01-3-3V5a3 3 0 116 0v6a3 3 0 01-3 3z" />
          </svg>
          <svg v-else class="h-6 w-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5.586 15H4a1 1 0 01-1-1v-4a1 1 0 011-1h1.586l4.707-4.707C10.923 3.663 12 4.109 12 5v14c0 .891-1.077 1.337-1.707.707L5.586 15z" />
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17 14l2-2m0 0l2-2m-2 2l-2-2m2 2l2 2" />
          </svg>
        </button>

        <!-- Toggle Video -->
        <button
          @click="toggleVideo"
          :class="videoEnabled ? 'bg-white/20 hover:bg-white/30' : 'bg-red-600 hover:bg-red-700'"
          class="p-3 sm:p-4 rounded-full text-white transition-colors"
        >
          <svg v-if="videoEnabled" class="h-6 w-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 10l4.553-2.276A1 1 0 0121 8.618v6.764a1 1 0 01-1.447.894L15 14M5 18h8a2 2 0 002-2V8a2 2 0 00-2-2H5a2 2 0 00-2 2v8a2 2 0 002 2z" />
          </svg>
          <svg v-else class="h-6 w-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 10l4.553-2.276A1 1 0 0121 8.618v6.764a1 1 0 01-1.447.894L15 14M5 18h8a2 2 0 002-2V8a2 2 0 00-2-2H5a2 2 0 00-2 2v8a2 2 0 002 2z" />
            <line x1="3" y1="3" x2="21" y2="21" stroke="currentColor" stroke-width="2" stroke-linecap="round" />
          </svg>
        </button>

        <!-- Switch Camera (mobile) -->
        <button @click="switchCamera" class="p-3 sm:p-4 rounded-full bg-white/20 hover:bg-white/30 text-white transition-colors sm:hidden">
          <svg class="h-6 w-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 4v5h.582m15.356 2A8.001 8.001 0 004.582 9m0 0H9m11 11v-5h-.581m0 0a8.003 8.003 0 01-15.357-2m15.357 2H15" />
          </svg>
        </button>

        <!-- Screen Share (desktop) -->
        <button @click="shareScreen" class="hidden sm:block p-3 sm:p-4 rounded-full bg-white/20 hover:bg-white/30 text-white transition-colors">
          <svg class="h-6 w-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9.75 17L9 20l-1 1h8l-1-1-.75-3M3 13h18M5 17h14a2 2 0 002-2V5a2 2 0 00-2-2H5a2 2 0 00-2 2v10a2 2 0 002 2z" />
          </svg>
        </button>

        <!-- Hang Up -->
        <button @click="hangup" class="p-3 sm:p-4 rounded-full bg-red-600 hover:bg-red-700 text-white transition-colors">
          <svg class="h-6 w-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M16 8l2-2m0 0l2-2m-2 2l-2-2m2 2l2 2M5 3a2 2 0 00-2 2v1c0 8.284 6.716 15 15 15h1a2 2 0 002-2v-3.28a1 1 0 00-.684-.948l-4.493-1.498a1 1 0 00-1.21.502l-1.13 2.257a11.042 11.042 0 01-5.516-5.517l2.257-1.128a1 1 0 00.502-1.21L9.228 3.683A1 1 0 008.279 3H5z" />
          </svg>
        </button>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, computed, watch, onMounted, onUnmounted, nextTick } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import { useAuthStore } from '@/stores/auth'
import { useVideoCall } from '@/composables/useVideoCall'
import api from '@/services/api'

const route = useRoute()
const router = useRouter()
const authStore = useAuthStore()

const {
  localStream, remoteStream, callState, audioEnabled, videoEnabled,
  remoteAudioEnabled, remoteVideoEnabled, callDuration, connectionQuality,
  incomingCall, error,
  connectSocket, initiateCall, acceptCall, acceptCallDirect, rejectCall, hangup,
  toggleAudio, toggleVideo, switchCamera, shareScreen, formatDuration
} = useVideoCall()

const localVideoRef = ref(null)
const remoteVideoRef = ref(null)
const consultation = ref(null)
const consultationNumber = ref('')
const remoteName = ref('')
const isInitiator = ref(false)

const qualityDotClass = computed(() => ({
  'bg-green-400': connectionQuality.value === 'good',
  'bg-yellow-400': connectionQuality.value === 'fair',
  'bg-red-400': connectionQuality.value === 'poor'
}))

function getInitials(name) {
  return name?.split(' ').map(n => n[0]).join('').toUpperCase().slice(0, 2) || '?'
}

function goBack() {
  const id = route.params.id
  const isPatient = authStore.user?.roles?.includes('patient') || authStore.user?.user_type === 'patient'
  router.push(isPatient ? `/my-consultations/${id}/chat` : `/consultations/${id}`)
}

async function loadConsultation() {
  try {
    const id = route.params.id
    const isPatient = authStore.user?.roles?.includes('patient') || authStore.user?.user_type === 'patient'
    const endpoint = isPatient ? `/patient/consultations/${id}` : `/consultations/${id}`
    const response = await api.get(endpoint)
    if (response.data.success) {
      consultation.value = response.data.data
      consultationNumber.value = consultation.value.consultation_number || ''
      if (isPatient) {
        remoteName.value = consultation.value.dermatologist?.name || 'Dermatologist'
      } else {
        remoteName.value = consultation.value.patient?.name || 'Patient'
      }
    }
  } catch (err) {
    error.value = 'Failed to load consultation'
  }
}

async function startCall() {
  if (!consultation.value) return
  const isPatient = authStore.user?.roles?.includes('patient') || authStore.user?.user_type === 'patient'
  const targetUserId = isPatient ? consultation.value.dermatologist_id : consultation.value.patient_id
  isInitiator.value = true
  await initiateCall(targetUserId, consultation.value.id)
}

// Sync video elements with streams (nextTick needed because v-if renders after ref changes)
watch(localStream, async (stream) => {
  if (stream) {
    await nextTick()
    if (localVideoRef.value) {
      localVideoRef.value.srcObject = stream
    }
  }
})

watch(remoteStream, async (stream) => {
  if (stream) {
    await nextTick()
    if (remoteVideoRef.value) {
      remoteVideoRef.value.srcObject = stream
    }
  }
})

// Auto-start if query param says so
onMounted(async () => {
  const sock = connectSocket(authStore.token, { isVideoCallPage: true })
  await loadConsultation()

  if (route.query.accept === 'true' && route.query.callerId && consultation.value) {
    // Accepting an incoming call from chat page — wait for socket to connect
    const waitForSocket = () => new Promise(resolve => {
      if (sock.connected) return resolve()
      sock.once('connect', resolve)
    })
    await waitForSocket()
    await acceptCallDirect(route.query.callerId, consultation.value.id)
  } else if (route.query.autoStart === 'true' && consultation.value) {
    startCall()
  }
})
</script>

<style scoped>
/* Safe area for iOS notch/home indicator */
.safe-area-top {
  padding-top: max(0.75rem, env(safe-area-inset-top));
}
.safe-area-bottom {
  padding-bottom: max(1.5rem, env(safe-area-inset-bottom));
}
</style>
