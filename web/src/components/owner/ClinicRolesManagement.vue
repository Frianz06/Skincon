<template>
  <div>
    <!-- Header -->
    <div class="flex items-center justify-between mb-6">
      <div>
        <h2 class="text-xl font-semibold text-gray-900">Roles & Permissions</h2>
        <p class="mt-1 text-sm text-gray-600">
          Manage custom roles for your clinic. System roles are read-only.
        </p>
      </div>
      <button
        v-if="canCreate"
        @click="showCreateModal = true"
        class="inline-flex items-center px-4 py-2 bg-blue-600 hover:bg-blue-700 text-white font-medium rounded-lg shadow-sm transition-colors"
      >
        <svg class="h-5 w-5 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 4v16m8-8H4" />
        </svg>
        Create Custom Role
      </button>
    </div>

    <!-- Loading State -->
    <div v-if="loading" class="flex justify-center py-12">
      <svg class="animate-spin h-8 w-8 text-blue-600" fill="none" viewBox="0 0 24 24">
        <circle class="opacity-25" cx="12" cy="12" r="10" stroke="currentColor" stroke-width="4"></circle>
        <path class="opacity-75" fill="currentColor" d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4zm2 5.291A7.962 7.962 0 014 12H0c0 3.042 1.135 5.824 3 7.938l3-2.647z"></path>
      </svg>
    </div>

    <!-- Error State -->
    <div v-else-if="error" class="bg-red-50 border border-red-200 text-red-700 px-4 py-3 rounded-lg">
      {{ error }}
      <button @click="fetchRoles" class="underline ml-2">Retry</button>
    </div>

    <!-- Roles Grid -->
    <div v-else>
      <!-- System Roles Section -->
      <div class="mb-8">
        <h3 class="text-lg font-medium text-gray-900 mb-4 flex items-center">
          <svg class="h-5 w-5 mr-2 text-gray-500" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m5.618-4.016A11.955 11.955 0 0112 2.944a11.955 11.955 0 01-8.618 3.04A12.02 12.02 0 003 9c0 5.591 3.824 10.29 9 11.622 5.176-1.332 9-6.03 9-11.622 0-1.042-.133-2.052-.382-3.016z" />
          </svg>
          System Roles
        </h3>
        <div v-if="systemRoles.length > 0" class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-4">
          <div
            v-for="role in systemRoles"
            :key="role.id"
            class="bg-gray-50 border border-gray-200 rounded-lg p-4 hover:shadow-md transition-shadow"
          >
            <div class="flex items-start justify-between mb-3">
              <div class="flex-1">
                <div class="flex items-center gap-2">
                  <h4 class="text-lg font-semibold text-gray-900 capitalize">{{ role.name.replace('_', ' ') }}</h4>
                  <span class="inline-flex px-2 py-0.5 text-xs font-medium bg-gray-200 text-gray-700 rounded">
                    SYSTEM
                  </span>
                </div>
                <p v-if="role.description" class="mt-1 text-sm text-gray-600">
                  {{ role.description }}
                </p>
              </div>
            </div>
            <div class="flex items-center justify-between text-sm">
              <div class="flex items-center gap-4">
                <span class="text-gray-600">
                  <span class="font-medium text-gray-900">{{ role.permissions_count || 0 }}</span>
                  {{ role.permissions_count === 1 ? 'permission' : 'permissions' }}
                </span>
                <span class="text-gray-600">
                  <span class="font-medium text-gray-900">{{ role.users_count || 0 }}</span>
                  {{ role.users_count === 1 ? 'user' : 'users' }}
                </span>
              </div>
            </div>
          </div>
        </div>
        <p v-else class="text-sm text-gray-500 italic">No system roles found</p>
      </div>

      <!-- Custom Roles Section -->
      <div>
        <h3 class="text-lg font-medium text-gray-900 mb-4 flex items-center">
          <svg class="h-5 w-5 mr-2 text-blue-500" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 6V4m0 2a2 2 0 100 4m0-4a2 2 0 110 4m-6 8a2 2 0 100-4m0 4a2 2 0 110-4m0 4v2m0-6V4m6 6v10m6-2a2 2 0 100-4m0 4a2 2 0 110-4m0 4v2m0-6V4" />
          </svg>
          Custom Roles
        </h3>
        <div v-if="customRoles.length > 0" class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-4">
          <div
            v-for="role in customRoles"
            :key="role.id"
            class="bg-white border border-blue-200 rounded-lg p-4 hover:shadow-md transition-shadow"
          >
            <div class="flex items-start justify-between mb-3">
              <div class="flex-1">
                <div class="flex items-center gap-2">
                  <h4 class="text-lg font-semibold text-gray-900">{{ role.name }}</h4>
                  <span class="inline-flex px-2 py-0.5 text-xs font-medium bg-blue-100 text-blue-700 rounded">
                    CUSTOM
                  </span>
                </div>
                <p v-if="role.description" class="mt-1 text-sm text-gray-600">
                  {{ role.description }}
                </p>
              </div>
            </div>
            <div class="flex items-center justify-between text-sm mb-4">
              <div class="flex items-center gap-4">
                <span class="text-gray-600">
                  <span class="font-medium text-gray-900">{{ role.permissions_count || 0 }}</span>
                  {{ role.permissions_count === 1 ? 'permission' : 'permissions' }}
                </span>
                <span class="text-gray-600">
                  <span class="font-medium text-gray-900">{{ role.users_count || 0 }}</span>
                  {{ role.users_count === 1 ? 'user' : 'users' }}
                </span>
              </div>
            </div>
            <div class="flex gap-2">
              <button
                v-if="role.is_editable"
                @click="editRole(role)"
                class="flex-1 inline-flex items-center justify-center px-3 py-1.5 text-sm font-medium text-blue-600 bg-blue-50 hover:bg-blue-100 rounded-lg transition-colors"
              >
                <svg class="h-4 w-4 mr-1" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M11 5H6a2 2 0 00-2 2v11a2 2 0 002 2h11a2 2 0 002-2v-5m-1.414-9.414a2 2 0 112.828 2.828L11.828 15H9v-2.828l8.586-8.586z" />
                </svg>
                Edit
              </button>
              <button
                v-if="role.is_deletable"
                @click="confirmDeleteRole(role)"
                class="flex-1 inline-flex items-center justify-center px-3 py-1.5 text-sm font-medium text-red-600 bg-red-50 hover:bg-red-100 rounded-lg transition-colors"
              >
                <svg class="h-4 w-4 mr-1" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 7l-.867 12.142A2 2 0 0116.138 21H7.862a2 2 0 01-1.995-1.858L5 7m5 4v6m4-6v6m1-10V4a1 1 0 00-1-1h-4a1 1 0 00-1 1v3M4 7h16" />
                </svg>
                Delete
              </button>
            </div>
          </div>
        </div>
        <div v-else class="bg-gray-50 border border-gray-200 rounded-lg p-8 text-center">
          <svg class="mx-auto h-12 w-12 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 6V4m0 2a2 2 0 100 4m0-4a2 2 0 110 4m-6 8a2 2 0 100-4m0 4a2 2 0 110-4m0 4v2m0-6V4m6 6v10m6-2a2 2 0 100-4m0 4a2 2 0 110-4m0 4v2m0-6V4" />
          </svg>
          <h3 class="mt-2 text-sm font-medium text-gray-900">No custom roles</h3>
          <p class="mt-1 text-sm text-gray-500">Get started by creating a custom role for your clinic.</p>
          <div class="mt-6">
            <button
              @click="showCreateModal = true"
              class="inline-flex items-center px-4 py-2 bg-blue-600 hover:bg-blue-700 text-white text-sm font-medium rounded-lg shadow-sm transition-colors"
            >
              <svg class="h-5 w-5 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 4v16m8-8H4" />
              </svg>
              Create Custom Role
            </button>
          </div>
        </div>
      </div>
    </div>

    <!-- Create/Edit Modal -->
    <RoleFormModal
      v-if="showCreateModal"
      :role="editingRole"
      @close="closeModal"
      @saved="handleRoleSaved"
    />

    <!-- Delete Confirmation Modal -->
    <DeleteConfirmModal
      v-if="showDeleteModal"
      :role="deletingRole"
      @close="showDeleteModal = false"
      @confirm="handleDeleteConfirm"
    />
  </div>
