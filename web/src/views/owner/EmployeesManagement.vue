<template>
  <div class="space-y-6">
    <!-- Header -->
    <div class="flex flex-col sm:flex-row sm:items-center sm:justify-between gap-4">
      <div>
        <h1 class="text-2xl font-bold text-gray-900">Employees</h1>
        <p class="mt-1 text-gray-600">Manage your clinic's employees, invitations, and roles</p>
      </div>
      <button
        @click="showInviteModal = true"
        class="inline-flex items-center px-4 py-2.5 border border-transparent text-sm font-semibold rounded-lg text-white bg-blue-600 hover:bg-blue-700 shadow-sm"
      >
        <svg class="w-5 h-5 mr-2 -ml-1" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 6v6m0 0v6m0-6h6m-6 0H6" />
        </svg>
        Invite Employee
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
          Employees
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
          <h3 class="text-sm font-medium text-red-800">Unable to load employee data</h3>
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

    <!-- Employees Tab -->
    <div v-else-if="activeTab === 'members'">
      <!-- Search & Filter Bar -->
      <div class="bg-white rounded-xl border border-gray-200 p-4 mb-4">
        <div class="flex flex-wrap gap-3">
          <input
            v-model="searchQuery"
            type="text"
            placeholder="Search by name or email..."
            class="flex-1 min-w-[200px] px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent text-sm"
          />
          <select v-model="filterHrStatus" class="px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 text-sm">
            <option value="">All HR Status</option>
            <option value="hr_complete">HR Complete</option>
            <option value="hr_incomplete">HR Incomplete</option>
            <option value="no_record">No HR Record</option>
          </select>
          <select v-model="filterRole" class="px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 text-sm">
            <option value="">All Roles</option>
            <option value="owner">Owner</option>
            <option value="branch_manager">Branch Manager</option>
            <option value="dermatologist">Dermatologist</option>
            <option value="staff">Staff</option>
          </select>
        </div>
      </div>

      <div v-if="filteredMembers.length === 0" class="text-center py-12 bg-white rounded-xl border border-gray-200">
        <svg class="mx-auto h-12 w-12 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17 20h5v-2a3 3 0 00-5.356-1.857M17 20H7m10 0v-2c0-.656-.126-1.283-.356-1.857M7 20H2v-2a3 3 0 015.356-1.857M7 20v-2c0-.656.126-1.283.356-1.857m0 0a5.002 5.002 0 019.288 0M15 7a3 3 0 11-6 0 3 3 0 016 0zm6 3a2 2 0 11-4 0 2 2 0 014 0zM7 10a2 2 0 11-4 0 2 2 0 014 0z" />
        </svg>
        <h3 class="mt-4 text-lg font-medium text-gray-900">No employees found</h3>
        <p class="mt-2 text-gray-500">
          {{ teamMembers.length === 0 ? 'Invite dermatologists and staff to join your clinic.' : 'Try adjusting your search or filter.' }}
        </p>
        <button
          v-if="teamMembers.length === 0"
          @click="showInviteModal = true"
          class="mt-4 inline-flex items-center px-4 py-2 border border-transparent text-sm font-medium rounded-lg text-blue-600 bg-blue-50 hover:bg-blue-100"
        >
          Send an invitation
        </button>
      </div>

      <!-- Members List -->
      <div v-else class="bg-white rounded-xl border border-gray-200 overflow-hidden">
        <ul class="divide-y divide-gray-200">
          <li v-for="member in filteredMembers" :key="member.id" class="p-4 sm:p-6 hover:bg-gray-50 transition-colors">
            <div class="flex items-start justify-between">
              <div class="flex items-start space-x-4">
                <div class="h-12 w-12 rounded-full bg-gradient-to-br from-blue-500 to-blue-600 flex items-center justify-center text-white font-semibold text-lg flex-shrink-0">
                  {{ getInitials(member.name) }}
                </div>
                <div class="min-w-0">
                  <div class="flex items-center space-x-2 flex-wrap gap-y-1">
                    <h4 class="font-semibold text-gray-900">{{ member.name }}</h4>
                    <span :class="getRoleBadgeClass(member.user_type)">
                      {{ getMemberRoleLabel(member) }}
                    </span>
                    <!-- HR Status Badges -->
                    <span v-if="member.hr_employee" class="px-2 py-0.5 text-xs font-medium rounded-full bg-green-100 text-green-800">
                      {{ member.hr_employee.employee_number }}
                    </span>
                    <span v-if="member.hr_employee && isHrIncomplete(member.hr_employee)" class="px-2 py-0.5 text-xs font-medium rounded-full bg-yellow-100 text-yellow-700">
                      HR Incomplete
                    </span>
                    <span v-if="!member.hr_employee" class="px-2 py-0.5 text-xs font-medium rounded-full bg-orange-100 text-orange-700">
                      No HR Record
                    </span>
                  </div>
                  <p class="text-sm text-gray-500">{{ member.email }}</p>
                  
                  <!-- HR Employee Details (if exists) -->
                  <div v-if="member.hr_employee" class="mt-2 flex flex-wrap items-center gap-x-4 gap-y-1 text-xs text-gray-500">
                    <span v-if="member.hr_employee.position" class="flex items-center">
                      <svg class="w-3.5 h-3.5 mr-1 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M21 13.255A23.931 23.931 0 0112 15c-3.183 0-6.22-.62-9-1.745M16 6V4a2 2 0 00-2-2h-4a2 2 0 00-2 2v2m4 6h.01M5 20h14a2 2 0 002-2V8a2 2 0 00-2-2H5a2 2 0 00-2 2v10a2 2 0 002 2z" /></svg>
                      {{ member.hr_employee.position.title }}
                    </span>
                    <span class="flex items-center">
                      <span :class="getEmploymentStatusClass(member.hr_employee.employment_status)">
                        {{ formatEmploymentStatus(member.hr_employee.employment_status) }}
                      </span>
                    </span>
                    <span class="flex items-center">
                      {{ formatEmploymentType(member.hr_employee.employment_type) }}
                    </span>
                    <span v-if="member.hr_employee.date_hired" class="flex items-center">
                      Hired: {{ formatDate(member.hr_employee.date_hired) }}
                    </span>
                  </div>

                  <!-- Non-HR info -->
                  <div v-else class="mt-1 flex items-center space-x-3 text-xs text-gray-500">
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

              <!-- Actions -->
              <div class="flex items-center space-x-2 flex-shrink-0 ml-4">
                <!-- Edit Member -->
                <button
                  v-if="!member.is_owner"
                  @click="openEditMember(member)"
                  class="inline-flex items-center gap-1.5 px-3 py-1.5 text-sm font-medium text-gray-600 bg-gray-50 hover:bg-gray-100 rounded-lg transition-colors"
                  title="Edit employee"
                >
                  <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15.232 5.232l3.536 3.536m-2.036-5.036a2.5 2.5 0 113.536 3.536L6.5 21.036H3v-3.572L16.732 3.732z" />
                  </svg>
                  Edit
                </button>
                <!-- HR Record Actions -->
                <router-link
                  v-if="member.hr_employee && isHrIncomplete(member.hr_employee)"
                  :to="`/hr/employees/${member.hr_employee.id}/edit`"
                  class="inline-flex items-center gap-1.5 px-3 py-1.5 text-sm font-medium text-orange-600 bg-orange-50 hover:bg-orange-100 rounded-lg transition-colors"
                  title="Complete HR details"
                >
                  <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M11 5H6a2 2 0 00-2 2v11a2 2 0 002 2h11a2 2 0 002-2v-5m-1.414-9.414a2 2 0 112.828 2.828L11.828 15H9v-2.828l8.586-8.586z" />
                  </svg>
                  Complete HR
                </router-link>
                <router-link
                  v-else-if="member.hr_employee"
                  :to="`/hr/employees/${member.hr_employee.id}`"
                  class="inline-flex items-center gap-1.5 px-3 py-1.5 text-sm font-medium text-indigo-600 bg-indigo-50 hover:bg-indigo-100 rounded-lg transition-colors"
                  title="View HR details"
                >
                  <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 12a3 3 0 11-6 0 3 3 0 016 0z" />
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M2.458 12C3.732 7.943 7.523 5 12 5c4.478 0 8.268 2.943 9.542 7-1.274 4.057-5.064 7-9.542 7-4.477 0-8.268-2.943-9.542-7z" />
                  </svg>
                  HR Details
                </router-link>
                <router-link
                  v-else
                  :to="`/hr/employees/create?user_id=${member.id}`"
                  class="inline-flex items-center gap-1.5 px-3 py-1.5 text-sm font-medium text-orange-600 bg-orange-50 hover:bg-orange-100 rounded-lg transition-colors"
                  title="Create HR record"
                >
                  <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 6v6m0 0v6m0-6h6m-6 0H6" />
                  </svg>
                  Setup HR
                </router-link>

                <!-- Dermatologist Actions -->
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

                <!-- Remove -->
                <button
                  v-if="!member.is_owner"
                  @click="confirmRemoveMember(member)"
                  class="p-2 text-gray-400 hover:text-red-600 rounded-lg hover:bg-red-50 transition-colors"
                  title="Remove employee"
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
            <h3 class="text-lg font-bold text-gray-900">Invite Employee</h3>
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
              <div v-if="loadingRoles" class="flex justify-center py-4">
                <div class="animate-spin rounded-full h-6 w-6 border-b-2 border-blue-600"></div>
              </div>
              <div v-else class="grid gap-2" :class="availableRoles.length <= 3 ? 'grid-cols-3' : 'grid-cols-1'">
                <button
                  v-for="role in availableRoles"
                  :key="role.name"
                  type="button"
                  @click="inviteForm.role = role.name"
                  :class="[
                    'flex items-center p-3 border-2 rounded-xl transition-all text-left',
                    availableRoles.length <= 3 ? 'flex-col justify-center text-center' : 'gap-3',
                    inviteForm.role === role.name
                      ? 'border-blue-500 bg-blue-50 text-blue-700'
                      : 'border-gray-200 hover:border-gray-300 text-gray-600'
                  ]"
                >
                  <svg v-if="availableRoles.length <= 3" class="h-8 w-8 mb-2 flex-shrink-0" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" :d="getRoleIcon(role.name)" />
                  </svg>
                  <div :class="availableRoles.length <= 3 ? '' : 'flex-1 min-w-0'">
                    <span class="font-medium text-sm block">{{ formatRoleName(role.name) }}</span>
                    <span v-if="!role.is_system_role && availableRoles.length > 3" class="text-xs text-blue-500 font-normal">Custom Role</span>
                  </div>
                  <span v-if="!role.is_system_role && availableRoles.length <= 3" class="text-[10px] text-blue-500 font-normal mt-0.5">Custom</span>
                </button>
              </div>
            </div>

            <!-- Role Description -->
            <div class="bg-gray-50 rounded-lg p-4">
              <p class="text-sm text-gray-600">
                <template v-if="inviteForm.role === 'branch_manager'">
                  <strong>Branch Managers</strong> can manage clinic operations, staff, products, services, appointments, and orders. They have similar access to owners.
                </template>
                <template v-else-if="inviteForm.role === 'dermatologist'">
                  <strong>Dermatologists</strong> can conduct consultations, create diagnoses, and prescribe treatments. They will need to submit credentials for verification.
                </template>
                <template v-else-if="inviteForm.role === 'staff'">
                  <strong>Staff members</strong> can manage appointments, handle administrative tasks, and assist with clinic operations.
                </template>
                <template v-else>
                  <strong>{{ formatRoleName(inviteForm.role) }}</strong>
                  <template v-if="selectedRoleDescription"> — {{ selectedRoleDescription }}</template>
                  <template v-else> will have custom permissions assigned to this role.</template>
                </template>
              </p>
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
          <h3 class="text-lg font-bold text-gray-900 text-center mb-2">Remove Employee</h3>
          <p class="text-sm text-gray-600 text-center mb-2">
            Are you sure you want to remove <strong>{{ memberToRemove?.name }}</strong> from your clinic? 
          </p>
          <p v-if="memberToRemove?.hr_employee" class="text-sm text-orange-600 text-center mb-6">
            This employee has an HR record ({{ memberToRemove.hr_employee.employee_number }}). The HR record will remain but they will be detached from the clinic.
          </p>
          <p v-else class="text-sm text-gray-500 text-center mb-6">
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
              {{ removing ? 'Removing...' : 'Remove Employee' }}
            </button>
          </div>
        </div>
      </div>
    </div>

    <!-- Edit Member Modal -->
    <div v-if="editMember" class="fixed inset-0 z-50 overflow-y-auto">
      <div class="flex items-center justify-center min-h-screen px-4 pt-4 pb-20 text-center sm:block sm:p-0">
        <div class="fixed inset-0 transition-opacity bg-black/50 backdrop-blur-sm" @click="editMember = null"></div>
        <span class="hidden sm:inline-block sm:align-middle sm:h-screen" aria-hidden="true">&#8203;</span>
        <div class="relative inline-block w-full max-w-md p-6 my-8 overflow-hidden text-left align-middle transition-all transform bg-white shadow-xl rounded-2xl z-10">
          <div class="flex items-center justify-between mb-5">
            <h3 class="text-lg font-bold text-gray-900">Edit Employee</h3>
            <button @click="editMember = null" class="text-gray-400 hover:text-gray-600">
              <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12" />
              </svg>
            </button>
          </div>

          <!-- Member Identity -->
          <div class="mb-5 flex items-center gap-3 p-3 bg-gray-50 rounded-lg">
            <div class="h-10 w-10 rounded-full bg-gradient-to-br from-blue-500 to-blue-600 flex items-center justify-center text-white font-medium text-sm flex-shrink-0">
              {{ getInitials(editMember.name) }}
            </div>
            <div>
              <p class="font-medium text-gray-900">{{ editMember.email }}</p>
              <p class="text-xs text-gray-500">ID: {{ editMember.id }}</p>
            </div>
          </div>

          <form @submit.prevent="saveEditMember" class="space-y-4">
            <!-- Name -->
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-1">Name</label>
              <input
                v-model="editForm.name"
                type="text"
                required
                class="block w-full px-3 py-2.5 border border-gray-300 rounded-lg shadow-sm focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent text-sm"
                placeholder="Employee name"
              />
            </div>

            <!-- Phone Number -->
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-1">Phone Number</label>
              <input
                v-model="editForm.phone_number"
                type="text"
                class="block w-full px-3 py-2.5 border border-gray-300 rounded-lg shadow-sm focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent text-sm"
                placeholder="e.g. 09171234567"
              />
            </div>

            <!-- Role -->
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-1">Role</label>
              <select
                v-model="editForm.role_id"
                class="w-full px-3 py-2.5 border border-gray-300 rounded-lg text-sm focus:ring-2 focus:ring-blue-500 focus:border-transparent"
              >
                <option :value="null" disabled>Select a role</option>
                <option v-for="role in availableRoles" :key="role.id" :value="role.id">
                  {{ formatRoleName(role.name) }}
                </option>
              </select>
            </div>

            <!-- Error Message -->
            <div v-if="editError" class="rounded-lg bg-red-50 border border-red-200 p-3">
              <p class="text-sm text-red-800">{{ editError }}</p>
            </div>

            <!-- Actions -->
            <div class="flex justify-end gap-3 pt-2">
              <button
                type="button"
                @click="editMember = null"
                class="px-4 py-2.5 border border-gray-300 text-sm font-medium rounded-lg text-gray-700 bg-white hover:bg-gray-50"
              >
                Cancel
              </button>
              <button
                type="submit"
                :disabled="editing"
                class="px-4 py-2.5 border border-transparent text-sm font-semibold rounded-lg text-white bg-blue-600 hover:bg-blue-700 disabled:opacity-50"
              >
                {{ editing ? 'Saving...' : 'Save Changes' }}
              </button>
            </div>
          </form>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, reactive, computed, onMounted, watch } from 'vue'
