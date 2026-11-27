<template>
  <div class="h-[calc(100vh-4rem)] lg:h-[calc(100vh-2rem)] flex bg-gray-50">
    <!-- Chat Area (Left) -->
    <div class="flex-1 flex flex-col min-w-0">
      <!-- Chat Header -->
      <div class="bg-white border-b border-gray-200 px-4 py-3 flex items-center gap-3">
        <button @click="$router.push('/crm/conversations')" class="p-2 -ml-2 hover:bg-gray-100 rounded-lg">
          <svg class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 19l-7-7 7-7" />
          </svg>
        </button>
        <div class="flex-1 min-w-0">
          <h2 class="font-semibold text-gray-900 truncate">{{ conversation?.subject }}</h2>
          <p class="text-xs text-gray-500">{{ conversation?.user?.name }} &middot; {{ conversation?.category }}</p>
        </div>
        <span :class="['px-2.5 py-1 text-xs font-medium rounded-full', statusClass(conversation?.status)]">
          {{ formatStatus(conversation?.status) }}
        </span>
        <button @click="showInfoPanel = !showInfoPanel" class="p-2 hover:bg-gray-100 rounded-lg lg:hidden">
          <svg class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M13 16h-1v-4h-1m1-4h.01M21 12a9 9 0 11-18 0 9 9 0 0118 0z" />
          </svg>
        </button>
      </div>

      <!-- Messages -->
      <div ref="messagesContainer" class="flex-1 overflow-y-auto p-4 space-y-4">
        <div v-if="loadingMessages" class="flex items-center justify-center py-8">
          <div class="animate-spin rounded-full h-8 w-8 border-b-2 border-blue-600"></div>
        </div>

        <template v-else>
          <div v-for="(group, date) in groupedMessages" :key="date">
            <div class="flex items-center gap-4 my-4">
              <div class="flex-1 h-px bg-gray-200"></div>
              <span class="text-xs text-gray-400 font-medium">{{ formatDateHeader(date) }}</span>
              <div class="flex-1 h-px bg-gray-200"></div>
            </div>

            <div v-for="message in group" :key="message.id">
              <!-- System Message -->
              <div v-if="message.message_type === 'system'" class="flex justify-center my-3">
                <div class="bg-gray-100 border border-gray-200 rounded-full px-4 py-2 max-w-[80%]">
                  <p class="text-xs text-gray-500 text-center">{{ message.message }}</p>
                </div>
              </div>

              <!-- Regular Message -->
              <div v-else :class="['flex mb-3', message.sender_type === 'staff' ? 'justify-end' : 'justify-start']">
                <div :class="['max-w-[80%] lg:max-w-[60%] rounded-2xl px-4 py-3', message.sender_type === 'staff' ? 'bg-blue-600 text-white rounded-br-md' : 'bg-white border border-gray-200 text-gray-900 rounded-bl-md']">
                  <p v-if="message.is_auto_reply" class="inline-flex items-center gap-1 text-[10px] font-semibold uppercase tracking-wide text-amber-100 bg-white/20 border border-white/30 rounded-full px-2 py-0.5 mb-1">Automated reply</p>
                  <!-- Sender name for patient messages -->
                  <p v-if="message.sender_type === 'patient'" class="text-xs font-medium text-blue-600 mb-1">{{ message.sender?.name }}</p>

                  <!-- Image -->
                  <div v-if="message.message_type === 'image' && message.image_path" class="mb-2">
                    <img :src="getImageUrl(message.image_path)" alt="Shared image" class="max-w-full rounded-lg cursor-pointer" @click="selectedImage = getImageUrl(message.image_path)" />
                  </div>

                  <!-- Text -->
                  <p v-if="message.message" class="whitespace-pre-wrap break-words">{{ message.message }}</p>

                  <!-- Time -->
                  <p :class="['text-xs mt-1', message.sender_type === 'staff' ? 'text-blue-200' : 'text-gray-400']">
                    {{ formatTime(message.created_at) }}
                  </p>
                </div>
              </div>
            </div>
          </div>
        </template>
      </div>

      <!-- Message Input -->
      <div v-if="conversation && isActive" class="bg-white border-t border-gray-200 px-4 py-3">
        <div class="flex items-end gap-2">
          <label class="p-2 text-gray-500 hover:text-blue-600 hover:bg-gray-100 rounded-lg cursor-pointer">
            <svg class="h-6 w-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 16l4.586-4.586a2 2 0 012.828 0L16 16m-2-2l1.586-1.586a2 2 0 012.828 0L20 14m-6-6h.01M6 20h12a2 2 0 002-2V6a2 2 0 00-2-2H6a2 2 0 00-2 2v12a2 2 0 002 2z" />
            </svg>
            <input type="file" accept="image/*" class="hidden" @change="sendImage" />
          </label>
          <div class="flex-1">
            <textarea v-model="messageText" @keydown="handleKeydown" rows="1" class="w-full px-4 py-3 border border-gray-300 rounded-xl focus:ring-2 focus:ring-blue-500 focus:border-blue-500 resize-none max-h-32" placeholder="Type a reply..." />
          </div>
          <button @click="sendMessage" :disabled="!messageText.trim() || sending" class="p-3 bg-blue-600 text-white rounded-xl hover:bg-blue-700 disabled:opacity-50 disabled:cursor-not-allowed">
            <svg v-if="sending" class="h-5 w-5 animate-spin" fill="none" viewBox="0 0 24 24"><circle class="opacity-25" cx="12" cy="12" r="10" stroke="currentColor" stroke-width="4" /><path class="opacity-75" fill="currentColor" d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4zm2 5.291A7.962 7.962 0 014 12H0c0 3.042 1.135 5.824 3 7.938l3-2.647z" /></svg>
            <svg v-else class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 19l9 2-9-18-9 18 9-2zm0 0v-8" /></svg>
          </button>
        </div>
      </div>

      <div v-else-if="conversation && !isActive" class="bg-gray-100 border-t border-gray-200 px-4 py-4 text-center">
        <p class="text-gray-500">This conversation is {{ conversation.status }}. Messages are disabled.</p>
      </div>
    </div>

    <!-- Info Panel (Right) -->
    <div :class="['w-80 bg-white border-l border-gray-200 flex-shrink-0 overflow-y-auto', showInfoPanel ? 'block' : 'hidden lg:block']">
      <div v-if="conversation" class="p-4 space-y-5">
        <!-- Patient Info -->
        <div>
          <h3 class="text-sm font-semibold text-gray-900 mb-3">Patient</h3>
          <div class="flex items-center gap-3">
            <div class="h-10 w-10 rounded-full bg-gradient-to-br from-blue-500 to-blue-600 flex items-center justify-center">
              <span class="text-white font-bold text-sm">{{ getInitials(conversation.user?.name) }}</span>
            </div>
            <div>
              <p class="text-sm font-medium text-gray-900">{{ conversation.user?.name }}</p>
              <p class="text-xs text-gray-500">{{ conversation.user?.email }}</p>
            </div>
          </div>
        </div>

        <!-- Assignment -->
        <div>
          <h3 class="text-sm font-semibold text-gray-900 mb-2">Assigned To</h3>
          <p v-if="conversation.assignee" class="text-sm text-gray-700">{{ conversation.assignee.name }}</p>
          <p v-else class="text-sm text-gray-400 italic">Unassigned</p>
          <button @click="showAssignModal = true" class="mt-2 text-xs text-blue-600 hover:text-blue-800 font-medium">Change Assignment</button>
        </div>

        <!-- Priority -->
        <div>
          <h3 class="text-sm font-semibold text-gray-900 mb-2">Priority</h3>
          <select v-model="conversation.priority" @change="updatePriority" class="w-full px-3 py-2 border border-gray-300 rounded-lg text-sm">
            <option value="low">Low</option>
            <option value="normal">Normal</option>
            <option value="high">High</option>
            <option value="urgent">Urgent</option>
          </select>
        </div>

        <!-- Category -->
        <div>
          <h3 class="text-sm font-semibold text-gray-900 mb-2">Category</h3>
          <span class="inline-flex items-center px-2.5 py-1 rounded-full text-xs font-medium bg-gray-100 text-gray-800 capitalize">{{ conversation.category }}</span>
        </div>

        <!-- Status Actions -->
        <div>
          <h3 class="text-sm font-semibold text-gray-900 mb-2">Actions</h3>
          <div class="space-y-2">
            <button v-if="isActive" @click="changeStatus('resolved')" class="w-full px-3 py-2 text-sm font-medium text-green-700 bg-green-50 border border-green-200 rounded-lg hover:bg-green-100">Resolve</button>
            <button v-if="isActive || conversation.status === 'resolved'" @click="changeStatus('closed')" class="w-full px-3 py-2 text-sm font-medium text-gray-700 bg-gray-50 border border-gray-200 rounded-lg hover:bg-gray-100">Close</button>
            <button v-if="conversation.status === 'resolved' || conversation.status === 'closed'" @click="changeStatus('open')" class="w-full px-3 py-2 text-sm font-medium text-blue-700 bg-blue-50 border border-blue-200 rounded-lg hover:bg-blue-100">Reopen</button>
          </div>
        </div>

        <!-- Related Entity -->
        <div v-if="conversation.related_type">
          <h3 class="text-sm font-semibold text-gray-900 mb-2">Related</h3>
          <p class="text-sm text-gray-600">{{ conversation.related_type?.split('\\').pop() }} #{{ conversation.related_id }}</p>
        </div>

        <!-- Timestamps -->
        <div>
          <h3 class="text-sm font-semibold text-gray-900 mb-2">Timeline</h3>
          <div class="space-y-1 text-xs text-gray-500">
            <p>Created: {{ formatFullDate(conversation.created_at) }}</p>
            <p v-if="conversation.resolved_at">Resolved: {{ formatFullDate(conversation.resolved_at) }}</p>
            <p v-if="conversation.closed_at">Closed: {{ formatFullDate(conversation.closed_at) }}</p>
          </div>
        </div>
      </div>
    </div>

    <!-- Assign Modal -->
    <div v-if="showAssignModal" class="fixed inset-0 bg-black/50 z-50 flex items-center justify-center p-4" @click.self="showAssignModal = false">
      <div class="bg-white rounded-xl shadow-xl w-full max-w-sm p-6">
        <h3 class="text-lg font-semibold text-gray-900 mb-4">Assign Conversation</h3>
        <select v-model="assignUserId" class="w-full px-3 py-2 border border-gray-300 rounded-lg text-sm mb-4">
          <option value="" disabled>Select a staff member</option>
          <option v-for="member in staffMembers" :key="member.id" :value="member.id">{{ member.name }} {{ member.email ? `(${member.email})` : '' }}</option>
        </select>
        <div class="flex gap-3 justify-end">
          <button @click="showAssignModal = false" class="px-4 py-2 text-sm text-gray-700 border border-gray-300 rounded-lg hover:bg-gray-50">Cancel</button>
          <button @click="assignConversation" :disabled="!assignUserId" class="px-4 py-2 text-sm text-white bg-blue-600 rounded-lg hover:bg-blue-700 disabled:opacity-50">Assign</button>
        </div>
      </div>
    </div>

    <!-- Image Modal -->
    <div v-if="selectedImage" class="fixed inset-0 bg-black/90 z-50 flex items-center justify-center p-4" @click="selectedImage = null">
      <button class="absolute top-4 right-4 p-2 text-white hover:bg-white/20 rounded-lg">
        <svg class="h-6 w-6" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12" /></svg>
      </button>
      <img :src="selectedImage" alt="Full size" class="max-w-full max-h-full object-contain" />
    </div>
  </div>
