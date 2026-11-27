<template>
  <div>
    <!-- Header -->
    <div class="flex items-center justify-between mb-6">
      <div>
        <h1 class="text-2xl font-bold text-gray-900">Support</h1>
        <p class="text-sm text-gray-500 mt-1">Get help from clinic support staff</p>
      </div>
      <button @click="showCreateModal = true" class="px-4 py-2.5 bg-blue-600 text-white text-sm font-medium rounded-xl hover:bg-blue-700 transition-colors">
        New Conversation
      </button>
    </div>

    <!-- Conversations List -->
    <div v-if="loading" class="flex items-center justify-center py-12">
      <div class="animate-spin rounded-full h-8 w-8 border-b-2 border-blue-600"></div>
    </div>

    <div v-else-if="conversations.length === 0" class="text-center py-12">
      <svg class="mx-auto h-12 w-12 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M8 10h.01M12 10h.01M16 10h.01M9 16H5a2 2 0 01-2-2V6a2 2 0 012-2h14a2 2 0 012 2v8a2 2 0 01-2 2h-5l-5 5v-5z" />
      </svg>
      <h3 class="mt-2 text-sm font-medium text-gray-900">No conversations yet</h3>
      <p class="mt-1 text-sm text-gray-500">Start a new support conversation to get help.</p>
    </div>

    <div v-else class="space-y-3">
      <div
        v-for="conv in conversations"
        :key="conv.id"
        @click="$router.push(`/support/${conv.id}`)"
        class="bg-white rounded-xl border border-gray-200 p-4 hover:shadow-md transition-shadow cursor-pointer"
      >
        <div class="flex items-start justify-between gap-3">
          <div class="flex-1 min-w-0">
            <div class="flex items-center gap-2">
              <h3 class="text-sm font-semibold text-gray-900 truncate">{{ conv.subject }}</h3>
              <span v-if="conv.unread_count > 0" class="inline-flex items-center justify-center h-5 min-w-5 px-1.5 text-xs font-bold text-white bg-blue-600 rounded-full">{{ conv.unread_count }}</span>
            </div>
            <p v-if="conv.tenant" class="text-xs text-blue-600 font-medium mt-0.5">
              {{ conv.tenant.clinics?.[0]?.name || conv.tenant.name }}
            </p>
            <p v-if="conv.latest_message" class="text-sm text-gray-500 truncate mt-1">
              <span v-if="conv.latest_message.sender_type === 'staff'" class="font-medium text-gray-700">Staff: </span>
              {{ conv.latest_message.message || 'Image' }}
            </p>
          </div>
          <div class="flex flex-col items-end gap-1 flex-shrink-0">
            <span :class="['px-2 py-0.5 text-xs font-medium rounded-full', statusClass(conv.status)]">
              {{ formatStatus(conv.status) }}
            </span>
            <span class="text-xs text-gray-400">{{ formatDate(conv.last_message_at || conv.created_at) }}</span>
          </div>
        </div>
        <div class="flex items-center gap-2 mt-2">
          <span class="inline-flex items-center px-2 py-0.5 rounded text-xs font-medium bg-gray-100 text-gray-700 capitalize">{{ conv.category }}</span>
          <span :class="['inline-flex items-center px-2 py-0.5 rounded text-xs font-medium', priorityClass(conv.priority)]">{{ conv.priority }}</span>
        </div>
      </div>
    </div>

    <!-- Pagination -->
    <div v-if="meta.last_page > 1" class="flex justify-center gap-2 mt-6">
      <button @click="fetchConversations(meta.current_page - 1)" :disabled="meta.current_page <= 1" class="px-4 py-2 text-sm border border-gray-300 rounded-lg disabled:opacity-50 hover:bg-gray-50">Previous</button>
      <button @click="fetchConversations(meta.current_page + 1)" :disabled="meta.current_page >= meta.last_page" class="px-4 py-2 text-sm border border-gray-300 rounded-lg disabled:opacity-50 hover:bg-gray-50">Next</button>
    </div>

    <!-- Create Conversation Modal -->
    <div v-if="showCreateModal" class="fixed inset-0 bg-black/50 z-50 flex items-center justify-center p-4" @click.self="showCreateModal = false">
      <div class="bg-white rounded-xl shadow-xl w-full max-w-lg p-6">
        <h3 class="text-lg font-semibold text-gray-900 mb-4">New Support Conversation</h3>

        <div class="space-y-4">
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Clinic</label>
            <select v-model="newConversation.tenant_id" class="w-full px-3 py-2 border border-gray-300 rounded-lg text-sm focus:ring-2 focus:ring-blue-500">
              <option value="">Select a clinic...</option>
              <option v-for="clinic in clinics" :key="clinic.id" :value="clinic.tenant_id">{{ clinic.name }}</option>
            </select>
          </div>

          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Subject</label>
            <input v-model="newConversation.subject" type="text" class="w-full px-3 py-2 border border-gray-300 rounded-lg text-sm focus:ring-2 focus:ring-blue-500" placeholder="Brief description of your issue" />
          </div>

          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Category</label>
            <select v-model="newConversation.category" class="w-full px-3 py-2 border border-gray-300 rounded-lg text-sm focus:ring-2 focus:ring-blue-500">
              <option value="general">General</option>
              <option value="order">Order</option>
              <option value="consultation">Consultation</option>
              <option value="appointment">Appointment</option>
              <option value="product">Product</option>
              <option value="billing">Billing</option>
              <option value="complaint">Complaint</option>
              <option value="other">Other</option>
            </select>
          </div>

          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Message</label>
            <textarea v-model="newConversation.message" rows="4" class="w-full px-3 py-2 border border-gray-300 rounded-lg text-sm focus:ring-2 focus:ring-blue-500 resize-none" placeholder="Describe your issue in detail..." />
          </div>
        </div>

        <div class="flex gap-3 justify-end mt-6">
          <button @click="showCreateModal = false" class="px-4 py-2 text-sm text-gray-700 border border-gray-300 rounded-lg hover:bg-gray-50">Cancel</button>
          <button @click="createConversation" :disabled="!canCreate || creating" class="px-4 py-2 text-sm text-white bg-blue-600 rounded-lg hover:bg-blue-700 disabled:opacity-50">
            {{ creating ? 'Creating...' : 'Create' }}
          </button>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, computed, onMounted } from 'vue'