</template>

<script setup>
import { ref, computed, onMounted } from 'vue'
import { useAuthStore } from '@/stores/auth'
import { rolesService } from '@/services/roles'
import RoleFormModal from '@/components/roles/RoleFormModal.vue'
import DeleteConfirmModal from '@/components/roles/DeleteConfirmModal.vue'

const auth = useAuthStore()

const loading = ref(true)
const error = ref(null)
const roles = ref([])
const showCreateModal = ref(false)
const showDeleteModal = ref(false)
const editingRole = ref(null)
const deletingRole = ref(null)

const canCreate = computed(() => {
  // Role management is available to owners and clinic managers (or platform_admin bypass)
  return auth.bypassesRbac || auth.hasRole('owner') || auth.hasRole('branch_manager')
})

const systemRoles = computed(() => {
  return roles.value.filter(role => role.is_system_role)
})

const customRoles = computed(() => {
  return roles.value.filter(role => !role.is_system_role)
})

const fetchRoles = async () => {
  loading.value = true
  error.value = null
  try {
    const response = await rolesService.getRoles()
    if (response.success) {
      roles.value = response.data
    } else {
      error.value = 'Failed to load roles'
    }
  } catch (err) {
    error.value = err.response?.data?.message || 'Failed to load roles'
  } finally {
    loading.value = false
  }
}

const editRole = (role) => {
  editingRole.value = role
  showCreateModal.value = true
}

const confirmDeleteRole = (role) => {
  deletingRole.value = role
  showDeleteModal.value = true
}

const handleDeleteConfirm = async () => {
  try {
    await rolesService.deleteRole(deletingRole.value.id)
    showDeleteModal.value = false
    deletingRole.value = null
    await fetchRoles()
  } catch (err) {
    error.value = err.response?.data?.message || 'Failed to delete role'
  }
}

const closeModal = () => {
  showCreateModal.value = false
  editingRole.value = null
}

const handleRoleSaved = () => {
  closeModal()
  fetchRoles()
}

onMounted(() => {
  fetchRoles()
})
</script>