</template>

<script setup>
import { ref, computed, onMounted, onUnmounted, nextTick } from 'vue'
import { useRoute } from 'vue-router'
import { useAuthStore } from '@/stores/auth'
import { supportChatService } from '@/services/supportChat'
import api from '@/services/api'
import { useToast } from '@/composables/useToast'

const route = useRoute()
const authStore = useAuthStore()
const toast = useToast()

const conversation = ref(null)
const messages = ref([])
const loadingMessages = ref(true)
const messageText = ref('')
const sending = ref(false)
const selectedImage = ref(null)
const showInfoPanel = ref(false)
const showAssignModal = ref(false)
const assignUserId = ref('')
const staffMembers = ref([])
const messagesContainer = ref(null)

let refreshInterval = null

const isActive = computed(() => {
  const s = conversation.value?.status
  return s === 'open' || s === 'awaiting_patient' || s === 'awaiting_staff'
})

const groupedMessages = computed(() => {
  const groups = {}
  messages.value.forEach(msg => {
    const date = new Date(msg.created_at).toDateString()
    if (!groups[date]) groups[date] = []
    groups[date].push(msg)
  })
  return groups
})

function getInitials(name) {
  return name?.split(' ').map(n => n[0]).join('').toUpperCase().slice(0, 2) || '??'
}