import { useRouter } from 'vue-router'
import { supportChatService } from '@/services/supportChat'
import api from '@/services/api'

const router = useRouter()

const conversations = ref([])
const loading = ref(true)
const meta = ref({ current_page: 1, last_page: 1, total: 0 })
const showCreateModal = ref(false)
const creating = ref(false)
const clinics = ref([])

const newConversation = ref({
  tenant_id: '',
  subject: '',
  category: 'general',
  message: '',
})

const canCreate = computed(() => {
  return newConversation.value.tenant_id && newConversation.value.subject.trim() && newConversation.value.message.trim()
})

async function fetchConversations(page = 1) {
  loading.value = true
  try {
    const response = await supportChatService.getMyConversations({ page, per_page: 15 })
    if (response.success) {
      conversations.value = response.data
      meta.value = response.meta
    }
  } catch (error) {
    console.error('Failed to fetch conversations:', error)
  } finally {
    loading.value = false
  }
}

async function fetchClinics() {
  try {
    const response = await api.get('/clinics/active')
    if (response.data.success) {
      clinics.value = response.data.data
    }
  } catch (error) {
    console.error('Failed to fetch clinics:', error)
  }
}

async function createConversation() {
  if (!canCreate.value || creating.value) return
  creating.value = true
  try {
    const response = await supportChatService.createConversation(newConversation.value)
    if (response.success) {
      showCreateModal.value = false
      newConversation.value = { tenant_id: '', subject: '', category: 'general', message: '' }
      router.push(`/support/${response.data.id}`)
    }
  } catch (error) {
    console.error('Failed to create conversation:', error)
  } finally {
    creating.value = false
  }
}

function statusClass(status) {
  const classes = { open: 'bg-blue-100 text-blue-800', awaiting_staff: 'bg-amber-100 text-amber-800', awaiting_patient: 'bg-purple-100 text-purple-800', resolved: 'bg-green-100 text-green-800', closed: 'bg-gray-100 text-gray-800' }
  return classes[status] || 'bg-gray-100 text-gray-800'
}

function priorityClass(priority) {
  const classes = { low: 'bg-gray-100 text-gray-700', normal: 'bg-blue-100 text-blue-700', high: 'bg-orange-100 text-orange-700', urgent: 'bg-red-100 text-red-700' }
  return classes[priority] || 'bg-gray-100 text-gray-700'
}

function formatStatus(status) {
  return status?.replace(/_/g, ' ').replace(/\b\w/g, l => l.toUpperCase()) || 'Unknown'
}

function formatDate(dateStr) {
  if (!dateStr) return ''
  const date = new Date(dateStr)
  const now = new Date()
  const diff = now - date
  if (diff < 60000) return 'Just now'
  if (diff < 3600000) return `${Math.floor(diff / 60000)}m ago`
  if (diff < 86400000) return `${Math.floor(diff / 3600000)}h ago`
  return date.toLocaleDateString('en-PH', { month: 'short', day: 'numeric' })
}

onMounted(() => {
  fetchConversations()
  fetchClinics()
})
</script>
