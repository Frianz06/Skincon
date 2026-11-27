<template>
  <div>
    <!-- Header -->
    <div class="flex items-center justify-between mb-8">
      <div>
        <h1 class="text-3xl font-bold text-gray-900">Roles & Permissions</h1>
        <p class="mt-2 text-sm text-gray-600">Manage user roles and their permissions</p>
      </div>
      <button @click="showCreateModal = true" class="inline-flex items-center px-4 py-2 bg-blue-600 text-white text-sm font-medium rounded-lg hover:bg-blue-700 transition-colors">
        <svg class="h-5 w-5 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 4v16m8-8H4" />
        </svg>
        Create Role
      </button>
    </div>

    <!-- Loading -->
    <div v-if="loading" class="flex items-center justify-center py-12">
      <div class="animate-spin rounded-full h-10 w-10 border-b-2 border-blue-600"></div>
    </div>

    <!-- Roles Grid -->
    <div v-else class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6">
      <div v-for="role in roles" :key="role.id" 
           class="bg-white border border-gray-200 rounded-xl shadow-sm hover:shadow-md transition-shadow">
        <div class="p-6">
          <div class="flex items-center justify-between mb-4">
            <div class="flex items-center gap-3">
              <div :class="getRoleColor(role.name)" class="h-10 w-10 rounded-lg flex items-center justify-center">
                <svg class="h-5 w-5 text-white" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 4.354a4 4 0 110 5.292M15 21H3v-1a6 6 0 0112 0v1zm0 0h6v-1a6 6 0 00-9-5.197M13 7a4 4 0 11-8 0 4 4 0 018 0z" />
                </svg>
              </div>
              <div>
                <h3 class="text-lg font-semibold text-gray-900">{{ formatRoleName(role.name) }}</h3>
                <p class="text-xs text-gray-500">{{ role.users_count }} user{{ role.users_count !== 1 ? 's' : '' }}</p>
              </div>
            </div>
            <span v-if="isSystemRole(role.name)" class="px-2 py-1 text-xs font-medium bg-gray-100 text-gray-600 rounded-full">
              System
            </span>
          </div>

          <div class="mb-4">
            <p class="text-sm text-gray-600">
              <span class="font-medium">{{ role.permissions_count }}</span> permissions assigned
            </p>
          </div>

          <!-- Permission Preview -->
          <div class="flex flex-wrap gap-1 mb-4 max-h-20 overflow-hidden">
            <span v-for="perm in role.permissions.slice(0, 6)" :key="perm"
                  class="px-2 py-0.5 text-xs bg-blue-50 text-blue-700 rounded">
              {{ formatPermission(perm) }}
            </span>
            <span v-if="role.permissions.length > 6" class="px-2 py-0.5 text-xs bg-gray-100 text-gray-600 rounded">
              +{{ role.permissions.length - 6 }} more
            </span>
          </div>

          <!-- Actions -->
          <div class="flex gap-2 pt-4 border-t border-gray-100">
            <button @click="editRole(role)" class="flex-1 px-3 py-2 text-sm font-medium text-blue-600 bg-blue-50 rounded-lg hover:bg-blue-100 transition-colors">
              Edit Permissions
            </button>
            <button v-if="!isSystemRole(role.name)" @click="confirmDelete(role)" class="px-3 py-2 text-sm font-medium text-red-600 bg-red-50 rounded-lg hover:bg-red-100 transition-colors">
              <svg class="h-4 w-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 7l-.867 12.142A2 2 0 0116.138 21H7.862a2 2 0 01-1.995-1.858L5 7m5 4v6m4-6v6m1-10V4a1 1 0 00-1-1h-4a1 1 0 00-1 1v3M4 7h16" />
              </svg>
            </button>
          </div>
        </div>
      </div>
    </div>

    <!-- Create Role Modal -->
    <div v-if="showCreateModal" class="fixed inset-0 z-50 overflow-y-auto">
      <div class="flex items-center justify-center min-h-screen px-4">
        <div class="fixed inset-0 bg-black/50" @click="showCreateModal = false"></div>
        <div class="relative bg-white rounded-xl shadow-xl max-w-md w-full p-6">
          <h3 class="text-lg font-semibold text-gray-900 mb-4">Create New Role</h3>
          <form @submit.prevent="createRole">
            <div class="mb-4">
              <label class="block text-sm font-medium text-gray-700 mb-1">Role Name</label>
              <input v-model="newRole.name" type="text" required
                     class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
                     placeholder="e.g., staff, receptionist">
              <p class="mt-1 text-xs text-gray-500">Use lowercase with underscores (e.g., clinic_staff)</p>
            </div>
            <div class="flex justify-end gap-3">
              <button type="button" @click="showCreateModal = false" class="px-4 py-2 text-sm font-medium text-gray-700 bg-gray-100 rounded-lg hover:bg-gray-200">
                Cancel
              </button>
              <button type="submit" :disabled="creating" class="px-4 py-2 text-sm font-medium text-white bg-blue-600 rounded-lg hover:bg-blue-700 disabled:opacity-50">
                {{ creating ? 'Creating...' : 'Create Role' }}
              </button>
            </div>
          </form>
        </div>
      </div>
    </div>

    <!-- Delete Confirmation Modal -->
    <div v-if="roleToDelete" class="fixed inset-0 z-50 overflow-y-auto">
      <div class="flex items-center justify-center min-h-screen px-4">
        <div class="fixed inset-0 bg-black/50" @click="roleToDelete = null"></div>
        <div class="relative bg-white rounded-xl shadow-xl max-w-md w-full p-6">
          <div class="flex items-center gap-4 mb-4">
            <div class="h-12 w-12 bg-red-100 rounded-full flex items-center justify-center">
              <svg class="h-6 w-6 text-red-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 9v2m0 4h.01m-6.938 4h13.856c1.54 0 2.502-1.667 1.732-3L13.732 4c-.77-1.333-2.694-1.333-3.464 0L3.34 16c-.77 1.333.192 3 1.732 3z" />
              </svg>
            </div>
            <div>
              <h3 class="text-lg font-semibold text-gray-900">Delete Role</h3>
              <p class="text-sm text-gray-600">Are you sure you want to delete "{{ formatRoleName(roleToDelete.name) }}"?</p>
            </div>
          </div>
          <div class="flex justify-end gap-3">
            <button @click="roleToDelete = null" class="px-4 py-2 text-sm font-medium text-gray-700 bg-gray-100 rounded-lg hover:bg-gray-200">
              Cancel
            </button>
            <button @click="deleteRole" :disabled="deleting" class="px-4 py-2 text-sm font-medium text-white bg-red-600 rounded-lg hover:bg-red-700 disabled:opacity-50">
              {{ deleting ? 'Deleting...' : 'Delete' }}
            </button>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import { useRouter } from 'vue-router'
