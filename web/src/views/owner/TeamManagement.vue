<template>
  <div class="space-y-6">
    <!-- Header -->
    <div class="flex flex-col sm:flex-row sm:items-center sm:justify-between gap-4">
      <div>
        <h1 class="text-2xl font-bold text-gray-900">Team Management</h1>
        <p class="mt-1 text-gray-600">Manage your clinic's team members and invitations</p>
      </div>
      <button
        @click="showInviteModal = true"
        class="inline-flex items-center px-4 py-2.5 border border-transparent text-sm font-semibold rounded-lg text-white bg-blue-600 hover:bg-blue-700 shadow-sm"
      >
        <svg class="w-5 h-5 mr-2 -ml-1" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 6v6m0 0v6m0-6h6m-6 0H6" />
        </svg>
        Invite Member
      </button>
    </div>

    <!-- Tabs -->
    <div class="border-b border-gray-200">
      <nav class="-mb-px flex space-x-8">
        <button
          @click="activeTab = 'members'"
          :class="[
            'py-4 px-1 border-b-2 font-medium text-sm transition-colors',
            activeTab === 'members'
              ? 'border-blue-500 text-blue-600'
              : 'border-transparent text-gray-500 hover:text-gray-700 hover:border-gray-300'
          ]"
        >
          Team Members
          <span class="ml-2 py-0.5 px-2.5 rounded-full text-xs font-medium bg-gray-100 text-gray-600">
            {{ teamMembers.length }}
          </span>
        </button>
        <button
          @click="activeTab = 'invitations'"
          :class="[
            'py-4 px-1 border-b-2 font-medium text-sm transition-colors',
            activeTab === 'invitations'
              ? 'border-blue-500 text-blue-600'
              : 'border-transparent text-gray-500 hover:text-gray-700 hover:border-gray-300'
          ]"
        >
          Pending Invitations
          <span 
            v-if="pendingInvitations.length > 0"
            class="ml-2 py-0.5 px-2.5 rounded-full text-xs font-medium bg-yellow-100 text-yellow-800"
          >
            {{ pendingInvitations.length }}
          </span>
        </button>
        <button
          @click="activeTab = 'roles'"
          :class="[
            'py-4 px-1 border-b-2 font-medium text-sm transition-colors',
            activeTab === 'roles'
              ? 'border-blue-500 text-blue-600'
              : 'border-transparent text-gray-500 hover:text-gray-700 hover:border-gray-300'
          ]"
        >
          Roles & Permissions
        </button>
      </nav>
    </div>

    <!-- Loading State -->
    <div v-if="loading" class="flex justify-center py-12">
      <div class="animate-spin rounded-full h-8 w-8 border-b-2 border-blue-600"></div>
    </div>

    <!-- Error State -->
    <div v-else-if="inviteError && inviteError.length > 0" class="bg-red-50 border border-red-200 rounded-xl p-6">
      <div class="flex items-start">
        <svg class="h-6 w-6 text-red-600 mt-0.5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8v4m0 4h.01M21 12a9 9 0 11-18 0 9 9 0 0118 0z" />
        </svg>
        <div class="ml-3 flex-1">
          <h3 class="text-sm font-medium text-red-800">Unable to load team data</h3>
          <p class="mt-2 text-sm text-red-700">{{ inviteError }}</p>
          <button
            @click="fetchData"
            class="mt-4 inline-flex items-center px-3 py-2 border border-transparent text-sm font-medium rounded-lg text-red-700 bg-red-100 hover:bg-red-200"
          >
            Try Again
          </button>
        </div>
      </div>
    </div>

    <!-- Team Members Tab -->
    <div v-else-if="activeTab === 'members'">
      <div v-if="teamMembers.length === 0" class="text-center py-12 bg-white rounded-xl border border-gray-200">
        <svg class="mx-auto h-12 w-12 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17 20h5v-2a3 3 0 00-5.356-1.857M17 20H7m10 0v-2c0-.656-.126-1.283-.356-1.857M7 20H2v-2a3 3 0 015.356-1.857M7 20v-2c0-.656.126-1.283.356-1.857m0 0a5.002 5.002 0 019.288 0M15 7a3 3 0 11-6 0 3 3 0 016 0zm6 3a2 2 0 11-4 0 2 2 0 014 0zM7 10a2 2 0 11-4 0 2 2 0 014 0z" />
        </svg>
        <h3 class="mt-4 text-lg font-medium text-gray-900">No team members yet</h3>
        <p class="mt-2 text-gray-500">Invite dermatologists and staff to join your clinic.</p>
        <button
          @click="showInviteModal = true"
          class="mt-4 inline-flex items-center px-4 py-2 border border-transparent text-sm font-medium rounded-lg text-blue-600 bg-blue-50 hover:bg-blue-100"
        >
          Send an invitation
        </button>
      </div>

      <!-- Members List -->
      <div v-else class="bg-white rounded-xl border border-gray-200 overflow-hidden">
        <ul class="divide-y divide-gray-200">
          <li v-for="member in teamMembers" :key="member.id" class="p-4 sm:p-6 hover:bg-gray-50 transition-colors">
            <div class="flex items-center justify-between">
              <div class="flex items-center space-x-4">
                <div class="h-12 w-12 rounded-full bg-gradient-to-br from-blue-500 to-blue-600 flex items-center justify-center text-white font-semibold text-lg">
                  {{ getInitials(member.name) }}
                </div>
                <div>
                  <div class="flex items-center space-x-2">
                    <h4 class="font-semibold text-gray-900">{{ member.name }}</h4>
                    <span :class="getRoleBadgeClass(member.user_type)">
                      {{ getRoleLabel(member.user_type) }}
                    </span>
                  </div>
                  <p class="text-sm text-gray-500">{{ member.email }}</p>
                  <div class="mt-1 flex items-center space-x-3 text-xs text-gray-500">
                    <span>Joined {{ formatDate(member.created_at) }}</span>
                    <span v-if="member.user_type === 'dermatologist'" class="flex items-center">
                      <span 
                        :class="[
                          'w-2 h-2 rounded-full mr-1',
                          getCredentialStatus(member) === 'approved' ? 'bg-green-500' :
                          getCredentialStatus(member) === 'pending' ? 'bg-yellow-500' : 'bg-red-500'
                        ]"
                      ></span>
                      Credentials: {{ getCredentialStatus(member) }}
                    </span>
                  </div>
                </div>
              </div>
              <div class="flex items-center space-x-2">
                <button
                  v-if="member.user_type === 'dermatologist'"
                  @click="consultationsTarget = member"
                  class="inline-flex items-center gap-1.5 px-3 py-1.5 text-sm font-medium text-emerald-600 bg-emerald-50 hover:bg-emerald-100 rounded-lg transition-colors"
                  title="View consultations"
                >
                  <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5H7a2 2 0 00-2 2v12a2 2 0 002 2h10a2 2 0 002-2V7a2 2 0 00-2-2h-2M9 5a2 2 0 002 2h2a2 2 0 002-2M9 5a2 2 0 012-2h2a2 2 0 012 2" />
                  </svg>
                  Consultations
                </button>
                <button
                  v-if="member.user_type === 'dermatologist'"
                  @click="scheduleTarget = member"
                  class="inline-flex items-center gap-1.5 px-3 py-1.5 text-sm font-medium text-blue-600 bg-blue-50 hover:bg-blue-100 rounded-lg transition-colors"
                  title="Manage schedule"
                >
                  <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M8 7V3m8 4V3m-9 8h10M5 21h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v12a2 2 0 002 2z" />
                  </svg>
                  Schedule
                </button>
                <button
                  @click="confirmRemoveMember(member)"
                  class="p-2 text-gray-400 hover:text-red-600 rounded-lg hover:bg-red-50 transition-colors"
                  title="Remove member"
                >
                  <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 7l-.867 12.142A2 2 0 0116.138 21H7.862a2 2 0 01-1.995-1.858L5 7m5 4v6m4-6v6m1-10V4a1 1 0 00-1-1h-4a1 1 0 00-1 1v3M4 7h16" />
                  </svg>
                </button>
              </div>
            </div>
          </li>
        </ul>
      </div>
    </div>

    <!-- Invitations Tab -->
    <div v-else-if="activeTab === 'invitations'">
      <div v-if="pendingInvitations.length === 0" class="text-center py-12 bg-white rounded-xl border border-gray-200">
        <svg class="mx-auto h-12 w-12 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M3 8l7.89 5.26a2 2 0 002.22 0L21 8M5 19h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v10a2 2 0 002 2z" />
        </svg>
        <h3 class="mt-4 text-lg font-medium text-gray-900">No pending invitations</h3>
        <p class="mt-2 text-gray-500">All sent invitations have been accepted or expired.</p>
      </div>

      <!-- Invitations List -->
      <div v-else class="bg-white rounded-xl border border-gray-200 overflow-hidden">
        <ul class="divide-y divide-gray-200">
          <li v-for="invitation in pendingInvitations" :key="invitation.id" class="p-4 sm:p-6 hover:bg-gray-50 transition-colors">
            <div class="flex items-center justify-between">
              <div class="flex items-center space-x-4">
                <div class="h-12 w-12 rounded-full bg-gray-100 flex items-center justify-center text-gray-400">
                  <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M3 8l7.89 5.26a2 2 0 002.22 0L21 8M5 19h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v10a2 2 0 002 2z" />
                  </svg>
                </div>
                <div>
                  <div class="flex items-center space-x-2">
                    <h4 class="font-medium text-gray-900">{{ invitation.email }}</h4>
                    <span :class="getRoleBadgeClass(invitation.role)">
                      {{ getRoleLabel(invitation.role) }}
                    </span>
                  </div>
                  <div class="mt-1 flex items-center space-x-3 text-xs text-gray-500">
                    <span>Sent {{ formatDate(invitation.created_at) }}</span>
                    <span>•</span>
                    <span :class="isExpired(invitation.expires_at) ? 'text-red-600' : ''">
                      {{ isExpired(invitation.expires_at) ? 'Expired' : 'Expires ' + formatDate(invitation.expires_at) }}
                    </span>
                  </div>
                </div>
              </div>
              <div class="flex items-center space-x-2">
                <button
                  @click="resendInvitation(invitation)"
                  :disabled="resending === invitation.id"
                  class="px-3 py-1.5 text-sm font-medium text-blue-600 hover:bg-blue-50 rounded-lg transition-colors disabled:opacity-50"
                >
                  {{ resending === invitation.id ? 'Sending...' : 'Resend' }}
                </button>
                <button
                  @click="cancelInvitation(invitation)"
                  :disabled="canceling === invitation.id"
                  class="p-2 text-gray-400 hover:text-red-600 rounded-lg hover:bg-red-50 transition-colors disabled:opacity-50"
                  title="Cancel invitation"
                >
                  <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12" />
                  </svg>
                </button>
              </div>
            </div>
          </li>
        </ul>
      </div>
    </div>

    <!-- Roles & Permissions Tab -->
    <div v-else-if="activeTab === 'roles'">
      <ClinicRolesManagement />
    </div>

    <!-- Dermatologist Schedule Modal -->
    <DermatologistScheduleModal
      v-if="scheduleTarget"
      :dermatologist="scheduleTarget"
      @close="scheduleTarget = null"
      @saved="scheduleTarget = null"
    />

    <!-- Dermatologist Consultations Modal -->
    <DermatologistConsultationsModal
      v-if="consultationsTarget"
      :dermatologist="consultationsTarget"
      @close="consultationsTarget = null"
    />

    <!-- Invite Modal -->
    <div v-if="showInviteModal" class="fixed inset-0 z-50 overflow-y-auto">
      <div class="flex items-center justify-center min-h-screen px-4 pt-4 pb-20 text-center sm:block sm:p-0">
        <div class="fixed inset-0 transition-opacity bg-black/50 backdrop-blur-sm" @click="showInviteModal = false"></div>

        <span class="hidden sm:inline-block sm:align-middle sm:h-screen" aria-hidden="true">&#8203;</span>

        <div class="relative inline-block w-full max-w-md p-6 my-8 overflow-hidden text-left align-middle transition-all transform bg-white shadow-xl rounded-2xl z-10">
          <div class="flex items-center justify-between mb-6">
            <h3 class="text-lg font-bold text-gray-900">Invite Team Member</h3>
            <button @click="showInviteModal = false" class="text-gray-400 hover:text-gray-600">
              <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12" />
              </svg>
            </button>
          </div>

          <form @submit.prevent="sendInvitation" class="space-y-5">
            <!-- Email -->
            <div>
              <label for="inviteEmail" class="block text-sm font-medium text-gray-700 mb-2">Email Address</label>
              <input
                id="inviteEmail"
                v-model="inviteForm.email"
                type="email"
                required
                class="block w-full px-4 py-3 border border-gray-300 rounded-lg shadow-sm focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent"
                placeholder="colleague@example.com"
              />
            </div>

            <!-- Role -->
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-3">Role</label>
              <div class="grid grid-cols-3 gap-3">
                <button
                  type="button"
                  @click="inviteForm.role = 'branch_manager'"
                  :class="[
                    'flex flex-col items-center justify-center p-4 border-2 rounded-xl transition-all',
                    inviteForm.role === 'branch_manager'
                      ? 'border-blue-500 bg-blue-50 text-blue-700'
                      : 'border-gray-200 hover:border-gray-300 text-gray-600'
                  ]"
                >
                  <svg class="h-8 w-8 mb-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m5.618-4.016A11.955 11.955 0 0112 2.944a11.955 11.955 0 01-8.618 3.04A12.02 12.02 0 003 9c0 5.591 3.824 10.29 9 11.622 5.176-1.332 9-6.03 9-11.622 0-1.042-.133-2.052-.382-3.016z" />
                  </svg>
                  <span class="font-medium text-sm">Branch Manager</span>
                </button>
                <button
                  type="button"
                  @click="inviteForm.role = 'dermatologist'"
                  :class="[
                    'flex flex-col items-center justify-center p-4 border-2 rounded-xl transition-all',
                    inviteForm.role === 'dermatologist'
                      ? 'border-blue-500 bg-blue-50 text-blue-700'
                      : 'border-gray-200 hover:border-gray-300 text-gray-600'
                  ]"
                >
                  <svg class="h-8 w-8 mb-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4.318 6.318a4.5 4.5 0 000 6.364L12 20.364l7.682-7.682a4.5 4.5 0 00-6.364-6.364L12 7.636l-1.318-1.318a4.5 4.5 0 00-6.364 0z" />
                  </svg>
                  <span class="font-medium text-sm">Dermatologist</span>
                </button>
                <button
                  type="button"
                  @click="inviteForm.role = 'staff'"
                  :class="[
                    'flex flex-col items-center justify-center p-4 border-2 rounded-xl transition-all',
                    inviteForm.role === 'staff'
                      ? 'border-blue-500 bg-blue-50 text-blue-700'
                      : 'border-gray-200 hover:border-gray-300 text-gray-600'
                  ]"
                >
                  <svg class="h-8 w-8 mb-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M16 7a4 4 0 11-8 0 4 4 0 018 0zM12 14a7 7 0 00-7 7h14a7 7 0 00-7-7z" />
                  </svg>
                  <span class="font-medium text-sm">Staff</span>
                </button>
              </div>
            </div>

            <!-- Role Description -->
            <div class="bg-gray-50 rounded-lg p-4">
              <p v-if="inviteForm.role === 'branch_manager'" class="text-sm text-gray-600">
                <strong>Branch Managers</strong> can manage clinic operations, staff, products, services, appointments, and orders. They have similar access to owners.
              </p>
              <p v-else-if="inviteForm.role === 'dermatologist'" class="text-sm text-gray-600">
                <strong>Dermatologists</strong> can conduct consultations, create diagnoses, and prescribe treatments. They will need to submit credentials for verification.
              </p>
              <p v-else class="text-sm text-gray-600">
                <strong>Staff members</strong> can manage appointments, handle administrative tasks, and assist with clinic operations.
              </p>
            </div>

            <!-- Branch/Clinic Selection (Branch Manager only) -->
            <div v-if="inviteForm.role === 'branch_manager'">
              <label for="inviteClinic" class="block text-sm font-medium text-gray-700 mb-2">Assign to Clinic/Branch</label>
              <select
                id="inviteClinic"
                v-model="inviteForm.clinic_id"
                required
                class="block w-full px-4 py-3 border border-gray-300 rounded-lg shadow-sm focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent"
              >
                <option :value="null" disabled>Select a clinic/branch</option>
                <option v-for="clinic in clinics" :key="clinic.id" :value="clinic.id">
                  {{ clinic.name }}
                </option>
              </select>
              <p v-if="clinics.length === 0" class="mt-1 text-xs text-gray-500">No active clinics found. Please create a clinic first.</p>
            </div>

            <!-- Error Message -->
            <div v-if="inviteError" class="rounded-lg bg-red-50 border border-red-200 p-4">
              <p class="text-sm text-red-800">{{ inviteError }}</p>
            </div>

            <!-- Actions -->
            <div class="flex justify-end space-x-3 pt-4">
              <button
                type="button"
                @click="showInviteModal = false"
                class="px-4 py-2.5 border border-gray-300 text-sm font-medium rounded-lg text-gray-700 bg-white hover:bg-gray-50"
              >
                Cancel
              </button>
              <button
                type="submit"
                :disabled="sending"
                class="px-4 py-2.5 border border-transparent text-sm font-semibold rounded-lg text-white bg-blue-600 hover:bg-blue-700 disabled:opacity-50"
              >
                {{ sending ? 'Sending...' : 'Send Invitation' }}
              </button>
            </div>
          </form>
        </div>
      </div>
    </div>

    <!-- Remove Member Confirmation Modal -->
    <div v-if="memberToRemove" class="fixed inset-0 z-50 overflow-y-auto">
      <div class="flex items-center justify-center min-h-screen px-4 pt-4 pb-20 text-center sm:block sm:p-0">
        <div class="fixed inset-0 transition-opacity bg-black/50 backdrop-blur-sm" @click="memberToRemove = null"></div>

        <span class="hidden sm:inline-block sm:align-middle sm:h-screen" aria-hidden="true">&#8203;</span>

        <div class="relative inline-block w-full max-w-md p-6 my-8 overflow-hidden text-left align-middle transition-all transform bg-white shadow-xl rounded-2xl z-10">
          <div class="flex items-center justify-center w-12 h-12 mx-auto mb-4 bg-red-100 rounded-full">
            <svg class="w-6 h-6 text-red-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 9v2m0 4h.01m-6.938 4h13.856c1.54 0 2.502-1.667 1.732-3L13.732 4c-.77-1.333-2.694-1.333-3.464 0L3.34 16c-.77 1.333.192 3 1.732 3z" />
            </svg>
          </div>
          <h3 class="text-lg font-bold text-gray-900 text-center mb-2">Remove Team Member</h3>
          <p class="text-sm text-gray-600 text-center mb-6">
            Are you sure you want to remove <strong>{{ memberToRemove?.name }}</strong> from your clinic? 
            This action cannot be undone.
          </p>
          <div class="flex justify-center space-x-3">
            <button
              @click="memberToRemove = null"
              class="px-4 py-2.5 border border-gray-300 text-sm font-medium rounded-lg text-gray-700 bg-white hover:bg-gray-50"
            >
              Cancel
            </button>
            <button
              @click="removeMember"
              :disabled="removing"
              class="px-4 py-2.5 border border-transparent text-sm font-semibold rounded-lg text-white bg-red-600 hover:bg-red-700 disabled:opacity-50"
            >
              {{ removing ? 'Removing...' : 'Remove Member' }}
            </button>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, reactive, computed, onMounted } from 'vue'
