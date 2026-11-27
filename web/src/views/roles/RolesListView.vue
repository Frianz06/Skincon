<template>
  <div class="p-6">
    <div class="flex justify-between items-center mb-6">
      <div>
        <h1 class="text-2xl font-bold text-gray-900">Roles & Permissions</h1>
        <p class="text-sm text-gray-600 mt-1">Manage user roles and their permissions</p>
      </div>
      <div class="flex gap-3">
        <button
          v-if="canCreate"
          @click="showAssignModal = true"
          class="bg-green-600 text-white px-4 py-2 rounded-lg hover:bg-green-700 flex items-center gap-2 transition-colors"
        >
          <svg class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M18 9v3m0 0v3m0-3h3m-3 0h-3m-2-5a4 4 0 11-8 0 4 4 0 018 0zM3 20a6 6 0 0112 0v1H3v-1z" />
          </svg>
          Assign Role
        </button>
        <button
          v-if="canCreate"
          @click="showCreateModal = true"
          class="bg-blue-600 text-white px-4 py-2 rounded-lg hover:bg-blue-700 flex items-center gap-2 transition-colors"
        >
          <svg class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 4v16m8-8H4" />
          </svg>
          Create Role
        </button>
      </div>
    </div>

    <!-- Loading State -->
    <div v-if="loading" class="flex justify-center py-12">
      <div class="animate-spin h-8 w-8 border-4 border-blue-500 rounded-full border-t-transparent"></div>
    </div>

    <!-- Error State -->
    <div v-else-if="error" class="bg-red-50 text-red-600 p-4 rounded-lg mb-6">
      {{ error }}
      <button @click="fetchData" class="underline ml-2 hover:text-red-700">Retry</button>
    </div>

    <!-- Roles Grid -->
    <div v-else class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6">
      <div
        v-for="role in roles"
        :key="role.id"
        class="bg-white border border-gray-200 rounded-xl p-6 hover:shadow-lg transition-shadow"
      >
        <div class="flex items-start justify-between mb-4">
          <div class="flex-1">
            <div class="flex items-center gap-2 mb-1">
              <h3 class="text-lg font-semibold text-gray-900">{{ role.name }}</h3>
              <span
                v-if="role.is_system_role"
                class="text-xs bg-gray-100 text-gray-600 px-2 py-0.5 rounded-full"
              >
                System
              </span>
              <span
                v-else
                class="text-xs bg-blue-100 text-blue-600 px-2 py-0.5 rounded-full"
              >
                Custom
              </span>
            </div>
            <p v-if="role.description" class="text-sm text-gray-600">{{ role.description }}</p>
            <p v-else-if="role.is_system_role" class="text-sm text-gray-500 italic">
              Built-in system role
            </p>
          </div>
        </div>

        <div class="space-y-3 mb-4">
          <div class="flex items-center text-sm text-gray-600">
            <svg class="h-4 w-4 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 15v2m-6 4h12a2 2 0 002-2v-6a2 2 0 00-2-2H6a2 2 0 00-2 2v6a2 2 0 002 2zm10-10V7a4 4 0 00-8 0v4h8z" />
            </svg>
            {{ role.permissions_count }} permissions
          </div>
          <div class="flex items-center text-sm text-gray-600">
            <svg class="h-4 w-4 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 4.354a4 4 0 110 5.292M15 21H3v-1a6 6 0 0112 0v1zm0 0h6v-1a6 6 0 00-9-5.197M13 7a4 4 0 11-8 0 4 4 0 018 0z" />
            </svg>
            {{ role.users_count }} users
          </div>
        </div>

        <div class="flex gap-2">
          <button
            v-if="role.is_editable"
            @click="editRole(role)"
            class="flex-1 bg-gray-100 text-gray-700 px-3 py-2 rounded-lg hover:bg-gray-200 text-sm font-medium transition-colors"
          >
            Edit
          </button>
          <button
            v-if="role.is_deletable"
            @click="confirmDelete(role)"
            class="flex-1 bg-red-50 text-red-600 px-3 py-2 rounded-lg hover:bg-red-100 text-sm font-medium transition-colors"
          >
            Delete
          </button>
          <button
            v-if="!role.is_editable && !role.is_deletable"
            disabled
            class="flex-1 bg-gray-50 text-gray-400 px-3 py-2 rounded-lg text-sm font-medium cursor-not-allowed"
          >
            System Role
          </button>
        </div>
      </div>
    </div>

    <!-- Empty State -->
    <div v-if="!loading && !error && roles.length === 0" class="text-center py-12">
      <svg class="mx-auto h-12 w-12 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 15v2m-6 4h12a2 2 0 002-2v-6a2 2 0 00-2-2H6a2 2 0 00-2 2v6a2 2 0 002 2zm10-10V7a4 4 0 00-8 0v4h8z" />
      </svg>
      <h3 class="mt-2 text-sm font-medium text-gray-900">No roles</h3>
      <p class="mt-1 text-sm text-gray-500">Get started by creating a new role.</p>
    </div>

    <!-- Create/Edit Role Modal -->
    <RoleFormModal
      v-if="showCreateModal || showEditModal"
      :role="selectedRole"
      :permissions="permissions"
      @close="closeModal"
      @saved="handleSave"
    />

    <!-- Delete Confirmation Modal -->
    <DeleteConfirmModal
      v-if="showDeleteModal"
      :role="roleToDelete"
      @close="showDeleteModal = false"
      @confirm="handleDelete"
    />

    <!-- Assign Role Modal -->
    <AssignRoleModal
      v-if="showAssignModal"
      @close="showAssignModal = false"
      @assigned="handleAssigned"
    />
  </div>