import api from '@/services/api'
import hrService from '@/services/hr'
import roleService from '@/services/roles'
import { getRoleDisplayName, getRoleDisplayNames } from '@/utils/roleDisplay'
import ClinicRolesManagement from '@/components/owner/ClinicRolesManagement.vue'
import DermatologistScheduleModal from '@/components/owner/DermatologistScheduleModal.vue'
import DermatologistConsultationsModal from '@/components/owner/DermatologistConsultationsModal.vue'
import { formatRelativeDate as formatDate } from '@/utils/formatters'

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
const searchQuery = ref('')
const filterHrStatus = ref('')
const filterRole = ref('')

// Dynamic roles for invite modal
const availableRoles = ref([])
const loadingRoles = ref(false)

// Edit member modal state
const editMember = ref(null)
const editForm = reactive({ name: '', phone_number: '', role_id: null })
const editing = ref(false)
const editError = ref('')

const inviteForm = reactive({
  email: '',
  role: 'dermatologist'
})

const pendingInvitations = computed(() => {
  return invitations.value.filter(inv => inv.status === 'pending')
})

const filteredMembers = computed(() => {
  let members = teamMembers.value

  // Search filter
  if (searchQuery.value) {
    const q = searchQuery.value.toLowerCase()
    members = members.filter(m =>
      m.name?.toLowerCase().includes(q) ||
      m.email?.toLowerCase().includes(q) ||
      m.hr_employee?.employee_number?.toLowerCase().includes(q)
    )
  }

  // HR status filter
  if (filterHrStatus.value === 'hr_complete') {
    members = members.filter(m => m.hr_employee && !isHrIncomplete(m.hr_employee))
  } else if (filterHrStatus.value === 'hr_incomplete') {
    members = members.filter(m => m.hr_employee && isHrIncomplete(m.hr_employee))
  } else if (filterHrStatus.value === 'no_record') {
    members = members.filter(m => !m.hr_employee)
  }

  // Role filter
  if (filterRole.value) {
    members = members.filter(m => m.user_type === filterRole.value)
  }

  return members
})