import api from '@/services/api'
import { getRoleDisplayName } from '@/utils/roleDisplay'
import ClinicRolesManagement from '@/components/owner/ClinicRolesManagement.vue'
import DermatologistScheduleModal from '@/components/owner/DermatologistScheduleModal.vue'
import DermatologistConsultationsModal from '@/components/owner/DermatologistConsultationsModal.vue'

const loading = ref(true)
const activeTab = ref('members')
const teamMembers = ref([])
const invitations = ref([])
const showInviteModal = ref(false)
const sending = ref(false)
const resending = ref(null)
const canceling = ref(null)
const removing = ref(false)
const memberToRemove = ref(null)
const inviteError = ref('')
const scheduleTarget = ref(null)
const consultationsTarget = ref(null)

const inviteForm = reactive({
  email: '',
  role: 'dermatologist',
  clinic_id: null
})

const clinics = ref([])

const fetchClinics = async () => {
  try {
    const res = await api.get('/clinics/active')
    clinics.value = res.data.data || []
  } catch (err) {
    console.error('Failed to fetch clinics:', err)
  }
}

const pendingInvitations = computed(() => {
  return invitations.value.filter(inv => inv.status === 'pending')
})

const getCredentialStatus = (member) => {
  // Use dermatologist_status first, fall back to approval_status, then is_approved
  if (member.dermatologist_status && member.dermatologist_status !== 'none') {
    return member.dermatologist_status
  }
  if (member.approval_status) {
    return member.approval_status
  }
  return member.is_approved ? 'approved' : 'none'
}

