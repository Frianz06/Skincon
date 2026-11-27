<template>
  <Teleport to="body">
    <div class="fixed inset-0 z-50 overflow-y-auto">
      <div class="fixed inset-0 bg-black/50 backdrop-blur-sm" @click="$emit('close')"></div>
      <div class="flex min-h-full items-center justify-center p-4">
        <div class="relative bg-white rounded-2xl shadow-xl max-w-2xl w-full p-6 z-10 max-h-[90vh] overflow-y-auto">
          <div class="flex items-center justify-between mb-6">
            <h2 class="text-xl font-bold text-gray-900">Audit Log Details</h2>
            <button @click="$emit('close')" class="text-gray-400 hover:text-gray-600">
              <svg class="h-6 w-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12" />
              </svg>
            </button>
          </div>

          <!-- Log Overview -->
          <div class="space-y-4">
            <!-- Action Badge -->
            <div class="flex items-center gap-3">
              <span :class="actionBadgeClass(log.action)">
                {{ formatAction(log.action) }}
              </span>
              <span class="text-sm text-gray-500">
                {{ formatCategory(log.action_category) }}
              </span>
            </div>

            <!-- User Info -->
            <div class="bg-gray-50 rounded-lg p-4">
              <h3 class="text-sm font-semibold text-gray-700 mb-2">User</h3>
              <div class="flex items-center gap-3">
                <div class="h-10 w-10 bg-blue-100 rounded-full flex items-center justify-center">
                  <span class="text-blue-600 font-semibold">
                    {{ (log.user_name || 'S')[0].toUpperCase() }}
                  </span>
                </div>
                <div>
                  <div class="font-medium text-gray-900">{{ log.user_name || 'System' }}</div>
                  <div class="text-sm text-gray-500">{{ log.user_email || 'Automated action' }}</div>
                </div>
              </div>
            </div>

            <!-- Entity Info -->
            <div v-if="log.auditable_name" class="bg-gray-50 rounded-lg p-4">
              <h3 class="text-sm font-semibold text-gray-700 mb-2">Affected Entity</h3>
              <div class="text-gray-900">{{ log.auditable_name }}</div>
              <div class="text-sm text-gray-500">{{ formatEntityType(log.auditable_type) }} #{{ log.auditable_id }}</div>
            </div>

            <!-- Description -->
            <div v-if="log.description" class="bg-gray-50 rounded-lg p-4">
              <h3 class="text-sm font-semibold text-gray-700 mb-2">Description</h3>
              <div class="text-gray-900">{{ log.description }}</div>
            </div>

            <!-- Changes -->
            <div v-if="hasChanges" class="bg-gray-50 rounded-lg p-4">
              <h3 class="text-sm font-semibold text-gray-700 mb-3">Changes</h3>
              <div class="grid grid-cols-2 gap-4">
                <!-- Old Values -->
                <div v-if="log.old_values">
                  <h4 class="text-xs font-medium text-red-600 mb-2">Before</h4>
                  <div class="bg-red-50 rounded p-3 text-sm font-mono overflow-x-auto">
                    <pre class="text-red-800 whitespace-pre-wrap">{{ formatJson(log.old_values) }}</pre>
                  </div>
                </div>
                <!-- New Values -->
                <div v-if="log.new_values">
                  <h4 class="text-xs font-medium text-green-600 mb-2">After</h4>
                  <div class="bg-green-50 rounded p-3 text-sm font-mono overflow-x-auto">
                    <pre class="text-green-800 whitespace-pre-wrap">{{ formatJson(log.new_values) }}</pre>
                  </div>
                </div>
              </div>
            </div>

            <!-- Request Details -->
            <div class="bg-gray-50 rounded-lg p-4">
              <h3 class="text-sm font-semibold text-gray-700 mb-3">Request Details</h3>
              <div class="grid grid-cols-2 gap-4 text-sm">
                <div>
                  <span class="text-gray-500">IP Address:</span>
                  <span class="ml-2 font-mono text-gray-900">{{ log.ip_address || 'N/A' }}</span>
                </div>
                <div>
                  <span class="text-gray-500">Method:</span>
                  <span class="ml-2 text-gray-900">{{ log.method || 'N/A' }}</span>
                </div>
                <div class="col-span-2">
                  <span class="text-gray-500">URL:</span>
                  <span class="ml-2 font-mono text-xs text-gray-900 break-all">{{ log.url || 'N/A' }}</span>
                </div>
                <div class="col-span-2">
                  <span class="text-gray-500">Timestamp:</span>
                  <span class="ml-2 text-gray-900">{{ formatFullDateTime(log.created_at) }}</span>
                </div>
              </div>
            </div>

            <!-- User Agent -->
            <div v-if="log.user_agent" class="bg-gray-50 rounded-lg p-4">
              <h3 class="text-sm font-semibold text-gray-700 mb-2">User Agent</h3>
              <div class="text-xs text-gray-600 font-mono break-all">{{ log.user_agent }}</div>
            </div>

            <!-- Metadata -->
            <div v-if="log.metadata && Object.keys(log.metadata).length > 0" class="bg-gray-50 rounded-lg p-4">
              <h3 class="text-sm font-semibold text-gray-700 mb-2">Additional Metadata</h3>
              <div class="text-sm font-mono overflow-x-auto">
                <pre class="text-gray-800 whitespace-pre-wrap">{{ formatJson(log.metadata) }}</pre>
              </div>
            </div>
          </div>

          <!-- Close Button -->
          <div class="mt-6 flex justify-end">
            <button
              @click="$emit('close')"
              class="px-4 py-2 text-gray-700 bg-gray-100 rounded-lg hover:bg-gray-200 transition-colors"
            >
              Close
            </button>
          </div>
        </div>
      </div>
    </div>
  </Teleport>
