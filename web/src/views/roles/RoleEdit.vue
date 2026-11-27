<template>
  <div>
    <!-- Header -->
    <div class="flex items-center justify-between mb-8">
      <div class="flex items-center gap-4">
        <button @click="$router.push('/roles')" class="p-2 text-gray-500 hover:text-gray-700 hover:bg-gray-100 rounded-lg transition-colors">
          <svg class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 19l-7-7 7-7" />
          </svg>
        </button>
        <div>
          <h1 class="text-3xl font-bold text-gray-900">{{ role ? formatRoleName(role.name) : 'Loading...' }}</h1>
          <p class="mt-1 text-sm text-gray-600">Manage permissions for this role</p>
        </div>
      </div>
      <div class="flex items-center gap-3">
        <span v-if="isSystemRole" class="px-3 py-1 text-sm font-medium bg-gray-100 text-gray-600 rounded-full">
          System Role
        </span>
        <button @click="saveChanges" :disabled="saving || !hasChanges" 
                class="inline-flex items-center px-4 py-2 bg-blue-600 text-white text-sm font-medium rounded-lg hover:bg-blue-700 transition-colors disabled:opacity-50 disabled:cursor-not-allowed">
          <svg v-if="saving" class="animate-spin h-4 w-4 mr-2" fill="none" viewBox="0 0 24 24">
            <circle class="opacity-25" cx="12" cy="12" r="10" stroke="currentColor" stroke-width="4"></circle>
            <path class="opacity-75" fill="currentColor" d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4zm2 5.291A7.962 7.962 0 014 12H0c0 3.042 1.135 5.824 3 7.938l3-2.647z"></path>
          </svg>
          {{ saving ? 'Saving...' : 'Save Changes' }}
        </button>
      </div>
    </div>

    <!-- Loading -->
    <div v-if="loading" class="flex items-center justify-center py-12">
      <div class="animate-spin rounded-full h-10 w-10 border-b-2 border-blue-600"></div>
    </div>

    <div v-else class="grid grid-cols-1 lg:grid-cols-3 gap-6">
      <!-- Permissions Panel -->
      <div class="lg:col-span-2">
        <div class="bg-white border border-gray-200 rounded-xl shadow-sm">
          <div class="px-6 py-4 border-b border-gray-200">
            <div class="flex items-center justify-between">
              <h3 class="text-lg font-semibold text-gray-900">Permissions</h3>
              <div class="flex items-center gap-2">
                <button @click="selectAll" class="text-sm text-blue-600 hover:text-blue-700">Select All</button>
                <span class="text-gray-300">|</span>
                <button @click="deselectAll" class="text-sm text-gray-600 hover:text-gray-700">Deselect All</button>
              </div>
            </div>
            <p class="mt-1 text-sm text-gray-500">{{ selectedPermissions.length }} of {{ allPermissions.length }} selected</p>
          </div>

          <!-- Permission Categories -->
          <div class="divide-y divide-gray-100">
            <div v-for="(perms, category) in groupedPermissions" :key="category" class="p-4">
              <div class="flex items-center justify-between mb-3">
                <h4 class="text-sm font-semibold text-gray-700">{{ category }}</h4>
                <button @click="toggleCategory(category)" class="text-xs text-blue-600 hover:text-blue-700">
                  {{ isCategorySelected(category) ? 'Deselect All' : 'Select All' }}
                </button>
              </div>
              <div class="grid grid-cols-1 md:grid-cols-2 gap-2">
                <label v-for="perm in perms" :key="perm.name || perm" 
                       class="flex items-center gap-3 p-2 rounded-lg hover:bg-gray-50 cursor-pointer">
                  <input type="checkbox" :value="perm.name || perm" v-model="selectedPermissions"
                         class="h-4 w-4 text-blue-600 border-gray-300 rounded focus:ring-blue-500">
                  <span class="text-sm text-gray-700">{{ formatPermission(perm.name || perm) }}</span>
                </label>
              </div>
            </div>
          </div>
        </div>
      </div>

      <!-- Info Panel -->
      <div class="space-y-6">
        <!-- Role Info -->
        <div class="bg-white border border-gray-200 rounded-xl shadow-sm p-6">
          <h3 class="text-lg font-semibold text-gray-900 mb-4">Role Information</h3>
          <dl class="space-y-3">
            <div>
              <dt class="text-sm text-gray-500">Role Name</dt>
              <dd class="text-sm font-medium text-gray-900">{{ role?.name }}</dd>
            </div>
            <div>
              <dt class="text-sm text-gray-500">Guard</dt>
              <dd class="text-sm font-medium text-gray-900">{{ role?.guard_name }}</dd>
            </div>
            <div>
              <dt class="text-sm text-gray-500">Created</dt>
              <dd class="text-sm font-medium text-gray-900">{{ formatDate(role?.created_at) }}</dd>
            </div>
          </dl>
        </div>

        <!-- Selected Permissions Summary -->
        <div class="bg-white border border-gray-200 rounded-xl shadow-sm p-6">
          <h3 class="text-lg font-semibold text-gray-900 mb-4">Selected Permissions</h3>
          <div v-if="selectedPermissions.length === 0" class="text-sm text-gray-500">
            No permissions selected
          </div>
          <div v-else class="flex flex-wrap gap-1 max-h-48 overflow-y-auto">
            <span v-for="perm in selectedPermissions" :key="perm"
                  class="inline-flex items-center px-2 py-1 text-xs bg-blue-50 text-blue-700 rounded">
              {{ formatPermission(perm.name || perm) }}
              <button @click="removePermission(perm)" class="ml-1 text-blue-400 hover:text-blue-600">
                <svg class="h-3 w-3" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12" />
                </svg>
              </button>
            </span>
          </div>
        </div>

        <!-- Unsaved Changes Warning -->
        <div v-if="hasChanges" class="bg-yellow-50 border border-yellow-200 rounded-xl p-4">
          <div class="flex items-start gap-3">
            <svg class="h-5 w-5 text-yellow-600 shrink-0 mt-0.5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 9v2m0 4h.01m-6.938 4h13.856c1.54 0 2.502-1.667 1.732-3L13.732 4c-.77-1.333-2.694-1.333-3.464 0L3.34 16c-.77 1.333.192 3 1.732 3z" />
            </svg>
            <div>
              <h4 class="text-sm font-medium text-yellow-800">Unsaved Changes</h4>
              <p class="text-sm text-yellow-700">You have unsaved changes. Click "Save Changes" to apply them.</p>
            </div>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, computed, onMounted } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import { roleService } from '@/services/roles'