const getInitials = (name) => {
  if (!name) return '??'
  return name
    .split(' ')
    .map(word => word[0])
    .join('')
    .toUpperCase()
    .slice(0, 2)
}

const getRoleLabel = (role) => {
  return getRoleDisplayName(role)
}

const getRoleBadgeClass = (role) => {
  const classes = {
    'dermatologist': 'px-2 py-0.5 text-xs font-medium rounded-full bg-purple-100 text-purple-800',
    'staff': 'px-2 py-0.5 text-xs font-medium rounded-full bg-gray-100 text-gray-800',
    'branch_manager': 'px-2 py-0.5 text-xs font-medium rounded-full bg-blue-100 text-blue-800',
    'owner': 'px-2 py-0.5 text-xs font-medium rounded-full bg-green-100 text-green-800'
  }
  return classes[role] || 'px-2 py-0.5 text-xs font-medium rounded-full bg-gray-100 text-gray-800'
}

const formatDate = (dateString) => {
  if (!dateString) return ''
  const date = new Date(dateString)
  const now = new Date()
  const diffDays = Math.floor((now - date) / (1000 * 60 * 60 * 24))
  
  if (diffDays === 0) return 'Today'
  if (diffDays === 1) return 'Yesterday'
  if (diffDays < 7) return `${diffDays} days ago`
  
  return date.toLocaleDateString('en-US', { month: 'short', day: 'numeric', year: 'numeric' })
}

