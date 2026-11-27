<template>
  <div class="min-h-screen flex items-center justify-center bg-gray-50 py-12 px-4">
    <div class="max-w-md w-full">
      <!-- Loading State -->
      <div v-if="verifying" class="text-center">
        <div class="mx-auto h-16 w-16 bg-blue-600 rounded-2xl flex items-center justify-center shadow-lg animate-pulse">
          <svg class="h-9 w-9 text-white" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M3 8l7.89 5.26a2 2 0 002.22 0L21 8M5 19h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v10a2 2 0 002 2z" />
          </svg>
        </div>
        <h2 class="mt-6 text-xl font-semibold text-gray-900">Verifying Invitation...</h2>
        <p class="mt-2 text-sm text-gray-600">Please wait while we verify your invitation.</p>
      </div>

      <!-- Invalid/Expired Token -->
      <div v-else-if="tokenError" class="text-center">
        <div class="mx-auto h-16 w-16 bg-red-100 rounded-2xl flex items-center justify-center shadow-lg">
          <svg class="h-9 w-9 text-red-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12" />
          </svg>
        </div>
        <h2 class="mt-6 text-xl font-semibold text-gray-900">Invalid Invitation</h2>
        <p class="mt-2 text-sm text-gray-600">{{ tokenError }}</p>
        <router-link 
          to="/login" 
          class="mt-6 inline-flex items-center px-4 py-2 border border-transparent text-sm font-medium rounded-lg text-white bg-blue-600 hover:bg-blue-700"
        >
          Go to Login
        </router-link>
      </div>

      <!-- Success State -->
      <div v-else-if="successMessage" class="text-center">
        <div class="mx-auto h-16 w-16 bg-green-100 rounded-2xl flex items-center justify-center shadow-lg">
          <svg class="h-9 w-9 text-green-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7" />
          </svg>
        </div>
        <h2 class="mt-6 text-xl font-semibold text-gray-900">Registration Successful!</h2>
        <p class="mt-2 text-sm text-gray-600">{{ successMessage }}</p>
        <p class="mt-4 text-xs text-gray-400">Redirecting to login page...</p>
        <router-link 
          to="/login" 
          class="mt-4 inline-flex items-center px-4 py-2 border border-transparent text-sm font-medium rounded-lg text-white bg-blue-600 hover:bg-blue-700"
        >
          Go to Login Now
        </router-link>
      </div>

      <!-- Registration Form -->
      <div v-else>
        <!-- Header -->
        <div class="text-center mb-8">
          <div class="mx-auto h-16 w-16 bg-green-600 rounded-2xl flex items-center justify-center shadow-lg">
            <svg class="h-9 w-9 text-white" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M18 9v3m0 0v3m0-3h3m-3 0h-3m-2-5a4 4 0 11-8 0 4 4 0 018 0zM3 20a6 6 0 0112 0v1H3v-1z" />
            </svg>
          </div>
          <h2 class="mt-6 text-3xl font-bold text-gray-900">Join {{ invitation?.clinic_name }}</h2>
          <p class="mt-2 text-sm text-gray-600">Complete your registration to join as {{ getRoleLabel(invitation?.role) }}</p>
        </div>

        <!-- Invitation Details Card -->
        <div class="bg-blue-50 border border-blue-200 rounded-xl p-4 mb-6">
          <div class="flex items-start">
            <svg class="h-5 w-5 text-blue-600 mt-0.5 flex-shrink-0" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M13 16h-1v-4h-1m1-4h.01M21 12a9 9 0 11-18 0 9 9 0 0118 0z" />
            </svg>
            <div class="ml-3">
              <p class="text-sm font-medium text-blue-800">You've been invited by {{ invitation?.inviter_name }}</p>
              <p class="mt-1 text-sm text-blue-700">
                Invited email: <strong>{{ invitation?.email }}</strong>
              </p>
            </div>
          </div>
        </div>

        <!-- Registration Form -->
        <div class="bg-white shadow-sm rounded-2xl border border-gray-200">
          <form class="p-8 space-y-6" @submit.prevent="handleRegister">
            <div class="space-y-5">
              <!-- Full Name -->
              <div>
                <label for="name" class="block text-sm font-medium text-gray-700 mb-2">Full Name</label>
                <input
                  id="name"
                  v-model="form.name"
                  type="text"
                  required
                  class="block w-full px-4 py-3 border border-gray-300 rounded-lg shadow-sm placeholder-gray-400 focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent transition"
                  placeholder="Enter your full name"
                />
                <p v-if="errors.name" class="mt-1 text-sm text-red-600">{{ errors.name }}</p>
              </div>

              <!-- Email (Read-only) -->
              <div>
                <label for="email" class="block text-sm font-medium text-gray-700 mb-2">Email Address</label>
                <input
                  id="email"
                  :value="invitation?.email"
                  type="email"
                  disabled
                  class="block w-full px-4 py-3 border border-gray-200 bg-gray-50 rounded-lg text-gray-500 cursor-not-allowed"
                />
                <p class="mt-1 text-xs text-gray-500">Email is pre-filled from your invitation and cannot be changed.</p>
              </div>

              <!-- Phone Number -->
              <div>
                <label for="phone" class="block text-sm font-medium text-gray-700 mb-2">Phone Number</label>
                <input
                  id="phone"
                  v-model="form.phoneNumber"
                  type="tel"
                  required
                  class="block w-full px-4 py-3 border border-gray-300 rounded-lg shadow-sm placeholder-gray-400 focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent transition"
                  placeholder="+639XXXXXXXXX"
                />
                <p v-if="errors.phone_number" class="mt-1 text-sm text-red-600">{{ errors.phone_number }}</p>
              </div>

              <!-- Password -->
              <div>
                <label for="password" class="block text-sm font-medium text-gray-700 mb-2">Password</label>
                <div class="relative">
                  <input
                    id="password"
                    v-model="form.password"
                    :type="showPassword ? 'text' : 'password'"
                    required
                    class="block w-full px-4 py-3 pr-12 border border-gray-300 rounded-lg shadow-sm placeholder-gray-400 focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent transition"
                    placeholder="••••••••"
                  />
                  <button
                    type="button"
                    @click="showPassword = !showPassword"
                    class="absolute inset-y-0 right-0 pr-4 flex items-center text-gray-500 hover:text-gray-700"
                  >
                    <svg v-if="showPassword" class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                      <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M13.875 18.825A10.05 10.05 0 0112 19c-4.478 0-8.268-2.943-9.543-7a9.97 9.97 0 011.563-3.029m5.858.908a3 3 0 114.243 4.243M9.878 9.878l4.242 4.242M9.88 9.88l-3.29-3.29m7.532 7.532l3.29 3.29M3 3l3.59 3.59m0 0A9.953 9.953 0 0112 5c4.478 0 8.268 2.943 9.543 7a10.025 10.025 0 01-4.132 5.411m0 0L21 21" />
                    </svg>
                    <svg v-else class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                      <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 12a3 3 0 11-6 0 3 3 0 016 0z" />
                      <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M2.458 12C3.732 7.943 7.523 5 12 5c4.478 0 8.268 2.943 9.542 7-1.274 4.057-5.064 7-9.542 7-4.477 0-8.268-2.943-9.542-7z" />
                    </svg>
                  </button>
                </div>
                <p v-if="errors.password" class="mt-1 text-sm text-red-600">{{ errors.password }}</p>
              </div>

              <!-- Confirm Password -->
              <div>
                <label for="confirmPassword" class="block text-sm font-medium text-gray-700 mb-2">Confirm Password</label>
                <div class="relative">
                  <input
                    id="confirmPassword"
                    v-model="form.passwordConfirmation"
                    :type="showConfirmPassword ? 'text' : 'password'"
                    required
                    class="block w-full px-4 py-3 pr-12 border border-gray-300 rounded-lg shadow-sm placeholder-gray-400 focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent transition"
                    placeholder="••••••••"
                  />
                  <button
                    type="button"
                    @click="showConfirmPassword = !showConfirmPassword"
                    class="absolute inset-y-0 right-0 pr-4 flex items-center text-gray-500 hover:text-gray-700"
                  >
                    <svg v-if="showConfirmPassword" class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                      <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M13.875 18.825A10.05 10.05 0 0112 19c-4.478 0-8.268-2.943-9.543-7a9.97 9.97 0 011.563-3.029m5.858.908a3 3 0 114.243 4.243M9.878 9.878l4.242 4.242M9.88 9.88l-3.29-3.29m7.532 7.532l3.29 3.29M3 3l3.59 3.59m0 0A9.953 9.953 0 0112 5c4.478 0 8.268 2.943 9.543 7a10.025 10.025 0 01-4.132 5.411m0 0L21 21" />
                    </svg>
                    <svg v-else class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                      <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 12a3 3 0 11-6 0 3 3 0 016 0z" />
                      <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M2.458 12C3.732 7.943 7.523 5 12 5c4.478 0 8.268 2.943 9.542 7-1.274 4.057-5.064 7-9.542 7-4.477 0-8.268-2.943-9.542-7z" />
                    </svg>
                  </button>
                </div>
                <p v-if="form.password && form.passwordConfirmation && form.password !== form.passwordConfirmation" class="mt-1 text-sm text-red-600">
                  Passwords do not match
                </p>
              </div>
            </div>

            <!-- Error Message -->
            <div v-if="error" class="rounded-lg bg-red-50 border border-red-200 p-4">
              <div class="flex">
                <svg class="h-5 w-5 text-red-600 flex-shrink-0" fill="currentColor" viewBox="0 0 20 20">
                  <path fill-rule="evenodd" d="M10 18a8 8 0 100-16 8 8 0 000 16zM8.707 7.293a1 1 0 00-1.414 1.414L8.586 10l-1.293 1.293a1 1 0 101.414 1.414L10 11.414l1.293 1.293a1 1 0 001.414-1.414L11.414 10l1.293-1.293a1 1 0 00-1.414-1.414L10 8.586 8.707 7.293z" clip-rule="evenodd" />
                </svg>
                <p class="ml-3 text-sm font-medium text-red-800">{{ error }}</p>
              </div>
            </div>

            <!-- Dermatologist Info -->
            <div v-if="invitation?.role === 'dermatologist'" class="rounded-lg bg-amber-50 border border-amber-200 p-4">
              <div class="flex">
                <svg class="h-5 w-5 text-amber-600 flex-shrink-0 mt-0.5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M13 16h-1v-4h-1m1-4h.01M21 12a9 9 0 11-18 0 9 9 0 0118 0z" />
                </svg>
                <p class="ml-3 text-sm text-amber-800">
                  As a dermatologist, you'll need to submit your credentials for verification after registration. You'll be guided through this process after creating your account.
                </p>
              </div>
            </div>

            <!-- Submit Button -->
            <button
              type="submit"
              :disabled="loading || !isFormValid"
              class="relative w-full flex justify-center items-center py-3 px-4 border border-transparent text-sm font-semibold rounded-lg text-white bg-green-600 hover:bg-green-700 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-green-500 disabled:opacity-50 disabled:cursor-not-allowed shadow-sm transition"
            >
              <svg v-if="loading" class="animate-spin -ml-1 mr-3 h-5 w-5 text-white" fill="none" viewBox="0 0 24 24">
                <circle class="opacity-25" cx="12" cy="12" r="10" stroke="currentColor" stroke-width="4"></circle>
                <path class="opacity-75" fill="currentColor" d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4zm2 5.291A7.962 7.962 0 014 12H0c0 3.042 1.135 5.824 3 7.938l3-2.647z"></path>
              </svg>
              {{ loading ? 'Creating account...' : 'Join Clinic' }}
            </button>

            <!-- Already have account -->
            <p class="text-center text-sm text-gray-600">
              Already have an account?
              <router-link to="/login" class="font-medium text-blue-600 hover:text-blue-500">
                Sign in
              </router-link>
            </p>
          </form>
        </div>
      </div>

      <!-- Footer -->
      <p class="mt-6 text-center text-xs text-gray-500">© 2026 DermaApp. All rights reserved.</p>
    </div>
  </div>
