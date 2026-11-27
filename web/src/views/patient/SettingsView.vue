<template>
  <div class="pb-20 lg:pb-0 max-w-4xl mx-auto">
    <!-- Page Header -->
    <div class="mb-6">
      <button @click="$router.push('/profile')" class="flex items-center text-gray-600 hover:text-gray-900 mb-2">
        <svg class="h-5 w-5 mr-1" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 19l-7-7 7-7" />
        </svg>
        Back to Profile
      </button>
      <h1 class="text-2xl font-bold text-gray-900">Settings</h1>
      <p class="text-gray-500">Manage your app preferences and notifications</p>
    </div>

    <!-- Loading State -->
    <div v-if="loading" class="flex items-center justify-center py-16">
      <div class="animate-spin rounded-full h-10 w-10 border-b-2 border-blue-600"></div>
    </div>

    <div v-else class="space-y-6">
      <!-- Notification Settings -->
      <div class="bg-white border border-gray-200 rounded-xl p-6">
        <h3 class="text-lg font-semibold text-gray-900 mb-6">Notifications</h3>
        
        <div class="space-y-5">
          <div class="flex items-center justify-between">
            <div>
              <p class="font-medium text-gray-900">Push Notifications</p>
              <p class="text-sm text-gray-500">Receive push notifications on your device</p>
            </div>
            <button
              @click="toggleSetting('push_notifications')"
              :class="[
                'relative inline-flex h-6 w-11 items-center rounded-full transition-colors',
                settings.push_notifications ? 'bg-blue-600' : 'bg-gray-200'
              ]"
            >
              <span
                :class="[
                  'inline-block h-4 w-4 transform rounded-full bg-white transition-transform',
                  settings.push_notifications ? 'translate-x-6' : 'translate-x-1'
                ]"
              />
            </button>
          </div>

          <div class="flex items-center justify-between">
            <div>
              <p class="font-medium text-gray-900">Email Notifications</p>
              <p class="text-sm text-gray-500">Receive important updates via email</p>
            </div>
            <button
              @click="toggleSetting('email_notifications')"
              :class="[
                'relative inline-flex h-6 w-11 items-center rounded-full transition-colors',
                settings.email_notifications ? 'bg-blue-600' : 'bg-gray-200'
              ]"
            >
              <span
                :class="[
                  'inline-block h-4 w-4 transform rounded-full bg-white transition-transform',
                  settings.email_notifications ? 'translate-x-6' : 'translate-x-1'
                ]"
              />
            </button>
          </div>

          <div class="flex items-center justify-between">
            <div>
              <p class="font-medium text-gray-900">SMS Notifications</p>
              <p class="text-sm text-gray-500">Receive appointment reminders via SMS</p>
            </div>
            <button
              @click="toggleSetting('sms_notifications')"
              :class="[
                'relative inline-flex h-6 w-11 items-center rounded-full transition-colors',
                settings.sms_notifications ? 'bg-blue-600' : 'bg-gray-200'
              ]"
            >
              <span
                :class="[
                  'inline-block h-4 w-4 transform rounded-full bg-white transition-transform',
                  settings.sms_notifications ? 'translate-x-6' : 'translate-x-1'
                ]"
              />
            </button>
          </div>

          <hr class="my-4" />

          <div class="flex items-center justify-between">
            <div>
              <p class="font-medium text-gray-900">Consultation Reminders</p>
              <p class="text-sm text-gray-500">Get reminded about upcoming consultations</p>
            </div>
            <button
              @click="toggleSetting('consultation_reminders')"
              :class="[
                'relative inline-flex h-6 w-11 items-center rounded-full transition-colors',
                settings.consultation_reminders ? 'bg-blue-600' : 'bg-gray-200'
              ]"
            >
              <span
                :class="[
                  'inline-block h-4 w-4 transform rounded-full bg-white transition-transform',
                  settings.consultation_reminders ? 'translate-x-6' : 'translate-x-1'
                ]"
              />
            </button>
          </div>

          <div class="flex items-center justify-between">
            <div>
              <p class="font-medium text-gray-900">Appointment Reminders</p>
              <p class="text-sm text-gray-500">Get reminded about upcoming appointments</p>
            </div>
            <button
              @click="toggleSetting('appointment_reminders')"
              :class="[
                'relative inline-flex h-6 w-11 items-center rounded-full transition-colors',
                settings.appointment_reminders ? 'bg-blue-600' : 'bg-gray-200'
              ]"
            >
              <span
                :class="[
                  'inline-block h-4 w-4 transform rounded-full bg-white transition-transform',
                  settings.appointment_reminders ? 'translate-x-6' : 'translate-x-1'
                ]"
              />
            </button>
          </div>

          <div class="flex items-center justify-between">
            <div>
              <p class="font-medium text-gray-900">Order Updates</p>
              <p class="text-sm text-gray-500">Get notified about your order status</p>
            </div>
            <button
              @click="toggleSetting('order_updates')"
              :class="[
                'relative inline-flex h-6 w-11 items-center rounded-full transition-colors',
                settings.order_updates ? 'bg-blue-600' : 'bg-gray-200'
              ]"
            >
              <span
                :class="[
                  'inline-block h-4 w-4 transform rounded-full bg-white transition-transform',
                  settings.order_updates ? 'translate-x-6' : 'translate-x-1'
                ]"
              />
            </button>
          </div>

          <div class="flex items-center justify-between">
            <div>
              <p class="font-medium text-gray-900">Promotional Messages</p>
              <p class="text-sm text-gray-500">Receive offers and promotions</p>
            </div>
            <button
              @click="toggleSetting('promotional_messages')"
              :class="[
                'relative inline-flex h-6 w-11 items-center rounded-full transition-colors',
                settings.promotional_messages ? 'bg-blue-600' : 'bg-gray-200'
              ]"
            >
              <span
                :class="[
                  'inline-block h-4 w-4 transform rounded-full bg-white transition-transform',
                  settings.promotional_messages ? 'translate-x-6' : 'translate-x-1'
                ]"
              />
            </button>
          </div>
        </div>
      </div>

      <!-- Privacy Settings -->
      <div class="bg-white border border-gray-200 rounded-xl p-6">
        <h3 class="text-lg font-semibold text-gray-900 mb-6">Privacy</h3>
        
        <div class="space-y-5">
          <div class="flex items-center justify-between">
            <div>
              <p class="font-medium text-gray-900">Profile Visibility</p>
              <p class="text-sm text-gray-500">Allow dermatologists to view your profile before consultation</p>
            </div>
            <button
              @click="toggleSetting('profile_visible')"
              :class="[
                'relative inline-flex h-6 w-11 items-center rounded-full transition-colors',
                settings.profile_visible ? 'bg-blue-600' : 'bg-gray-200'
              ]"
            >
              <span
                :class="[
                  'inline-block h-4 w-4 transform rounded-full bg-white transition-transform',
                  settings.profile_visible ? 'translate-x-6' : 'translate-x-1'
                ]"
              />
            </button>
          </div>

          <div class="flex items-center justify-between">
            <div>
              <p class="font-medium text-gray-900">Share Medical History</p>
              <p class="text-sm text-gray-500">Automatically share medical history with new dermatologists</p>
            </div>
            <button
              @click="toggleSetting('share_medical_history')"
              :class="[
                'relative inline-flex h-6 w-11 items-center rounded-full transition-colors',
                settings.share_medical_history ? 'bg-blue-600' : 'bg-gray-200'
              ]"
            >
              <span
                :class="[
                  'inline-block h-4 w-4 transform rounded-full bg-white transition-transform',
                  settings.share_medical_history ? 'translate-x-6' : 'translate-x-1'
                ]"
              />
            </button>
          </div>
        </div>
      </div>

      <!-- App Preferences -->
      <div class="bg-white border border-gray-200 rounded-xl p-6">
        <h3 class="text-lg font-semibold text-gray-900 mb-6">App Preferences</h3>
        
        <div class="space-y-5">
          <div>
            <label class="block font-medium text-gray-900 mb-2">Language</label>
            <select
              v-model="settings.language"
              @change="saveSettings"
              class="w-full max-w-xs px-4 py-2.5 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
            >
              <option value="en">English</option>
              <option value="fil">Filipino</option>
            </select>
          </div>

          <div>
            <label class="block font-medium text-gray-900 mb-2">Currency</label>
            <select
              v-model="settings.currency"
              @change="saveSettings"
              class="w-full max-w-xs px-4 py-2.5 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
            >
              <option value="PHP">Philippine Peso (₱)</option>
              <option value="USD">US Dollar ($)</option>
            </select>
          </div>
        </div>
      </div>

      <!-- Active Sessions -->
      <div class="bg-white border border-gray-200 rounded-xl p-6">
        <div class="flex items-center justify-between mb-6">
          <div>
            <h3 class="text-lg font-semibold text-gray-900">Active Sessions</h3>
            <p class="text-sm text-gray-500">Devices currently signed in to your account</p>
          </div>
          <button
            v-if="sessions.length > 1"
            @click="revokeOtherSessions"
            :disabled="revokingAll"
            class="px-4 py-2 text-sm font-medium text-red-600 border border-red-300 rounded-lg hover:bg-red-50 disabled:opacity-50"
          >
            {{ revokingAll ? 'Logging out...' : 'Log out other devices' }}
          </button>
        </div>

        <div v-if="loadingSessions" class="flex justify-center py-6">
          <div class="animate-spin rounded-full h-6 w-6 border-b-2 border-blue-600"></div>
        </div>

        <div v-else class="space-y-3">
          <div
            v-for="session in sessions"
            :key="session.id"
            class="flex items-center justify-between p-3 border rounded-lg"
            :class="session.is_current ? 'border-blue-200 bg-blue-50' : 'border-gray-200'"
          >
            <div class="flex items-center gap-3">
              <div class="h-10 w-10 rounded-full bg-gray-100 flex items-center justify-center">
                <svg class="h-5 w-5 text-gray-500" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9.75 17L9 20l-1 1h8l-1-1-.75-3M3 13h18M5 17h14a2 2 0 002-2V5a2 2 0 00-2-2H5a2 2 0 00-2 2v10a2 2 0 002 2z" />
                </svg>
              </div>
              <div>
                <p class="font-medium text-gray-900 text-sm">
                  {{ session.name || 'Unknown device' }}
                  <span v-if="session.is_current" class="ml-2 text-xs font-semibold text-blue-600 bg-blue-100 px-2 py-0.5 rounded-full">This device</span>
                </p>
                <p class="text-xs text-gray-500">
                  Last active: {{ session.last_used_at ? new Date(session.last_used_at).toLocaleString() : 'Never' }}
                  · Signed in: {{ new Date(session.created_at).toLocaleDateString() }}
                </p>
              </div>
            </div>
            <button
              v-if="!session.is_current"
              @click="revokeSession(session.id)"
              class="text-sm text-red-600 hover:text-red-700 font-medium"
            >
              Revoke
            </button>
          </div>

          <p v-if="!sessions.length" class="text-sm text-gray-500 text-center py-4">No active sessions found.</p>
        </div>
      </div>

      <!-- Data Management -->
      <div class="bg-white border border-gray-200 rounded-xl p-6">
        <h3 class="text-lg font-semibold text-gray-900 mb-6">Data Management</h3>
        
        <div class="space-y-4">
          <button
            @click="exportData"
            :disabled="exporting"
            class="w-full sm:w-auto px-6 py-2.5 border border-gray-300 text-gray-700 font-medium rounded-lg hover:bg-gray-50 flex items-center gap-2"
          >
            <svg class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 10v6m0 0l-3-3m3 3l3-3m2 8H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z" />
            </svg>
            {{ exporting ? 'Exporting...' : 'Export My Data' }}
          </button>
          
          <p class="text-sm text-gray-500">
            Download a copy of all your personal data including consultations, appointments, and orders.
          </p>
        </div>
      </div>

      <!-- Danger Zone -->
      <div class="bg-white border border-red-200 rounded-xl p-6">
        <h3 class="text-lg font-semibold text-red-600 mb-4">Danger Zone</h3>
        
        <div class="space-y-4">
          <div>
            <p class="font-medium text-gray-900">Delete Account</p>
            <p class="text-sm text-gray-500 mb-4">
              Permanently delete your account and all associated data. This action cannot be undone.
            </p>
            <button
              @click="showDeleteConfirm = true"
              class="px-6 py-2.5 border-2 border-red-500 text-red-500 font-medium rounded-lg hover:bg-red-50"
            >
              Delete Account
            </button>
          </div>
        </div>
      </div>

      <!-- App Info -->
      <div class="bg-gray-50 border border-gray-200 rounded-xl p-6">
        <div class="text-center">
          <p class="text-gray-500 text-sm">DermaApp v1.0.0</p>
          <div class="flex items-center justify-center gap-4 mt-3">
            <a href="#" class="text-blue-600 hover:underline text-sm">Terms of Service</a>
            <span class="text-gray-300">•</span>
            <a href="#" class="text-blue-600 hover:underline text-sm">Privacy Policy</a>
            <span class="text-gray-300">•</span>
            <a href="#" class="text-blue-600 hover:underline text-sm">Help Center</a>
          </div>
        </div>
      </div>
    </div>

    <!-- Delete Account Confirmation Modal -->
    <div
      v-if="showDeleteConfirm"
      class="fixed inset-0 bg-black/50 flex items-center justify-center z-50 p-4"
      @click.self="showDeleteConfirm = false"
    >
      <div class="bg-white rounded-2xl max-w-md w-full p-6">
        <div class="text-center mb-6">
          <div class="h-16 w-16 rounded-full bg-red-100 flex items-center justify-center mx-auto mb-4">
            <svg class="h-8 w-8 text-red-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 9v2m0 4h.01m-6.938 4h13.856c1.54 0 2.502-1.667 1.732-3L13.732 4c-.77-1.333-2.694-1.333-3.464 0L3.34 16c-.77 1.333.192 3 1.732 3z" />
            </svg>
          </div>
          <h3 class="text-xl font-semibold text-gray-900">Delete Account</h3>
          <p class="text-gray-500 mt-2">
            Are you sure you want to delete your account? All your data will be permanently removed.
          </p>
        </div>

        <div class="mb-6">
          <label class="block text-sm font-medium text-gray-700 mb-1">
            Type "DELETE" to confirm
          </label>
          <input
            v-model="deleteConfirmText"
            type="text"
            placeholder="DELETE"
            class="w-full px-4 py-2.5 border border-gray-300 rounded-lg focus:ring-2 focus:ring-red-500 focus:border-red-500"
          />
        </div>

        <div class="flex gap-3">
          <button
            @click="showDeleteConfirm = false"
            class="flex-1 px-4 py-2.5 border border-gray-300 text-gray-700 font-medium rounded-lg hover:bg-gray-50"
          >
            Cancel
          </button>
          <button
            @click="deleteAccount"
            :disabled="deleteConfirmText !== 'DELETE' || deleting"
            class="flex-1 px-4 py-2.5 bg-red-600 text-white font-medium rounded-lg hover:bg-red-700 disabled:opacity-50 disabled:cursor-not-allowed"
          >
            {{ deleting ? 'Deleting...' : 'Delete Account' }}
          </button>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import { useRouter } from 'vue-router'
