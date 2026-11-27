<template>
  <Teleport to="body">
    <div class="fixed inset-0 z-50 overflow-y-auto">
      <div class="fixed inset-0 bg-black/50 backdrop-blur-sm" @click="$emit('close')"></div>
      <div class="flex min-h-full items-center justify-center p-4">
        <div class="relative bg-white rounded-2xl shadow-xl max-w-4xl w-full p-6 z-10 max-h-[90vh] overflow-y-auto">
          <div class="flex items-center justify-between mb-6">
            <h2 class="text-xl font-bold text-gray-900">
              {{ role ? 'Edit Role' : 'Create New Role' }}
            </h2>
            <button @click="$emit('close')" class="text-gray-400 hover:text-gray-600">
              <svg class="h-6 w-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12" />
              </svg>
            </button>
          </div>

          <form @submit.prevent="handleSubmit" class="space-y-6">
            <!-- Error Alert -->
            <div v-if="error" class="bg-red-50 border border-red-200 text-red-700 px-4 py-3 rounded-lg text-sm">
              {{ error }}
            </div>

            <!-- Role Name -->
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">
                Role Name *
              </label>
              <input
                v-model="form.name"
                type="text"
                required
                placeholder="e.g., Receptionist, Nurse, Lab Technician"
                class="w-full px-4 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent"
                :disabled="role && !role.is_editable"
              />
            </div>

            <!-- Description -->
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">
                Description (Optional)
              </label>
              <textarea
                v-model="form.description"
                rows="2"
                placeholder="Brief description of this role's responsibilities..."
                class="w-full px-4 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent"
              ></textarea>
            </div>

            <!-- Permissions -->
            <div>
              <div class="flex items-center justify-between mb-3">
                <label class="block text-sm font-medium text-gray-700">
                  Permissions * ({{ form.permissions.length }} selected)
                </label>
                
                <!-- Select All / Clear All -->
                <div class="flex gap-2 text-sm">
                  <button
                    type="button"
                    @click="selectAllPermissions"
                    class="text-blue-600 hover:text-blue-700 font-medium"
                  >
                    Select All
                  </button>
                  <span class="text-gray-400">|</span>
                  <button
                    type="button"
                    @click="form.permissions = []"
                    class="text-gray-600 hover:text-gray-700 font-medium"
                  >
                    Clear All
                  </button>
                </div>
              </div>

              <!-- Grouped Permissions -->
              <div v-if="loading" class="flex justify-center py-8">
                <svg class="animate-spin h-6 w-6 text-blue-600" fill="none" viewBox="0 0 24 24">
                  <circle class="opacity-25" cx="12" cy="12" r="10" stroke="currentColor" stroke-width="4"></circle>
                  <path class="opacity-75" fill="currentColor" d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4zm2 5.291A7.962 7.962 0 014 12H0c0 3.042 1.135 5.824 3 7.938l3-2.647z"></path>
                </svg>
              </div>
              <div v-else-if="permissionsData && permissionsData.grouped" class="space-y-4 max-h-[400px] overflow-y-auto border border-gray-200 rounded-lg p-4 bg-gray-50">
                <div v-for="(permissionGroup, category) in permissionsData.grouped" :key="category" class="bg-white rounded-lg p-3">
                  <div class="flex items-center mb-3 pb-2 border-b">
                    <input
                      type="checkbox"
                      :id="`category-${category}`"
                      :checked="isGroupFullySelected(permissionGroup)"
                      @change="toggleGroup(permissionGroup)"
                      class="h-4 w-4 text-blue-600 rounded border-gray-300 focus:ring-blue-500"
                    />
                    <label :for="`category-${category}`" class="ml-2 text-sm font-semibold text-gray-900">
                      {{ category }}
                    </label>
                    <span class="ml-auto text-xs text-gray-500">
                      {{ getSelectedCount(permissionGroup) }} / {{ permissionGroup.length }}
                    </span>
                  </div>
                  <div class="ml-6 space-y-2">
                    <div v-for="permission in permissionGroup" :key="permission.id" class="flex items-center">
                      <input
                        type="checkbox"
                        :id="`perm-${permission.id}`"
                        :value="permission.name"
                        v-model="form.permissions"
                        class="h-4 w-4 text-blue-600 rounded border-gray-300 focus:ring-blue-500"
                      />
                      <label :for="`perm-${permission.id}`" class="ml-2 text-sm text-gray-700">
                        {{ formatPermissionName(permission.name) }}
                      </label>
                    </div>
                  </div>
                </div>
              </div>

              <p v-if="form.permissions.length === 0" class="text-sm text-red-600 mt-2">
                Please select at least one permission
              </p>
            </div>

            <!-- Assigned Users (only when editing) -->
            <div v-if="role && roleUsers.length > 0">
              <div class="flex items-center justify-between mb-3">
                <label class="block text-sm font-medium text-gray-700">
                  Assigned Users ({{ roleUsers.length }})
                </label>
              </div>
              <div class="space-y-2 max-h-[200px] overflow-y-auto border border-gray-200 rounded-lg p-3 bg-gray-50">
                <div
                  v-for="user in roleUsers"
                  :key="user.id"
                  class="flex items-center justify-between p-2 bg-white rounded-lg border border-gray-200"
                >
                  <div>
                    <div class="text-sm font-medium text-gray-900">{{ user.name }}</div>
                    <div class="text-xs text-gray-500">{{ user.email }}</div>
                  </div>
                  <button
                    type="button"
                    @click="removeUserFromRole(user)"
                    :disabled="removingUserId === user.id"
                    class="text-sm text-red-600 hover:text-red-700 font-medium px-2 py-1 rounded hover:bg-red-50 transition-colors disabled:opacity-50"
                  >
                    {{ removingUserId === user.id ? 'Removing...' : 'Remove' }}
                  </button>
                </div>
              </div>
            </div>

            <!-- Actions -->
            <div class="flex justify-end gap-3 pt-4 border-t">
              <button
                type="button"
                @click="$emit('close')"
                class="px-4 py-2 text-gray-700 bg-gray-100 rounded-lg hover:bg-gray-200 transition-colors"
              >
                Cancel
              </button>
              <button
                type="submit"
                :disabled="saving || form.permissions.length === 0"
                class="px-4 py-2 bg-blue-600 text-white rounded-lg hover:bg-blue-700 disabled:opacity-50 disabled:cursor-not-allowed transition-colors flex items-center gap-2"
              >
                <svg v-if="saving" class="animate-spin h-4 w-4" viewBox="0 0 24 24">
                  <circle class="opacity-25" cx="12" cy="12" r="10" stroke="currentColor" stroke-width="4" fill="none"></circle>
                  <path class="opacity-75" fill="currentColor" d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4zm2 5.291A7.962 7.962 0 014 12H0c0 3.042 1.135 5.824 3 7.938l3-2.647z"></path>
                </svg>
                {{ saving ? 'Saving...' : (role ? 'Update Role' : 'Create Role') }}
              </button>
            </div>
          </form>
        </div>
      </div>
    </div>
  </Teleport>
