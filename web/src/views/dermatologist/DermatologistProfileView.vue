<template>
  <div class="pb-20 lg:pb-0 max-w-4xl mx-auto">
    <!-- Page Header -->
    <div class="mb-6">
      <h1 class="text-2xl font-bold text-gray-900">My Profile</h1>
      <p class="text-gray-500">Manage your dermatologist profile and preferences</p>
    </div>

    <!-- Loading State -->
    <div v-if="loading" class="flex items-center justify-center py-16">
      <div class="animate-spin rounded-full h-10 w-10 border-b-2 border-blue-600"></div>
    </div>

    <div v-else class="space-y-6">
      <!-- Profile Header Card -->
      <div class="bg-white border border-gray-200 rounded-xl p-6">
        <div class="flex flex-col sm:flex-row items-center gap-6">
          <!-- Avatar -->
          <div class="relative">
            <div class="h-24 w-24 rounded-full bg-gradient-to-br from-blue-500 to-blue-600 flex items-center justify-center text-white text-3xl font-semibold overflow-hidden">
              <img
                v-if="user?.avatar"
                :src="user.avatar"
                :alt="user.name"
                class="w-full h-full object-cover"
              />
              <span v-else>{{ getInitials(user?.name) }}</span>
            </div>
            <label class="absolute bottom-0 right-0 h-8 w-8 bg-white border border-gray-200 rounded-full flex items-center justify-center cursor-pointer hover:bg-gray-50 shadow-sm">
              <svg class="h-4 w-4 text-gray-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M3 9a2 2 0 012-2h.93a2 2 0 001.664-.89l.812-1.22A2 2 0 0110.07 4h3.86a2 2 0 011.664.89l.812 1.22A2 2 0 0018.07 7H19a2 2 0 012 2v9a2 2 0 01-2 2H5a2 2 0 01-2-2V9z" />
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 13a3 3 0 11-6 0 3 3 0 016 0z" />
              </svg>
              <input type="file" accept="image/*" @change="uploadAvatar" class="hidden" />
            </label>
          </div>
          
          <div class="text-center sm:text-left flex-1">
            <h2 class="text-xl font-semibold text-gray-900">Dr. {{ user?.name }}</h2>
            <p class="text-gray-500">{{ user?.email }}</p>
            <div class="mt-2 flex flex-wrap items-center justify-center sm:justify-start gap-2">
              <span class="px-3 py-1 bg-purple-100 text-purple-700 text-sm font-medium rounded-full">
                Dermatologist
              </span>
              <span v-if="profile?.is_verified" class="px-3 py-1 bg-green-100 text-green-700 text-sm font-medium rounded-full flex items-center gap-1">
                <svg class="h-4 w-4" fill="currentColor" viewBox="0 0 20 20">
                  <path fill-rule="evenodd" d="M10 18a8 8 0 100-16 8 8 0 000 16zm3.707-9.293a1 1 0 00-1.414-1.414L9 10.586 7.707 9.293a1 1 0 00-1.414 1.414l2 2a1 1 0 001.414 0l4-4z" clip-rule="evenodd" />
                </svg>
                Verified
              </span>
              <span v-else class="px-3 py-1 bg-yellow-100 text-yellow-700 text-sm font-medium rounded-full">
                Pending Verification
              </span>
              <span v-if="profile?.is_accepting_patients" class="px-3 py-1 bg-blue-100 text-blue-700 text-sm font-medium rounded-full">
                Accepting Patients
              </span>
            </div>
          </div>
        </div>
      </div>

      <!-- Personal Information -->
      <div class="bg-white border border-gray-200 rounded-xl p-6">
        <div class="flex items-center justify-between mb-6">
          <h3 class="text-lg font-semibold text-gray-900">Personal Information</h3>
          <button
            v-if="!editingPersonal"
            @click="startEditingPersonal"
            class="text-blue-600 hover:text-blue-700 font-medium text-sm"
          >
            Edit
          </button>
        </div>

        <form v-if="editingPersonal" @submit.prevent="savePersonalInfo" class="space-y-4">
          <div class="grid grid-cols-1 sm:grid-cols-2 gap-4">
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-1">Full Name</label>
              <input
                v-model="personalForm.name"
                type="text"
                class="w-full px-4 py-2.5 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
                required
              />
            </div>
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-1">Phone Number</label>
              <input
                v-model="personalForm.phone"
                type="tel"
                class="w-full px-4 py-2.5 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
              />
            </div>
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-1">Date of Birth</label>
              <input
                v-model="personalForm.date_of_birth"
                type="date"
                class="w-full px-4 py-2.5 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
              />
            </div>
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-1">Gender</label>
              <select
                v-model="personalForm.gender"
                class="w-full px-4 py-2.5 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
              >
                <option value="">Select gender</option>
                <option value="male">Male</option>
                <option value="female">Female</option>
                <option value="other">Other</option>
              </select>
            </div>
          </div>
          
          <div class="flex justify-end gap-3 pt-4">
            <button
              type="button"
              @click="cancelEditingPersonal"
              class="px-4 py-2 text-gray-600 hover:text-gray-800"
            >
              Cancel
            </button>
            <button
              type="submit"
              :disabled="savingPersonal"
              class="px-6 py-2 bg-blue-600 text-white font-medium rounded-lg hover:bg-blue-700 disabled:opacity-50"
            >
              {{ savingPersonal ? 'Saving...' : 'Save Changes' }}
            </button>
          </div>
        </form>

        <div v-else class="grid grid-cols-1 sm:grid-cols-2 gap-6">
          <div>
            <p class="text-sm text-gray-500">Full Name</p>
            <p class="font-medium text-gray-900">{{ user?.name || '-' }}</p>
          </div>
          <div>
            <p class="text-sm text-gray-500">Phone Number</p>
            <p class="font-medium text-gray-900">{{ user?.phone || '-' }}</p>
          </div>
          <div>
            <p class="text-sm text-gray-500">Date of Birth</p>
            <p class="font-medium text-gray-900">{{ user?.date_of_birth ? formatDate(user.date_of_birth) : '-' }}</p>
          </div>
          <div>
            <p class="text-sm text-gray-500">Gender</p>
            <p class="font-medium text-gray-900 capitalize">{{ user?.gender || '-' }}</p>
          </div>
        </div>
      </div>

      <!-- Professional Information -->
      <div class="bg-white border border-gray-200 rounded-xl p-6">
        <div class="flex items-center justify-between mb-6">
          <h3 class="text-lg font-semibold text-gray-900">Professional Information</h3>
          <button
            v-if="!editingProfessional"
            @click="startEditingProfessional"
            class="text-blue-600 hover:text-blue-700 font-medium text-sm"
          >
            Edit
          </button>
        </div>

        <form v-if="editingProfessional" @submit.prevent="saveProfessionalInfo" class="space-y-4">
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Professional Bio</label>
            <textarea
              v-model="professionalForm.bio"
              rows="4"
              placeholder="Write a brief introduction about yourself, your expertise, and approach to patient care..."
              class="w-full px-4 py-2.5 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
            ></textarea>
          </div>

          <div class="grid grid-cols-1 sm:grid-cols-2 gap-4">
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-1">Years of Experience</label>
              <input
                v-model="professionalForm.years_of_experience"
                type="number"
                min="0"
                class="w-full px-4 py-2.5 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
              />
            </div>
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-1">Consultation Fee (₱)</label>
              <input
                v-model="professionalForm.consultation_fee"
                type="number"
                min="0"
                step="0.01"
                class="w-full px-4 py-2.5 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
              />
            </div>
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-1">PRC License Number</label>
              <input
                v-model="professionalForm.prc_license_number"
                type="text"
                class="w-full px-4 py-2.5 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
              />
            </div>
            <div class="flex items-center gap-3">
              <input
                v-model="professionalForm.is_accepting_patients"
                type="checkbox"
                id="accepting-patients"
                class="h-4 w-4 text-blue-600 border-gray-300 rounded focus:ring-blue-500"
              />
              <label for="accepting-patients" class="text-sm font-medium text-gray-700">
                Currently accepting new patients
              </label>
            </div>
          </div>

          <div>
            <label class="block text-sm font-medium text-gray-700 mb-2">Specializations</label>
            <div class="flex flex-wrap gap-2 mb-2">
              <span
                v-for="spec in professionalForm.specializations"
                :key="spec"
                class="inline-flex items-center gap-1 px-3 py-1.5 bg-blue-100 text-blue-700 text-sm rounded-full"
              >
                {{ spec }}
                <button
                  type="button"
                  @click="removeSpecialization(spec)"
                  class="hover:text-blue-900"
                >
                  <svg class="h-4 w-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12" />
                  </svg>
                </button>
              </span>
            </div>
            <div class="flex flex-wrap gap-2">
              <button
                v-for="spec in availableSpecializations.filter(s => !professionalForm.specializations.includes(s))"
                :key="spec"
                type="button"
                @click="addSpecialization(spec)"
                class="px-3 py-1.5 bg-gray-100 text-gray-600 text-sm rounded-full hover:bg-gray-200"
              >
                + {{ spec }}
              </button>
            </div>
          </div>
          
          <div class="flex justify-end gap-3 pt-4">
            <button
              type="button"
              @click="cancelEditingProfessional"
              class="px-4 py-2 text-gray-600 hover:text-gray-800"
            >
              Cancel
            </button>
            <button
              type="submit"
              :disabled="savingProfessional"
              class="px-6 py-2 bg-blue-600 text-white font-medium rounded-lg hover:bg-blue-700 disabled:opacity-50"
            >
              {{ savingProfessional ? 'Saving...' : 'Save Changes' }}
            </button>
          </div>
        </form>

        <div v-else class="space-y-4">
          <div>
            <p class="text-sm text-gray-500">Bio</p>
            <p class="font-medium text-gray-900">{{ profile?.bio || 'No bio added' }}</p>
          </div>
          <div class="grid grid-cols-1 sm:grid-cols-3 gap-4">
            <div>
              <p class="text-sm text-gray-500">Years of Experience</p>
              <p class="font-medium text-gray-900">{{ profile?.years_of_experience || 0 }} years</p>
            </div>
            <div>
              <p class="text-sm text-gray-500">Consultation Fee</p>
              <p class="font-medium text-gray-900">₱{{ profile?.consultation_fee?.toLocaleString() || '0' }}</p>
            </div>
            <div>
              <p class="text-sm text-gray-500">PRC License</p>
              <p class="font-medium text-gray-900">{{ profile?.prc_license_number || '-' }}</p>
            </div>
          </div>
          <div>
            <p class="text-sm text-gray-500 mb-2">Specializations</p>
            <div class="flex flex-wrap gap-2">
              <span
                v-for="spec in profile?.specializations || []"
                :key="spec"
                class="px-3 py-1 bg-blue-100 text-blue-700 text-sm rounded-full"
              >
                {{ spec }}
              </span>
              <span v-if="!profile?.specializations?.length" class="text-gray-500">
                No specializations added
              </span>
            </div>
          </div>
        </div>
      </div>

      <!-- Email & Security -->
      <div class="bg-white border border-gray-200 rounded-xl p-6">
        <h3 class="text-lg font-semibold text-gray-900 mb-6">Email & Security</h3>
        
        <div class="space-y-4">
          <div>
            <p class="text-sm text-gray-500">Email Address</p>
            <p class="font-medium text-gray-900">{{ user?.email }}</p>
          </div>
          
          <div class="pt-4 border-t border-gray-100">
            <button
              @click="showChangePassword = true"
              class="text-blue-600 hover:text-blue-700 font-medium"
            >
              Change Password
            </button>
          </div>
        </div>
      </div>

      <!-- Quick Links -->
      <div class="bg-white border border-gray-200 rounded-xl p-6">
        <h3 class="text-lg font-semibold text-gray-900 mb-4">Quick Links</h3>
        
        <div class="grid grid-cols-1 sm:grid-cols-2 gap-3">
          <router-link
            to="/schedule"
            class="flex items-center gap-3 p-4 border border-gray-200 rounded-xl hover:bg-gray-50"
          >
            <div class="h-10 w-10 rounded-full bg-blue-100 flex items-center justify-center">
              <svg class="h-5 w-5 text-blue-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M8 7V3m8 4V3m-9 8h10M5 21h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v12a2 2 0 002 2z" />
              </svg>
            </div>
            <div>
              <p class="font-medium text-gray-900">Manage Schedule</p>
              <p class="text-sm text-gray-500">Set your availability</p>
            </div>
            <svg class="h-5 w-5 text-gray-400 ml-auto" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5l7 7-7 7" />
            </svg>
          </router-link>
          
          <router-link
            to="/consultations"
            class="flex items-center gap-3 p-4 border border-gray-200 rounded-xl hover:bg-gray-50"
          >
            <div class="h-10 w-10 rounded-full bg-green-100 flex items-center justify-center">
              <svg class="h-5 w-5 text-green-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M8 10h.01M12 10h.01M16 10h.01M9 16H5a2 2 0 01-2-2V6a2 2 0 012-2h14a2 2 0 012 2v8a2 2 0 01-2 2h-5l-5 5v-5z" />
              </svg>
            </div>
            <div>
              <p class="font-medium text-gray-900">My Consultations</p>
              <p class="text-sm text-gray-500">View patient consultations</p>
            </div>
            <svg class="h-5 w-5 text-gray-400 ml-auto" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5l7 7-7 7" />
            </svg>
          </router-link>
          
          <router-link
            v-if="!profile?.is_verified"
            to="/credential-submission"
            class="flex items-center gap-3 p-4 border border-yellow-200 bg-yellow-50 rounded-xl hover:bg-yellow-100"
          >
            <div class="h-10 w-10 rounded-full bg-yellow-100 flex items-center justify-center">
              <svg class="h-5 w-5 text-yellow-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m5.618-4.016A11.955 11.955 0 0112 2.944a11.955 11.955 0 01-8.618 3.04A12.02 12.02 0 003 9c0 5.591 3.824 10.29 9 11.622 5.176-1.332 9-6.03 9-11.622 0-1.042-.133-2.052-.382-3.016z" />
              </svg>
            </div>
            <div>
              <p class="font-medium text-yellow-800">Submit Credentials</p>
              <p class="text-sm text-yellow-700">Complete your verification</p>
            </div>
            <svg class="h-5 w-5 text-yellow-600 ml-auto" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5l7 7-7 7" />
            </svg>
          </router-link>
          
          <router-link
            to="/settings"
            class="flex items-center gap-3 p-4 border border-gray-200 rounded-xl hover:bg-gray-50"
          >
            <div class="h-10 w-10 rounded-full bg-gray-100 flex items-center justify-center">
              <svg class="h-5 w-5 text-gray-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M10.325 4.317c.426-1.756 2.924-1.756 3.35 0a1.724 1.724 0 002.573 1.066c1.543-.94 3.31.826 2.37 2.37a1.724 1.724 0 001.065 2.572c1.756.426 1.756 2.924 0 3.35a1.724 1.724 0 00-1.066 2.573c.94 1.543-.826 3.31-2.37 2.37a1.724 1.724 0 00-2.572 1.065c-.426 1.756-2.924 1.756-3.35 0a1.724 1.724 0 00-2.573-1.066c-1.543.94-3.31-.826-2.37-2.37a1.724 1.724 0 00-1.065-2.572c-1.756-.426-1.756-2.924 0-3.35a1.724 1.724 0 001.066-2.573c-.94-1.543.826-3.31 2.37-2.37.996.608 2.296.07 2.572-1.065z" />
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 12a3 3 0 11-6 0 3 3 0 016 0z" />
              </svg>
            </div>
            <div>
              <p class="font-medium text-gray-900">Settings</p>
              <p class="text-sm text-gray-500">App preferences</p>
            </div>
            <svg class="h-5 w-5 text-gray-400 ml-auto" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5l7 7-7 7" />
            </svg>
          </router-link>
        </div>
      </div>

      <!-- Logout Button -->
      <div class="pb-6">
        <button
          @click="handleLogout"
          class="w-full px-6 py-3 border-2 border-red-500 text-red-500 font-medium rounded-xl hover:bg-red-50 flex items-center justify-center gap-2"
        >
          <svg class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17 16l4-4m0 0l-4-4m4 4H7m6 4v1a3 3 0 01-3 3H6a3 3 0 01-3-3V7a3 3 0 013-3h4a3 3 0 013 3v1" />
          </svg>
          Logout
        </button>
      </div>
    </div>

    <!-- Change Password Modal -->
    <div
      v-if="showChangePassword"
      class="fixed inset-0 bg-black/50 flex items-center justify-center z-50 p-4"
      @click.self="showChangePassword = false"
    >
      <div class="bg-white rounded-2xl max-w-md w-full p-6">
        <h3 class="text-xl font-semibold text-gray-900 mb-4">Change Password</h3>
        
        <form @submit.prevent="changePassword" class="space-y-4">
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Current Password</label>
            <input
              v-model="passwordForm.current_password"
              type="password"
              required
              class="w-full px-4 py-2.5 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
            />
          </div>
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">New Password</label>
            <input
              v-model="passwordForm.password"
              type="password"
              required
              minlength="8"
              class="w-full px-4 py-2.5 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
            />
          </div>
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Confirm New Password</label>
            <input
              v-model="passwordForm.password_confirmation"
              type="password"
              required
              minlength="8"
              class="w-full px-4 py-2.5 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
            />
          </div>
          
          <div class="flex justify-end gap-3 pt-4">
            <button
              type="button"
              @click="showChangePassword = false"
              class="px-4 py-2 text-gray-600 hover:text-gray-800"
            >
              Cancel
            </button>
            <button
              type="submit"
              :disabled="changingPassword"
              class="px-6 py-2 bg-blue-600 text-white font-medium rounded-lg hover:bg-blue-700 disabled:opacity-50"
            >
              {{ changingPassword ? 'Changing...' : 'Change Password' }}
            </button>
          </div>
        </form>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, reactive, onMounted } from 'vue'