import { useAuthStore } from '@/stores/auth'
import api from '@/services/api'
import { useToast } from '@/composables/useToast'

const router = useRouter()
const authStore = useAuthStore()
const toast = useToast()

const loading = ref(true)
const exporting = ref(false)
const deleting = ref(false)
const showDeleteConfirm = ref(false)
const deleteConfirmText = ref('')

const settings = ref({
  push_notifications: true,
  email_notifications: true,
  sms_notifications: false,
  consultation_reminders: true,
  appointment_reminders: true,
  order_updates: true,
  promotional_messages: false,
  profile_visible: true,
  share_medical_history: true,
  language: 'en',
  currency: 'PHP'
})

async function loadSettings() {
  try {
    loading.value = true
    const response = await api.get('/patient/settings')
    if (response.data.success) {
      settings.value = { ...settings.value, ...response.data.data }
    }
  } catch (err) {
    console.error('Failed to load settings:', err)
  } finally {
    loading.value = false
  }
}

async function toggleSetting(key) {
  settings.value[key] = !settings.value[key]
  await saveSettings()
}

async function saveSettings() {
  try {
    await api.put('/patient/settings', settings.value)
  } catch (err) {
    console.error('Failed to save settings:', err)
  }
}

async function exportData() {
  try {
    exporting.value = true
    const response = await api.get('/patient/data-export', {
      responseType: 'blob'
    })
    
    const url = window.URL.createObjectURL(new Blob([response.data]))
    const link = document.createElement('a')
    link.href = url
    link.setAttribute('download', 'my-data.json')
    document.body.appendChild(link)
    link.click()
    link.remove()
    window.URL.revokeObjectURL(url)
  } catch (err) {
    toast.error('Failed to export data')
  } finally {
    exporting.value = false
  }
}

