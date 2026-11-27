<template>
  <div class="min-h-screen flex items-center justify-center bg-gray-50 py-12 px-4">
    <div class="max-w-md w-full text-center">
      <!-- Icon -->
      <div class="mx-auto h-20 w-20 bg-blue-100 rounded-full flex items-center justify-center mb-6">
        <svg class="h-10 w-10 text-blue-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M3 8l7.89 5.26a2 2 0 002.22 0L21 8M5 19h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v10a2 2 0 002 2z" />
        </svg>
      </div>

      <!-- Content -->
      <h2 class="text-2xl font-bold text-gray-900 mb-2">Verify Your Email</h2>
      <p class="text-gray-600 mb-6">
        We've sent a verification link to<br />
        <span class="font-medium text-gray-900">{{ authStore.user?.email }}</span>
      </p>

      <!-- Card -->
      <div class="bg-white shadow-sm rounded-2xl border border-gray-200 p-6 mb-6">
        <div class="space-y-4">
          <!-- Status Message -->
          <div v-if="message" :class="[
            'rounded-lg p-4',
            messageType === 'success' ? 'bg-green-50 border border-green-200' : 'bg-red-50 border border-red-200'
          ]">
            <div class="flex items-center">
              <svg v-if="messageType === 'success'" class="h-5 w-5 text-green-600 flex-shrink-0" fill="currentColor" viewBox="0 0 20 20">
                <path fill-rule="evenodd" d="M10 18a8 8 0 100-16 8 8 0 000 16zm3.707-9.293a1 1 0 00-1.414-1.414L9 10.586 7.707 9.293a1 1 0 00-1.414 1.414l2 2a1 1 0 001.414 0l4-4z" clip-rule="evenodd" />
              </svg>
              <svg v-else class="h-5 w-5 text-red-600 flex-shrink-0" fill="currentColor" viewBox="0 0 20 20">
                <path fill-rule="evenodd" d="M10 18a8 8 0 100-16 8 8 0 000 16zM8.707 7.293a1 1 0 00-1.414 1.414L8.586 10l-1.293 1.293a1 1 0 101.414 1.414L10 11.414l1.293 1.293a1 1 0 001.414-1.414L11.414 10l1.293-1.293a1 1 0 00-1.414-1.414L10 8.586 8.707 7.293z" clip-rule="evenodd" />
              </svg>
              <p :class="['ml-3 text-sm font-medium', messageType === 'success' ? 'text-green-800' : 'text-red-800']">
                {{ message }}
              </p>
            </div>
          </div>

          <!-- Instructions -->
          <div class="text-left">
            <p class="text-sm text-gray-600 mb-3">Please check your email and click the verification link. If you don't see it:</p>
            <ul class="text-sm text-gray-600 space-y-2">
              <li class="flex items-start">
                <svg class="h-5 w-5 text-gray-400 mr-2 flex-shrink-0" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z" />
                </svg>
                Check your spam or junk folder
              </li>
              <li class="flex items-start">
                <svg class="h-5 w-5 text-gray-400 mr-2 flex-shrink-0" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z" />
                </svg>
                Make sure you entered the correct email
              </li>
              <li class="flex items-start">
                <svg class="h-5 w-5 text-gray-400 mr-2 flex-shrink-0" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z" />
                </svg>
                Wait a few minutes for the email to arrive
              </li>
            </ul>
          </div>

          <!-- Resend Button -->
          <button
            @click="resendVerification"
            :disabled="loading || resendCooldown > 0"
            class="w-full flex justify-center items-center py-3 px-4 border border-transparent text-sm font-semibold rounded-lg text-white bg-blue-600 hover:bg-blue-700 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-blue-500 disabled:opacity-50 disabled:cursor-not-allowed shadow-sm transition"
          >
            <svg v-if="loading" class="animate-spin -ml-1 mr-3 h-5 w-5 text-white" fill="none" viewBox="0 0 24 24">
              <circle class="opacity-25" cx="12" cy="12" r="10" stroke="currentColor" stroke-width="4"></circle>
              <path class="opacity-75" fill="currentColor" d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4zm2 5.291A7.962 7.962 0 014 12H0c0 3.042 1.135 5.824 3 7.938l3-2.647z"></path>
            </svg>
            <span v-if="resendCooldown > 0">Resend in {{ resendCooldown }}s</span>
            <span v-else-if="loading">Sending...</span>
            <span v-else>Resend Verification Email</span>
          </button>

          <!-- Refresh Status -->
          <button
            @click="checkVerificationStatus"
            :disabled="checkingStatus"
            class="w-full flex justify-center items-center py-3 px-4 border border-gray-300 text-sm font-semibold rounded-lg text-gray-700 bg-white hover:bg-gray-50 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-blue-500 disabled:opacity-50 disabled:cursor-not-allowed shadow-sm transition"
          >
            <svg v-if="checkingStatus" class="animate-spin -ml-1 mr-3 h-5 w-5 text-gray-600" fill="none" viewBox="0 0 24 24">
              <circle class="opacity-25" cx="12" cy="12" r="10" stroke="currentColor" stroke-width="4"></circle>
              <path class="opacity-75" fill="currentColor" d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4zm2 5.291A7.962 7.962 0 014 12H0c0 3.042 1.135 5.824 3 7.938l3-2.647z"></path>
            </svg>
            <svg v-else class="h-5 w-5 mr-2 text-gray-500" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 4v5h.582m15.356 2A8.001 8.001 0 004.582 9m0 0H9m11 11v-5h-.581m0 0a8.003 8.003 0 01-15.357-2m15.357 2H15" />
            </svg>
            {{ checkingStatus ? 'Checking...' : 'I\'ve verified my email' }}
          </button>
        </div>
      </div>

      <!-- Dermatologist Credential Notice -->
      <div v-if="authStore.user?.user_type === 'dermatologist' || authStore.user?.user_type === 'branch_manager'" class="bg-amber-50 border border-amber-200 rounded-xl p-4 mb-6">
        <div class="flex items-start">
          <svg class="h-5 w-5 text-amber-600 flex-shrink-0 mt-0.5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 9v2m0 4h.01m-6.938 4h13.856c1.54 0 2.502-1.667 1.732-3L13.732 4c-.77-1.333-2.694-1.333-3.464 0L3.34 16c-.77 1.333.192 3 1.732 3z" />
          </svg>
          <div class="ml-3 text-left">
            <p class="text-sm font-medium text-amber-800">Credential Verification Required</p>
            <p class="text-sm text-amber-700 mt-1">
              After verifying your email, you'll need to submit your credentials for review before you can access all features.
            </p>
          </div>
        </div>
      </div>

      <!-- Logout Link -->
      <button
        @click="handleLogout"
        class="text-sm text-gray-500 hover:text-gray-700 transition"
      >
        Sign out and use a different account
      </button>
    </div>
  </div>
