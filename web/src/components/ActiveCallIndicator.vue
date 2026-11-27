<template>
  <Teleport to="body">
    <!-- Floating call indicator — visible when in a call but NOT on the video call page -->
    <div
      v-if="showIndicator"
      @click="returnToCall"
      class="fixed top-3 left-1/2 -translate-x-1/2 z-[9999] cursor-pointer select-none"
    >
      <div class="flex items-center gap-2.5 bg-green-600 hover:bg-green-700 text-white rounded-full pl-3 pr-4 py-2 shadow-lg transition-all hover:scale-105">
        <!-- Pulsing dot -->
        <span class="relative flex h-2.5 w-2.5">
          <span class="animate-ping absolute inline-flex h-full w-full rounded-full bg-green-300 opacity-75"></span>
          <span class="relative inline-flex rounded-full h-2.5 w-2.5 bg-white"></span>
        </span>

        <!-- Video icon -->
        <svg class="h-4 w-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 10l4.553-2.276A1 1 0 0121 8.618v6.764a1 1 0 01-1.447.894L15 14M5 18h8a2 2 0 002-2V8a2 2 0 00-2-2H5a2 2 0 00-2 2v8a2 2 0 002 2z" />
        </svg>

        <!-- Duration -->
        <span class="text-sm font-medium tabular-nums">{{ formatDuration(callDuration) }}</span>

        <!-- Tap to return label -->
        <span class="text-xs opacity-80 hidden sm:inline">Tap to return</span>
      </div>
    </div>

    <!-- Ringing indicator — shows when calling but navigated away -->
    <div
      v-else-if="showRinging"
      @click="returnToCall"
      class="fixed top-3 left-1/2 -translate-x-1/2 z-[9999] cursor-pointer select-none"
    >
      <div class="flex items-center gap-2.5 bg-blue-600 hover:bg-blue-700 text-white rounded-full pl-3 pr-4 py-2 shadow-lg transition-all hover:scale-105 animate-pulse">
        <svg class="h-4 w-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 10l4.553-2.276A1 1 0 0121 8.618v6.764a1 1 0 01-1.447.894L15 14M5 18h8a2 2 0 002-2V8a2 2 0 00-2-2H5a2 2 0 00-2 2v8a2 2 0 002 2z" />
        </svg>
        <span class="text-sm font-medium">Calling...</span>
        <span class="text-xs opacity-80 hidden sm:inline">Tap to return</span>
      </div>
    </div>
  </Teleport>
</template>

<script setup>
import { computed } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import { useActiveCall } from '@/composables/useVideoCall'
import { useAuthStore } from '@/stores/auth'

const route = useRoute()
const router = useRouter()
const authStore = useAuthStore()
const { callState, callDuration, activeConsultationId, formatDuration } = useActiveCall()

const isOnVideoCallPage = computed(() => {
  return route.path.includes('/video-call')
})

const showIndicator = computed(() => {
  return (callState.value === 'connected' || callState.value === 'connecting') && !isOnVideoCallPage.value
})

const showRinging = computed(() => {
  return callState.value === 'ringing' && !isOnVideoCallPage.value
})

function returnToCall() {
  if (!activeConsultationId.value) return
  const isPatient = authStore.user?.roles?.includes('patient') || authStore.user?.user_type === 'patient'
  const path = isPatient
    ? `/my-consultations/${activeConsultationId.value}/video-call`
    : `/consultations/${activeConsultationId.value}/video-call`
  router.push(path)
}
</script>