function getImageUrl(path) {
  if (!path) return ''
  if (path.startsWith('http')) return path
  const baseUrl = (import.meta.env.VITE_API_BASE_URL || 'http://127.0.0.1:8000/api').replace(/\/api$/, '')
  return `${baseUrl}/storage/${path}`
}

function statusClass(status) {
  const classes = { open: 'bg-blue-100 text-blue-800', awaiting_staff: 'bg-amber-100 text-amber-800', awaiting_patient: 'bg-purple-100 text-purple-800', resolved: 'bg-green-100 text-green-800', closed: 'bg-gray-100 text-gray-800' }
  return classes[status] || 'bg-gray-100 text-gray-800'
}

function formatStatus(status) {
  return status?.replace(/_/g, ' ').replace(/\b\w/g, l => l.toUpperCase()) || 'Unknown'
}

function formatDateHeader(dateStr) {
  const date = new Date(dateStr)
  const today = new Date()
  const yesterday = new Date(today)
  yesterday.setDate(yesterday.getDate() - 1)
  if (date.toDateString() === today.toDateString()) return 'Today'
  if (date.toDateString() === yesterday.toDateString()) return 'Yesterday'
  return date.toLocaleDateString('en-PH', { weekday: 'long', month: 'short', day: 'numeric' })
}