async function deleteAccount() {
  if (deleteConfirmText.value !== 'DELETE') return
  
  try {
    deleting.value = true
    await api.delete('/patient/account')
    await authStore.logout()
    router.push('/login')
  } catch (err) {
    toast.error(err.response?.data?.message || 'Failed to delete account')
  } finally {
    deleting.value = false
  }
}

// Active sessions
const sessions = ref([])
const loadingSessions = ref(true)
const revokingAll = ref(false)

async function loadSessions() {
  loadingSessions.value = true
  try {
    const res = await api.get('/users/profile/sessions')
    sessions.value = res.data.data || []
  } catch (err) {
    console.error('Failed to load sessions:', err)
  } finally {
    loadingSessions.value = false
  }
}

async function revokeSession(id) {
  try {
    await api.delete(`/users/profile/sessions/${id}`)
    toast.success('Session revoked')
    await loadSessions()
  } catch (err) {
    toast.error(err.response?.data?.message || 'Failed to revoke session')
  }
}

async function revokeOtherSessions() {
  revokingAll.value = true
  try {
    await api.delete('/users/profile/sessions/others')
    toast.success('All other devices have been logged out')
    await loadSessions()
  } catch (err) {
    toast.error(err.response?.data?.message || 'Failed to log out other devices')
  } finally {
    revokingAll.value = false
  }
}

onMounted(() => {
  loadSettings()
  loadSessions()
})
</script>