</template>

<script setup>
import { computed } from 'vue'

const props = defineProps({
  log: {
    type: Object,
    required: true
  }
})

defineEmits(['close'])

const hasChanges = computed(() => {
  return props.log.old_values || props.log.new_values
})

function formatAction(action) {
  if (!action) return '-'
  return action.replace(/_/g, ' ').replace(/\b\w/g, l => l.toUpperCase())
}

function formatCategory(category) {
  if (!category) return '-'
  return category.replace(/_/g, ' ').replace(/\b\w/g, l => l.toUpperCase())
}

function formatEntityType(type) {
  if (!type) return 'Unknown'
  // Extract class name from full namespace
  return type.split('\\').pop()
}

function formatFullDateTime(dateString) {
  if (!dateString) return '-'
  const date = new Date(dateString)
  return date.toLocaleString('en-US', {
    weekday: 'long',
    year: 'numeric',
    month: 'long',
    day: 'numeric',
    hour: '2-digit',
    minute: '2-digit',
    second: '2-digit',
    timeZoneName: 'short'
  })
}

function formatJson(obj) {
  if (!obj) return ''
  try {
    return JSON.stringify(obj, null, 2)
  } catch {
    return String(obj)
  }
}

function actionBadgeClass(action) {
  const baseClasses = 'inline-flex px-3 py-1 text-sm font-medium rounded-full'
  
  switch (action) {
    case 'created':
      return `${baseClasses} bg-green-100 text-green-800`
    case 'updated':
      return `${baseClasses} bg-blue-100 text-blue-800`
    case 'deleted':
      return `${baseClasses} bg-red-100 text-red-800`
    case 'login':
      return `${baseClasses} bg-purple-100 text-purple-800`
    case 'logout':
      return `${baseClasses} bg-gray-100 text-gray-800`
    case 'login_failed':
      return `${baseClasses} bg-yellow-100 text-yellow-800`
    case 'approved':
      return `${baseClasses} bg-green-100 text-green-800`
    case 'rejected':
      return `${baseClasses} bg-red-100 text-red-800`
    default:
      return `${baseClasses} bg-gray-100 text-gray-800`
  }
}
</script>