</template>

<script setup>
import { ref, computed, onMounted } from 'vue'
import { useAuthStore } from '@/stores/auth'
import { roleService } from '@/services/roles'
import RoleFormModal from '@/components/roles/RoleFormModal.vue'
import DeleteConfirmModal from '@/components/roles/DeleteConfirmModal.vue'
import AssignRoleModal from '@/components/roles/AssignRoleModal.vue'

const auth = useAuthStore()

const roles = ref([])
const permissions = ref({ grouped: {}, all: [] })
const loading = ref(true)
const error = ref(null)

const showCreateModal = ref(false)
const showEditModal = ref(false)
const showDeleteModal = ref(false)
const showAssignModal = ref(false)
const selectedRole = ref(null)
const roleToDelete = ref(null)

const canCreate = computed(() => {
  return auth.bypassesRbac || auth.hasAnyRole(['owner', 'branch_manager'])
})

async function fetchRoles() {
  try {
    const response = await roleService.getRoles()
    roles.value = response.data
  } catch (err) {
    error.value = err.response?.data?.message || 'Failed to load roles'
    console.error('Error fetching roles:', err)
  }
}

async function fetchPermissions() {
  try {
    const response = await roleService.getPermissions()
    permissions.value = response.data
  } catch (err) {
    console.error('Error fetching permissions:', err)
  }
}

async function fetchData() {
  loading.value = true
  error.value = null
  await Promise.all([fetchRoles(), fetchPermissions()])
  loading.value = false
}

function editRole(role) {
  selectedRole.value = role
  showEditModal.value = true
}

function confirmDelete(role) {
  roleToDelete.value = role
  showDeleteModal.value = true
}

function closeModal() {
  showCreateModal.value = false
  showEditModal.value = false
  selectedRole.value = null
}

async function handleSave() {
  closeModal()
  await fetchRoles()
}

async function handleDelete() {
  try {
    await roleService.deleteRole(roleToDelete.value.id)
    showDeleteModal.value = false
    roleToDelete.value = null
    await fetchRoles()
  } catch (err) {
    error.value = err.response?.data?.message || 'Failed to delete role'
  }
}

async function handleAssigned() {
  // Refresh roles to update user counts
  await fetchRoles()
}

onMounted(fetchData)
</script>