function formatTime(dateStr) {
  return new Date(dateStr).toLocaleTimeString('en-PH', { hour: '2-digit', minute: '2-digit' })
}

function formatFullDate(dateStr) {
  if (!dateStr) return '-'
  return new Date(dateStr).toLocaleString('en-PH', { month: 'short', day: 'numeric', hour: '2-digit', minute: '2-digit' })
}

function scrollToBottom() {
  nextTick(() => {
    if (messagesContainer.value) messagesContainer.value.scrollTop = messagesContainer.value.scrollHeight
  })
}

function handleKeydown(e) {
  if (e.key === 'Enter' && !e.shiftKey) {
    e.preventDefault()
    sendMessage()
  }
}

async function loadConversation() {
  try {
    loadingMessages.value = true
    const response = await supportChatService.getConversation(route.params.id)
    if (response.success) {
      conversation.value = response.data
      messages.value = response.data.messages || []
      scrollToBottom()
    }
  } catch (err) {
    console.error('Failed to load conversation:', err)
  } finally {
    loadingMessages.value = false
  }
}

async function refreshMessages() {
  if (!conversation.value) return
  try {
    const response = await supportChatService.getConversationMessages(route.params.id)
    if (response.success) {
      const newMessages = response.data || []
      if (newMessages.length > messages.value.length) {
        messages.value = newMessages
        scrollToBottom()
      }
    }
  } catch (err) {
    console.error('Failed to refresh messages:', err)
  }
}

async function sendMessage() {
  if (!messageText.value.trim() || sending.value) return
  const text = messageText.value.trim()
  messageText.value = ''
  try {
    sending.value = true
    const response = await supportChatService.sendStaffMessage(route.params.id, { message: text })
    if (response.success) {
      messages.value.push(response.data)
      scrollToBottom()
    }
  } catch (err) {
    console.error('Failed to send message:', err)
    messageText.value = text
  } finally {
    sending.value = false
  }
}

async function sendImage(event) {
  const file = event.target.files[0]
  if (!file) return
  if (file.size > 5 * 1024 * 1024) { toast.warning('File size must be less than 5MB'); return }
  try {
    sending.value = true
    const formData = new FormData()
    formData.append('image', file)
    const response = await supportChatService.sendStaffMessage(route.params.id, formData)
    if (response.success) {
      messages.value.push(response.data)
      scrollToBottom()
    }
  } catch (err) {
    console.error('Failed to send image:', err)
  } finally {
    sending.value = false
    event.target.value = ''
  }
}

async function changeStatus(status) {
  try {
    const response = await supportChatService.updateConversationStatus(route.params.id, status)
    if (response.success) {
      conversation.value = response.data
      await refreshMessages()
    }
  } catch (err) {
    console.error('Failed to update status:', err)
  }
}

async function updatePriority() {
  try {
    await supportChatService.updateConversationPriority(route.params.id, conversation.value.priority)
  } catch (err) {
    console.error('Failed to update priority:', err)
  }
}

async function assignConversation() {
  try {
    const response = await supportChatService.assignConversation(route.params.id, assignUserId.value)
    if (response.success) {
      conversation.value = response.data
      showAssignModal.value = false
      assignUserId.value = ''
      await refreshMessages()
    }
  } catch (err) {
    console.error('Failed to assign:', err)
  }
}

const loadStaffMembers = async () => {
  try {
    const res = await api.get('/hr/employees/available-users')
    staffMembers.value = res.data?.data || res.data || []
  } catch {
    // Fallback: empty list, user can still type ID
  }
}

onMounted(() => {
  loadConversation()
  loadStaffMembers()
  refreshInterval = setInterval(refreshMessages, 3000)
})

onUnmounted(() => {
  if (refreshInterval) clearInterval(refreshInterval)
})
</script>