const isHrIncomplete = (hrEmployee) => {
  if (!hrEmployee) return false
  return (
    parseFloat(hrEmployee.basic_salary) === 0 ||
    !hrEmployee.position
  )
}

const getCredentialStatus = (member) => {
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

const getMemberRoleLabel = (member) => {
  const roles = member.roles || []
  if (roles.length > 0) {
    const roleNames = roles.map(r => typeof r === 'string' ? r : r.name)
    return getRoleDisplayNames(roleNames)
  }
  return getRoleDisplayName(member.user_type)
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

const getEmploymentStatusClass = (status) => {
  const classes = {
    'active': 'px-1.5 py-0.5 text-xs font-medium rounded bg-green-100 text-green-700',
    'on_leave': 'px-1.5 py-0.5 text-xs font-medium rounded bg-yellow-100 text-yellow-700',
    'suspended': 'px-1.5 py-0.5 text-xs font-medium rounded bg-red-100 text-red-700',
    'terminated': 'px-1.5 py-0.5 text-xs font-medium rounded bg-gray-100 text-gray-700',
    'resigned': 'px-1.5 py-0.5 text-xs font-medium rounded bg-gray-100 text-gray-700',
  }
  return classes[status] || 'px-1.5 py-0.5 text-xs font-medium rounded bg-gray-100 text-gray-700'
}

const formatEmploymentStatus = (status) => {
  return status?.replace(/_/g, ' ').replace(/\b\w/g, l => l.toUpperCase()) || ''
}

const formatEmploymentType = (type) => {
  const labels = {
    'full_time': 'Full Time',
    'part_time': 'Part Time',
    'contract': 'Contract',
    'probationary': 'Probationary'
  }
  return labels[type] || type || ''
}

const isExpired = (expiresAt) => {
  return new Date(expiresAt) < new Date()
}

const formatRoleName = (name) => {
  if (!name) return ''
  return name
    .replace(/_/g, ' ')
    .replace(/\b\w/g, l => l.toUpperCase())
}

const getRoleIcon = (roleName) => {
  const icons = {
    'branch_manager': 'M9 12l2 2 4-4m5.618-4.016A11.955 11.955 0 0112 2.944a11.955 11.955 0 01-8.618 3.04A12.02 12.02 0 003 9c0 5.591 3.824 10.29 9 11.622 5.176-1.332 9-6.03 9-11.622 0-1.042-.133-2.052-.382-3.016z',
    'dermatologist': 'M4.318 6.318a4.5 4.5 0 000 6.364L12 20.364l7.682-7.682a4.5 4.5 0 00-6.364-6.364L12 7.636l-1.318-1.318a4.5 4.5 0 00-6.364 0z',
    'staff': 'M16 7a4 4 0 11-8 0 4 4 0 018 0zM12 14a7 7 0 00-7 7h14a7 7 0 00-7-7z',
  }
  return icons[roleName] || 'M17 20h5v-2a3 3 0 00-5.356-1.857M17 20H7m10 0v-2c0-.656-.126-1.283-.356-1.857M7 20H2v-2a3 3 0 015.356-1.857M7 20v-2c0-.656.126-1.283.356-1.857m0 0a5.002 5.002 0 019.288 0M15 7a3 3 0 11-6 0 3 3 0 016 0zm6 3a2 2 0 11-4 0 2 2 0 014 0zM7 10a2 2 0 11-4 0 2 2 0 014 0z'
}

const selectedRoleDescription = computed(() => {
  const role = availableRoles.value.find(r => r.name === inviteForm.role)
  return role?.description || ''
})

const fetchRoles = async () => {
  try {
    loadingRoles.value = true
    const response = await roleService.getRoles()
    const roles = response.data || []
    // Filter to only clinic-assignable roles (exclude super_admin, owner, patient)
    availableRoles.value = roles.filter(r =>
      !['platform_admin', 'owner', 'patient'].includes(r.name)
    )
    // If current selected role is not in the list, select the first available
    if (availableRoles.value.length > 0 && !availableRoles.value.find(r => r.name === inviteForm.role)) {
      inviteForm.role = availableRoles.value[0].name
    }
  } catch (err) {
    console.error('Failed to fetch roles:', err)
    // Fallback to system roles if fetch fails
    availableRoles.value = [
      { name: 'branch_manager', is_system_role: true },
      { name: 'dermatologist', is_system_role: true },
      { name: 'staff', is_system_role: true },
    ]
  } finally {
    loadingRoles.value = false
  }
}

// Fetch roles when invite modal opens (always re-fetch to pick up newly created roles)
watch(showInviteModal, (isOpen) => {
  if (isOpen) {
    fetchRoles()
  }
})

const fetchData = async () => {
  try {
    loading.value = true
    inviteError.value = ''
    
    const [membersRes, invitationsRes] = await Promise.all([
      api.get('/team'),
      api.get('/invitations')
    ])
    
    // Handle both array response (super admin) and object response (owner)
    const membersData = membersRes.data.data
    if (Array.isArray(membersData)) {
      teamMembers.value = membersData
    } else if (membersData && typeof membersData === 'object') {
      const members = membersData.members || []
      const owner = membersData.owner
      teamMembers.value = owner ? [owner, ...members] : members
    } else {
      teamMembers.value = []
    }
    
    invitations.value = invitationsRes.data.data || []
  } catch (err) {
    console.error('Failed to fetch employee data:', err)
    inviteError.value = err.response?.data?.message || 'Failed to load employee data. You may not have a clinic associated with your account.'
  } finally {
    loading.value = false
  }
}

const sendInvitation = async () => {
  try {
    sending.value = true
    inviteError.value = ''
    
    await api.post('/invitations', {
      email: inviteForm.email,
      role: inviteForm.role
    })
    
    await fetchData()
    showInviteModal.value = false
    inviteForm.email = ''
    inviteForm.role = 'dermatologist'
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
    console.error('Failed to remove employee:', err)
  } finally {
    removing.value = false
  }
}

// ─── Edit Member ──────────────────────────────────

const openEditMember = (member) => {
  editMember.value = member
  editForm.name = member.name || ''
  editForm.phone_number = member.phone_number || ''
  // Get the current role id from member.roles (now {id, name} objects)
  const roles = member.roles || []
  const currentRole = roles.length > 0 ? roles[0] : null
  editForm.role_id = currentRole ? currentRole.id : null
  editError.value = ''
  // Ensure roles are loaded
  if (availableRoles.value.length === 0) {
    fetchRoles()
  }
}

const saveEditMember = async () => {
  if (!editMember.value) return
  editing.value = true
  editError.value = ''
  try {
    const payload = {
      name: editForm.name,
      phone_number: editForm.phone_number || null,
    }
    if (editForm.role_id) {
      payload.role_id = editForm.role_id
    }
    await api.put(`/team/members/${editMember.value.id}`, payload)
    editMember.value = null
    await fetchData()
  } catch (err) {
    editError.value = err.response?.data?.message || 'Failed to update employee'
  } finally {
    editing.value = false
  }
}

onMounted(() => {
  fetchData()
})
</script>