import { roleService } from '@/services/roles'
import { useToast } from '@/composables/useToast'

const router = useRouter()
const { success, error } = useToast()

const loading = ref(true)
const roles = ref([])
const showCreateModal = ref(false)
const newRole = ref({ name: '' })
const creating = ref(false)
const roleToDelete = ref(null)
const deleting = ref(false)

const systemRoles = ['platform_admin', 'branch_manager', 'dermatologist', 'patient']

const isSystemRole = (name) => systemRoles.includes(name)

const getRoleColor = (name) => {
  const colors = {
    super_admin: 'bg-purple-600',
    platform_admin: 'bg-purple-600',
    clinic_admin: 'bg-blue-600',
    branch_manager: 'bg-blue-600',
    owner: 'bg-indigo-600',
    dermatologist: 'bg-green-600',
    staff: 'bg-teal-600',
    patient: 'bg-orange-500',
  }
  return colors[name] || 'bg-gray-600'
}

const formatRoleName = (name) => {
  return name.replace(/_/g, ' ').replace(/\b\w/g, l => l.toUpperCase())
}

const formatPermission = (perm) => {
  return perm.replace(/_/g, ' ').slice(0, 20) + (perm.length > 20 ? '...' : '')
}

const fetchRoles = async () => {
  loading.value = true
  try {
    const response = await roleService.getRoles()
    if (response.success) {
      roles.value = response.data
    }
  } catch (err) {
    error(err.friendlyMessage || 'Failed to load roles')
  } finally {
    loading.value = false
  }
}

const createRole = async () => {
  creating.value = true
  try {
    const response = await roleService.createRole(newRole.value)
    if (response.success) {
      success('Role created successfully')
      showCreateModal.value = false
      newRole.value = { name: '' }
      fetchRoles()
    }
  } catch (err) {
    error(err.response?.data?.message || 'Failed to create role')
  } finally {
    creating.value = false
  }
}

const editRole = (role) => {
  router.push(`/roles/${role.id}`)
}

const confirmDelete = (role) => {
  roleToDelete.value = role
}

const deleteRole = async () => {
  deleting.value = true
  try {
    const response = await roleService.deleteRole(roleToDelete.value.id)
    if (response.success) {
      success('Role deleted successfully')
      roleToDelete.value = null
      fetchRoles()
    }
  } catch (err) {
    error(err.response?.data?.message || 'Failed to delete role')
  } finally {
    deleting.value = false
  }
}

onMounted(() => {
  fetchRoles()
})
</script>