import { useRouter } from 'vue-router'
import { useAuthStore } from '@/stores/auth'
import api from '@/services/api'
import { useToast } from '@/composables/useToast'

const router = useRouter()
const authStore = useAuthStore()
const toast = useToast()

const loading = ref(true)
const user = ref(null)
const profile = ref(null)

// Editing states
const editingPersonal = ref(false)
const savingPersonal = ref(false)
const editingProfessional = ref(false)
const savingProfessional = ref(false)
const showChangePassword = ref(false)
const changingPassword = ref(false)

// Forms
const personalForm = reactive({
  name: '',
  phone: '',
  date_of_birth: '',
  gender: ''
})

const professionalForm = reactive({
  bio: '',
  years_of_experience: '',
  consultation_fee: '',
  prc_license_number: '',
  is_accepting_patients: true,
  specializations: []
})

const passwordForm = reactive({
  current_password: '',
  password: '',
  password_confirmation: ''
})

const availableSpecializations = [
  'General Dermatology',
  'Cosmetic Dermatology',
  'Pediatric Dermatology',
  'Surgical Dermatology',
  'Dermatopathology',
  'Immunodermatology',
  'Acne Treatment',
  'Skin Cancer',
  'Hair Disorders',
  'Nail Disorders',
  'Psoriasis',
  'Eczema',
  'Laser Treatment',
  'Anti-aging',
  'Pigmentation Disorders'
]

