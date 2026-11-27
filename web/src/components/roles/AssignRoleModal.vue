<template>
  <Teleport to="body">
    <div class="fixed inset-0 z-50 overflow-y-auto">
      <div class="fixed inset-0 bg-black/50 backdrop-blur-sm" @click="$emit('close')"></div>
      <div class="flex min-h-full items-center justify-center p-4">
        <div class="relative bg-white rounded-2xl shadow-xl max-w-lg w-full p-6 z-10">
          <div class="flex items-center justify-between mb-6">
            <h2 class="text-xl font-bold text-gray-900">Assign Role to User</h2>
            <button @click="$emit('close')" class="text-gray-400 hover:text-gray-600">
              <svg class="h-6 w-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12" />
              </svg>
            </button>
          </div>

          <!-- Error Alert -->
          <div v-if="error" class="mb-4 bg-red-50 border border-red-200 text-red-700 px-4 py-3 rounded-lg">
            {{ error }}
          </div>

          <!-- Success Alert -->
          <div v-if="success" class="mb-4 bg-green-50 border border-green-200 text-green-700 px-4 py-3 rounded-lg">
            {{ success }}
          </div>

          <form @submit.prevent="handleSubmit" class="space-y-5">
            <!-- User Selection -->
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">
                Select User *
              </label>
              <div class="relative">
                <input
                  v-model="searchQuery"
                  type="text"
                  placeholder="Search users by name or email..."
                  class="w-full px-4 py-2.5 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent"
                  @focus="showDropdown = true"
                  @input="searchUsers"
                />
                <!-- Loading indicator -->
                <div v-if="loadingUsers" class="absolute right-3 top-3">
                  <svg class="animate-spin h-5 w-5 text-gray-400" fill="none" viewBox="0 0 24 24">
                    <circle class="opacity-25" cx="12" cy="12" r="10" stroke="currentColor" stroke-width="4"></circle>
                    <path class="opacity-75" fill="currentColor" d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4zm2 5.291A7.962 7.962 0 014 12H0c0 3.042 1.135 5.824 3 7.938l3-2.647z"></path>
                  </svg>
                </div>
                <!-- User Dropdown -->
                <div
                  v-if="showDropdown && filteredUsers.length > 0"
                  class="absolute w-full mt-1 bg-white border border-gray-200 rounded-lg shadow-lg max-h-48 overflow-y-auto z-20"
                >
                  <button
                    v-for="user in filteredUsers"
                    :key="user.id"
                    type="button"
                    @click="selectUser(user)"
                    class="w-full px-4 py-3 text-left hover:bg-gray-50 border-b border-gray-100 last:border-b-0"
                  >
                    <div class="font-medium text-gray-900">{{ user.name }}</div>
                    <div class="text-sm text-gray-500">{{ user.email }}</div>
                    <div v-if="user.roles?.length" class="mt-1 flex flex-wrap gap-1">
                      <span
                        v-for="role in user.roles"
                        :key="role"
                        class="text-xs bg-gray-100 text-gray-600 px-2 py-0.5 rounded-full"
                      >
                        {{ role }}
                      </span>
                    </div>
                  </button>
                </div>
                <!-- No Results -->
                <div
                  v-if="showDropdown && searchQuery && filteredUsers.length === 0 && !loadingUsers"
                  class="absolute w-full mt-1 bg-white border border-gray-200 rounded-lg shadow-lg p-4 text-center text-gray-500"
                >
                  No users found
                </div>
              </div>
              <!-- Selected User Display -->
              <div v-if="selectedUser" class="mt-3 p-3 bg-blue-50 rounded-lg flex items-center justify-between">
                <div>
                  <div class="font-medium text-gray-900">{{ selectedUser.name }}</div>
                  <div class="text-sm text-gray-600">{{ selectedUser.email }}</div>
                </div>
                <button
                  type="button"
                  @click="clearSelection"
                  class="text-gray-400 hover:text-gray-600"
                >
                  <svg class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12" />
                  </svg>
                </button>
              </div>
            </div>

            <!-- Role Selection -->
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">
                Select Role *
              </label>
              <div v-if="loadingRoles" class="flex justify-center py-4">
                <svg class="animate-spin h-6 w-6 text-blue-600" fill="none" viewBox="0 0 24 24">
                  <circle class="opacity-25" cx="12" cy="12" r="10" stroke="currentColor" stroke-width="4"></circle>
                  <path class="opacity-75" fill="currentColor" d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4zm2 5.291A7.962 7.962 0 014 12H0c0 3.042 1.135 5.824 3 7.938l3-2.647z"></path>
                </svg>
              </div>
              <div v-else class="space-y-2 max-h-48 overflow-y-auto border border-gray-200 rounded-lg p-3 bg-gray-50">
                <label
                  v-for="role in availableRoles"
                  :key="role.id"
                  class="flex items-center p-2 bg-white rounded-lg border border-gray-200 cursor-pointer hover:border-blue-500 transition-colors"
                  :class="{ 'border-blue-500 ring-1 ring-blue-500': selectedRoleId === role.id }"
                >
                  <input
                    type="radio"
                    :value="role.id"
                    v-model="selectedRoleId"
                    class="h-4 w-4 text-blue-600 focus:ring-blue-500"
                  />
                  <div class="ml-3 flex-1">
                    <div class="flex items-center gap-2">
                      <span class="font-medium text-gray-900">{{ role.name }}</span>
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
                    <div class="text-xs text-gray-500">
                      {{ role.permissions_count }} permissions
                    </div>
                  </div>
                </label>
              </div>
            </div>

            <!-- Current Roles Info -->
            <div v-if="selectedUser && selectedUser.roles?.length" class="bg-yellow-50 border border-yellow-200 rounded-lg p-3">
              <div class="text-sm text-yellow-800">
                <strong>Note:</strong> {{ selectedUser.name }} already has these roles:
                <span class="font-medium">{{ selectedUser.roles.join(', ') }}</span>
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
                :disabled="saving || !selectedUser || !selectedRoleId"
                class="px-4 py-2 bg-blue-600 text-white rounded-lg hover:bg-blue-700 disabled:opacity-50 disabled:cursor-not-allowed transition-colors flex items-center gap-2"
              >
                <svg v-if="saving" class="animate-spin h-4 w-4" viewBox="0 0 24 24">
                  <circle class="opacity-25" cx="12" cy="12" r="10" stroke="currentColor" stroke-width="4" fill="none"></circle>
                  <path class="opacity-75" fill="currentColor" d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4zm2 5.291A7.962 7.962 0 014 12H0c0 3.042 1.135 5.824 3 7.938l3-2.647z"></path>
                </svg>
                {{ saving ? 'Assigning...' : 'Assign Role' }}
              </button>
            </div>
          </form>
        </div>
      </div>
    </div>
  </Teleport>