</template>

<script setup>
import { ref, reactive, computed, onMounted } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import api from '@/services/api'

const route = useRoute()
const router = useRouter()

const token = computed(() => route.params.token)

const form = reactive({
  name: '',
  phoneNumber: '',
  password: '',
  passwordConfirmation: ''
})

const errors = reactive({})
const showPassword = ref(false)
const showConfirmPassword = ref(false)
const loading = ref(false)
const verifying = ref(true)
const error = ref('')
const tokenError = ref('')
const invitation = ref(null)
const successMessage = ref('')

const isFormValid = computed(() => {
  return (
    form.name &&
    form.phoneNumber &&
    form.password &&
    form.passwordConfirmation &&
    form.password === form.passwordConfirmation &&
    form.password.length >= 8
  )
})

const getRoleLabel = (role) => {
  const labels = {
    'dermatologist': 'Dermatologist',
    'staff': 'Staff Member',
    'branch_manager': 'Branch Manager',
    'clinic_manager': 'Branch Manager'
  }
  return labels[role] || role
}

const verifyToken = async () => {
  try {
    verifying.value = true
    const response = await api.get(`/invitations/verify/${token.value}`)
    invitation.value = response.data.data
  } catch (err) {
    tokenError.value = err.response?.data?.message || 'This invitation is invalid or has expired.'
  } finally {
    verifying.value = false
  }
}

const handleRegister = async () => {
  if (!isFormValid.value) return

  try {
    loading.value = true
    error.value = ''
    Object.keys(errors).forEach(key => delete errors[key])

    const response = await api.post(`/invitations/accept/${token.value}`, {
      name: form.name,
      phone_number: form.phoneNumber,
      password: form.password,
      password_confirmation: form.passwordConfirmation
    })

    const { token: authToken, user } = response.data.data

    if (user.user_type === 'dermatologist' && authToken) {
      // Dermatologists auto-login to submit credentials immediately
      localStorage.setItem('auth_token', authToken)
      router.push('/credentials')
    } else {
      // Staff/others: show success and redirect to login
      successMessage.value = 'Account created successfully! Please log in to continue.'
      setTimeout(() => {
        router.push('/login')
      }, 3000)
    }
  } catch (err) {
    const responseErrors = err.response?.data?.errors
    if (responseErrors) {
      Object.assign(errors, responseErrors)
    }
    error.value = err.response?.data?.message || 'Registration failed. Please try again.'
  } finally {
    loading.value = false
  }
}

onMounted(() => {
  verifyToken()
})
</script>