const fetchProfile = async () => {
  loading.value = true
  try {
    const response = await api.get('/profile')
    if (response.data.success) {
      user.value = response.data.data
      profile.value = response.data.data.dermatologist_profile || {}
    }
  } catch (error) {
    console.error('Error fetching profile:', error)
  } finally {
    loading.value = false
  }
}

const getInitials = (name) => {
  if (!name) return ''
  return name
    .split(' ')
    .map(n => n[0])
    .join('')
    .toUpperCase()
    .slice(0, 2)
}

const formatDate = (date) => {
  if (!date) return ''
  return new Date(date).toLocaleDateString('en-US', {
    year: 'numeric',
    month: 'long',
    day: 'numeric'
  })
}

const uploadAvatar = async (event) => {
  const file = event.target.files[0]
  if (!file) return

  const formData = new FormData()
  formData.append('avatar', file)

  try {
    const response = await api.post('/profile/avatar', formData, {
      headers: { 'Content-Type': 'multipart/form-data' }
    })
    if (response.data.success) {
      user.value.avatar = response.data.data.avatar
    }
  } catch (error) {
    console.error('Error uploading avatar:', error)
    toast.error('Failed to upload avatar')
  }
}

// Personal Information
const startEditingPersonal = () => {
  personalForm.name = user.value?.name || ''
  personalForm.phone = user.value?.phone || ''
  personalForm.date_of_birth = user.value?.date_of_birth || ''
  personalForm.gender = user.value?.gender || ''
  editingPersonal.value = true
}