</template>

<script setup>
import { ref, onMounted, computed, onUnmounted } from 'vue'
import { roleService } from '@/services/roles'

const props = defineProps({
  preselectedUser: {
    type: Object,
    default: null
  },
  preselectedRole: {
    type: Object,
    default: null
  }
})

const emit = defineEmits(['close', 'assigned'])

const searchQuery = ref('')
const showDropdown = ref(false)
const loadingUsers = ref(false)
const loadingRoles = ref(false)
const saving = ref(false)
const error = ref(null)
const success = ref(null)

const users = ref([])
const selectedUser = ref(null)
const selectedRoleId = ref(null)
const availableRoles = ref([])

const filteredUsers = computed(() => {
  if (!searchQuery.value) return users.value.slice(0, 10)
  const query = searchQuery.value.toLowerCase()
  return users.value.filter(
    user => user.name.toLowerCase().includes(query) || user.email.toLowerCase().includes(query)
  ).slice(0, 10)
})

async function fetchUsers() {
  loadingUsers.value = true
  try {
    const response = await roleService.getUsers({ per_page: 100 })
    users.value = response.data || []
  } catch (err) {
    console.error('Error fetching users:', err)
    error.value = 'Failed to load users'
  } finally {
    loadingUsers.value = false
  }
}

async function fetchRoles() {
  loadingRoles.value = true
  try {
    const response = await roleService.getRoles()
    // Filter to only show assignable roles (not platform_admin for non-admins)
    availableRoles.value = response.data?.filter(role => {
      // Don't show platform_admin role for assignment
      if (role.name === 'platform_admin' || role.name === 'super_admin') return false
      return true
    }) || []
  } catch (err) {
    console.error('Error fetching roles:', err)
    error.value = 'Failed to load roles'
  } finally {
    loadingRoles.value = false
  }
}

function searchUsers() {
  showDropdown.value = true
}

function selectUser(user) {
  selectedUser.value = user
  searchQuery.value = user.name
  showDropdown.value = false
}

function clearSelection() {
  selectedUser.value = null
  searchQuery.value = ''
}

async function handleSubmit() {
  if (!selectedUser.value || !selectedRoleId.value) return

  saving.value = true
  error.value = null
  success.value = null

  try {
    await roleService.assignRole(selectedUser.value.id, selectedRoleId.value)
    success.value = 'Role assigned successfully!'
    
    // Update the user's roles locally
    const assignedRole = availableRoles.value.find(r => r.id === selectedRoleId.value)
    if (assignedRole && selectedUser.value.roles) {
      if (!selectedUser.value.roles.includes(assignedRole.name)) {
        selectedUser.value.roles.push(assignedRole.name)
      }
    }

    emit('assigned')
    
    // Close after a short delay to show success
    setTimeout(() => {
      emit('close')
    }, 1500)
  } catch (err) {
    error.value = err.response?.data?.message || 'Failed to assign role'
    console.error('Error assigning role:', err)
  } finally {
    saving.value = false
  }
}

// Close dropdown when clicking outside
function handleClickOutside(event) {
  if (!event.target.closest('.relative')) {
    showDropdown.value = false
  }
}

onMounted(async () => {
  document.addEventListener('click', handleClickOutside)
  await Promise.all([fetchUsers(), fetchRoles()])
  
  // Handle preselected values
  if (props.preselectedUser) {
    selectedUser.value = props.preselectedUser
    searchQuery.value = props.preselectedUser.name
    showDropdown.value = false
  }
  if (props.preselectedRole) {
    selectedRoleId.value = props.preselectedRole.id
  }
})

onUnmounted(() => {
  document.removeEventListener('click', handleClickOutside)
})
</script>