</template>

<script setup>
import { ref, onMounted, onUnmounted } from 'vue'
import { useRouter } from 'vue-router'
import { useAuthStore } from '@/stores/auth'
import { authService } from '@/services'

const router = useRouter()
const authStore = useAuthStore()

const loading = ref(false)
const checkingStatus = ref(false)
const message = ref('')
const messageType = ref('success')
const resendCooldown = ref(0)

let cooldownInterval = null

const resendVerification = async () => {
  if (resendCooldown.value > 0) return

  try {
    loading.value = true
    message.value = ''

    await authService.resendEmailVerification()

    message.value = 'Verification email sent successfully!'
    messageType.value = 'success'

    // Start cooldown
    resendCooldown.value = 60
    cooldownInterval = setInterval(() => {
      resendCooldown.value--
      if (resendCooldown.value <= 0) {
        clearInterval(cooldownInterval)
      }
    }, 1000)
  } catch (err) {
    message.value = err.response?.data?.message || 'Failed to send verification email. Please try again.'
    messageType.value = 'error'
  } finally {
    loading.value = false
  }
}

const checkVerificationStatus = async () => {
  try {
    checkingStatus.value = true
    message.value = ''

    await authStore.fetchUser()

    if (authStore.user?.email_verified_at) {
      message.value = 'Email verified successfully!'
      messageType.value = 'success'

      // Redirect based on user type
      setTimeout(() => {
        if (authStore.user?.needs_verification || authStore.user?.approval_status === 'pending') {
          router.push('/credential-submission')
        } else {
          router.push('/')
        }
      }, 1500)
    } else {
      message.value = 'Email not verified yet. Please check your inbox.'
      messageType.value = 'error'
    }
  } catch (err) {
    message.value = 'Failed to check verification status. Please try again.'
    messageType.value = 'error'
  } finally {
    checkingStatus.value = false
  }
}

const handleLogout = async () => {
  await authStore.logout()
  router.push('/login')
}

onMounted(() => {
  // Auto-check verification status every 10 seconds
  const autoCheck = setInterval(async () => {
    if (!checkingStatus.value) {
      try {
        await authStore.fetchUser()
        if (authStore.user?.email_verified_at) {
          clearInterval(autoCheck)
          message.value = 'Email verified successfully!'
          messageType.value = 'success'
          setTimeout(() => {
            if (authStore.user?.needs_verification || authStore.user?.approval_status === 'pending') {
              router.push('/credential-submission')
            } else {
              router.push('/')
            }
          }, 1500)
        }
      } catch (err) {
        // Silently fail on auto-check
      }
    }
  }, 10000)

  onUnmounted(() => {
    clearInterval(autoCheck)
    if (cooldownInterval) {
      clearInterval(cooldownInterval)
    }
  })
})
</script>