const cancelEditingPersonal = () => {
  editingPersonal.value = false
}

const savePersonalInfo = async () => {
  savingPersonal.value = true
  try {
    const response = await api.put('/profile', personalForm)
    if (response.data.success) {
      user.value = { ...user.value, ...personalForm }
      editingPersonal.value = false
    }
  } catch (error) {
    console.error('Error saving personal info:', error)
    toast.error('Failed to save changes')
  } finally {
    savingPersonal.value = false
  }
}

// Professional Information
const startEditingProfessional = () => {
  professionalForm.bio = profile.value?.bio || ''
  professionalForm.years_of_experience = profile.value?.years_of_experience || ''
  professionalForm.consultation_fee = profile.value?.consultation_fee || ''
  professionalForm.prc_license_number = profile.value?.prc_license_number || ''
  professionalForm.is_accepting_patients = profile.value?.is_accepting_patients ?? true
  professionalForm.specializations = [...(profile.value?.specializations || [])]
  editingProfessional.value = true
}

const cancelEditingProfessional = () => {
  editingProfessional.value = false
}

const addSpecialization = (spec) => {
  if (!professionalForm.specializations.includes(spec)) {
    professionalForm.specializations.push(spec)
  }
}

const removeSpecialization = (spec) => {
  const index = professionalForm.specializations.indexOf(spec)
  if (index > -1) {
    professionalForm.specializations.splice(index, 1)
  }
}

const saveProfessionalInfo = async () => {
  savingProfessional.value = true
  try {
    const response = await api.put('/profile/dermatologist', professionalForm)
    if (response.data.success) {
      profile.value = { ...profile.value, ...professionalForm }
      editingProfessional.value = false
    }
  } catch (error) {
    console.error('Error saving professional info:', error)
    toast.error('Failed to save changes')
  } finally {
    savingProfessional.value = false
  }
}

// Password
const changePassword = async () => {
  if (passwordForm.password !== passwordForm.password_confirmation) {
    toast.warning('Passwords do not match')
    return
  }

  changingPassword.value = true
  try {
    await api.put('/profile/password', passwordForm)
    showChangePassword.value = false
    passwordForm.current_password = ''
    passwordForm.password = ''
    passwordForm.password_confirmation = ''
    toast.success('Password changed successfully')
  } catch (error) {
    console.error('Error changing password:', error)
    toast.error(error.response?.data?.message || 'Failed to change password')
  } finally {
    changingPassword.value = false
  }
}

const handleLogout = async () => {
  await authStore.logout()
  router.push('/login')
}

onMounted(() => {
  fetchProfile()
})
</script>