import { useToast } from '@/composables/useToast'

const route = useRoute()
const router = useRouter()
const { success, error } = useToast()

const loading = ref(true)
const saving = ref(false)
const role = ref(null)
const allPermissions = ref([])
const groupedPermissions = ref({})
const selectedPermissions = ref([])
const originalPermissions = ref([])

const systemRoles = ['platform_admin', 'branch_manager', 'dermatologist', 'patient']
const isSystemRole = computed(() => role.value && systemRoles.includes(role.value.name))

const hasChanges = computed(() => {
  if (!originalPermissions.value) return false
  const sorted1 = [...selectedPermissions.value].sort()
  const sorted2 = [...originalPermissions.value].sort()
  return JSON.stringify(sorted1) !== JSON.stringify(sorted2)
})

const formatRoleName = (name) => {
  return name?.replace(/_/g, ' ').replace(/\b\w/g, l => l.toUpperCase()) || ''
}

const formatPermission = (perm) => {
  return perm.replace(/_/g, ' ').replace(/\b\w/g, l => l.toUpperCase())
}

const formatDate = (date) => {
  if (!date) return '-'
  return new Date(date).toLocaleDateString('en-US', {
    year: 'numeric',
    month: 'short',
    day: 'numeric'
  })
}

const getPermName = (perm) => typeof perm === 'string' ? perm : perm.name

const isCategorySelected = (category) => {
  const categoryPerms = groupedPermissions.value[category] || []
  return categoryPerms.every(p => selectedPermissions.value.includes(getPermName(p)))
}

const toggleCategory = (category) => {
  const categoryPerms = (groupedPermissions.value[category] || []).map(getPermName)
  if (isCategorySelected(category)) {
    selectedPermissions.value = selectedPermissions.value.filter(p => !categoryPerms.includes(p))
  } else {
    categoryPerms.forEach(p => {
      if (!selectedPermissions.value.includes(p)) {
        selectedPermissions.value.push(p)
      }
    })
  }
}

const selectAll = () => {
  selectedPermissions.value = allPermissions.value.map(getPermName)
}

const deselectAll = () => {
  selectedPermissions.value = []
}

const removePermission = (perm) => {
  selectedPermissions.value = selectedPermissions.value.filter(p => p !== perm)
}

const fetchRole = async () => {
  try {
    const response = await roleService.getRole(route.params.id)
    if (response.success) {
      role.value = response.data
      selectedPermissions.value = [...response.data.permissions]
      originalPermissions.value = [...response.data.permissions]
    }
  } catch (err) {
    error(err.friendlyMessage || 'Failed to load role')
    router.push('/roles')
  }
}

const fetchPermissions = async () => {
  try {
    const response = await roleService.getPermissions()
    if (response.success) {
      allPermissions.value = response.data.all
      groupedPermissions.value = response.data.grouped
    }
  } catch (err) {
    error(err.friendlyMessage || 'Failed to load permissions')
  }
}

const saveChanges = async () => {
  saving.value = true
  try {
    const response = await roleService.updateRole(route.params.id, {
      permissions: selectedPermissions.value
    })
    if (response.success) {
      success('Role updated successfully')
      originalPermissions.value = [...selectedPermissions.value]
    }
  } catch (err) {
    error(err.response?.data?.message || 'Failed to update role')
  } finally {
    saving.value = false
  }
}

onMounted(async () => {
  loading.value = true
  await Promise.all([fetchRole(), fetchPermissions()])
  loading.value = false
})
</script>