</template>

<script setup>
import { ref, onMounted, computed } from 'vue'
import { roleService } from '@/services/roles'

const props = defineProps({
  role: Object,
  permissions: Object, // Optional: if not provided, will fetch
  tenantId: Number // Optional: for tenant-scoped role creation
})

const emit = defineEmits(['close', 'saved'])

const form = ref({
  name: '',
  description: '',
  permissions: []
})

const saving = ref(false)
const loading = ref(false)
const error = ref(null)
const availablePermissions = ref(null)
const roleUsers = ref([])
const removingUserId = ref(null)

// Use provided permissions or fetch them
const permissionsData = computed(() => {
  return props.permissions || availablePermissions.value
})

onMounted(async () => {
  // Fetch permissions if not provided
  if (!props.permissions) {
    await fetchPermissions()
  }

  if (props.role) {
    form.value = {
      name: props.role.name,
      description: props.role.description || '',
      permissions: (props.role.permissions || []).map(p => typeof p === 'string' ? p : p.name)
    }
    // Fetch users assigned to this role
    await fetchRoleUsers()
  }
})

async function fetchRoleUsers() {
  try {
    const response = await roleService.getUsers({ role: props.role.name })
    roleUsers.value = response.data || []
  } catch (err) {
    console.error('Error fetching role users:', err)
  }
}

async function removeUserFromRole(user) {
  removingUserId.value = user.id
  try {
    await roleService.removeRole(user.id, props.role.id)
    roleUsers.value = roleUsers.value.filter(u => u.id !== user.id)
  } catch (err) {
    error.value = err.response?.data?.message || 'Failed to remove user from role'
  } finally {
    removingUserId.value = null
  }
}

async function fetchPermissions() {
  loading.value = true
  try {
    // Use getAssignablePermissions for Dual RBAC
    // This returns only permissions that the current user can assign
    const response = await roleService.getAssignablePermissions()
    if (response.success) {
      availablePermissions.value = response.data
    }
  } catch (err) {
    error.value = 'Failed to load permissions'
    console.error('Error fetching permissions:', err)
  } finally {
    loading.value = false
  }
}

function formatPermissionName(name) {
  // Handle new naming convention: resource.action.scope
  // e.g., "clinic.view.tenant" -> "Clinic View Tenant"
  // Also handle legacy names with underscores
  return name
    .replace(/\./g, ' ')
    .replace(/_/g, ' ')
    .replace(/\b\w/g, l => l.toUpperCase())
}

function selectAllPermissions() {
  if (!permissionsData.value?.all) return
  form.value.permissions = permissionsData.value.all.map(p => p.name)
}

function isGroupFullySelected(group) {
  return group.every(p => form.value.permissions.includes(p.name))
}

function getSelectedCount(group) {
  return group.filter(p => form.value.permissions.includes(p.name)).length
}

function toggleGroup(group) {
  const isFullySelected = isGroupFullySelected(group)
  const groupPermissions = group.map(p => p.name)
  
  if (isFullySelected) {
    // Remove all from this group
    form.value.permissions = form.value.permissions.filter(p => !groupPermissions.includes(p))
  } else {
    // Add all from this group
    const newPerms = groupPermissions.filter(p => !form.value.permissions.includes(p))
    form.value.permissions.push(...newPerms)
  }
}

async function handleSubmit() {
  if (form.value.permissions.length === 0) {
    error.value = 'Please select at least one permission'
    return
  }

  saving.value = true
  error.value = null
  
  try {
    const payload = { ...form.value }
    // Add tenant_id if provided (for creating tenant-scoped roles)
    if (props.tenantId && !props.role) {
      payload.tenant_id = props.tenantId
    }
    
    if (props.role) {
      await roleService.updateRole(props.role.id, payload)
    } else {
      await roleService.createRole(payload)
    }
    emit('saved')
    emit('close')
  } catch (err) {
    error.value = err.response?.data?.message || 'Failed to save role'
    console.error('Error saving role:', err)
    
    // Show error for 3 seconds
    setTimeout(() => {
      error.value = null
    }, 3000)
  } finally {
    saving.value = false
  }
}
</script>