const isExpired = (expiresAt) => {
  return new Date(expiresAt) < new Date()
}

const fetchData = async () => {
  try {
    loading.value = true
    inviteError.value = ''
    
    console.log('Fetching team data...')
    
    const [membersRes, invitationsRes] = await Promise.all([
      api.get('/team'),
      api.get('/invitations')
    ])
    
    console.log('Members response:', membersRes.data)
    console.log('Invitations response:', invitationsRes.data)
    
    // Handle both array response (super admin) and object response (owner)
    const membersData = membersRes.data.data
    if (Array.isArray(membersData)) {
      // Super admin gets an array of all members
      teamMembers.value = membersData
    } else if (membersData && typeof membersData === 'object') {
      // Owner gets { owner, members } structure
      const members = membersData.members || []
      const owner = membersData.owner
      teamMembers.value = owner ? [owner, ...members] : members
    } else {
      teamMembers.value = []
    }
    
    invitations.value = invitationsRes.data.data || []
    
    console.log('Team members:', teamMembers.value)
    console.log('Invitations:', invitations.value)
  } catch (err) {
    console.error('Failed to fetch team data:', err)
    console.error('Error response:', err.response)
    inviteError.value = err.response?.data?.message || 'Failed to load team data. You may not have a clinic associated with your account.'
  } finally {
    loading.value = false
    console.log('Loading finished. Error:', inviteError.value)
  }
}

const sendInvitation = async () => {
  try {
    sending.value = true
    inviteError.value = ''
    
    const payload = {
      email: inviteForm.email,
      role: inviteForm.role
    }
    if (inviteForm.role === 'branch_manager' && inviteForm.clinic_id) {
      payload.clinic_id = inviteForm.clinic_id
    }
    await api.post('/invitations', payload)
    
    // Refresh invitations and close modal
    await fetchData()
    showInviteModal.value = false
    inviteForm.email = ''
    inviteForm.role = 'dermatologist'
    inviteForm.clinic_id = null
  } catch (err) {
    inviteError.value = err.response?.data?.message || 'Failed to send invitation'
  } finally {
    sending.value = false
  }
}

const resendInvitation = async (invitation) => {
  try {
    resending.value = invitation.id
    await api.post(`/invitations/${invitation.id}/resend`)
    await fetchData()
  } catch (err) {
    console.error('Failed to resend invitation:', err)
  } finally {
    resending.value = null
  }
}

const cancelInvitation = async (invitation) => {
  try {
    canceling.value = invitation.id
    await api.delete(`/invitations/${invitation.id}`)
    invitations.value = invitations.value.filter(inv => inv.id !== invitation.id)
  } catch (err) {
    console.error('Failed to cancel invitation:', err)
  } finally {
    canceling.value = null
  }
}

const confirmRemoveMember = (member) => {
  memberToRemove.value = member
}

const removeMember = async () => {
  if (!memberToRemove.value) return
  
  try {
    removing.value = true
    await api.delete(`/team/${memberToRemove.value.id}`)
    teamMembers.value = teamMembers.value.filter(m => m.id !== memberToRemove.value.id)
    memberToRemove.value = null
  } catch (err) {
    console.error('Failed to remove member:', err)
  } finally {
    removing.value = false
  }
}

onMounted(() => {
  fetchData()
  fetchClinics()
})
</script>
