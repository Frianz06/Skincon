<template>
  <div class="h-[calc(100vh-4rem)] lg:h-[calc(100vh-2rem)] flex flex-col bg-gray-50">
    <!-- Chat Header -->
    <div class="bg-white border-b border-gray-200 px-4 py-3 flex items-center gap-3">
      <button @click="$router.push('/support')" class="p-2 -ml-2 hover:bg-gray-100 rounded-lg lg:hidden">
        <svg class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 19l-7-7 7-7" />
        </svg>
      </button>
      <div class="flex items-center gap-3 flex-1 min-w-0">
        <div class="h-10 w-10 rounded-full bg-gradient-to-br from-green-500 to-green-600 flex items-center justify-center flex-shrink-0">
          <svg class="h-5 w-5 text-white" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M18.364 5.636l-3.536 3.536m0 5.656l3.536 3.536M9.172 9.172L5.636 5.636m3.536 9.192l-3.536 3.536M21 12a9 9 0 11-18 0 9 9 0 0118 0zm-5 0a4 4 0 11-8 0 4 4 0 018 0z" />
          </svg>
        </div>
        <div class="min-w-0">
          <h2 class="font-semibold text-gray-900 truncate">{{ conversation?.subject }}</h2>
          <p class="text-xs text-gray-500">
            <span v-if="clinicName" class="text-blue-600 font-medium">{{ clinicName }}</span>
            <span v-if="clinicName"> &middot; </span>
            {{ formatCategory(conversation?.category) }}
          </p>
        </div>
      </div>
      <span :class="['px-2.5 py-1 text-xs font-medium rounded-full', statusClass(conversation?.status)]">
        {{ formatStatus(conversation?.status) }}
      </span>
    </div>

    <!-- Messages Area -->
    <div ref="messagesContainer" class="flex-1 overflow-y-auto p-4 space-y-4">
      <div v-if="loading" class="flex items-center justify-center py-8">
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
            <div v-else :class="['flex mb-3', isOwnMessage(message) ? 'justify-end' : 'justify-start']">
              <div :class="['max-w-[80%] lg:max-w-[60%] rounded-2xl px-4 py-3', isOwnMessage(message) ? 'bg-blue-600 text-white rounded-br-md' : 'bg-white border border-gray-200 text-gray-900 rounded-bl-md']">
                <!-- Staff name label -->
                <p v-if="!isOwnMessage(message)" class="text-xs font-medium text-green-600 mb-1">{{ message.sender?.name || 'Clinic Support' }}</p>
                <p v-if="message.is_auto_reply" class="inline-flex items-center gap-1 text-[10px] font-semibold uppercase tracking-wide text-amber-700 bg-amber-50 border border-amber-200 rounded-full px-2 py-0.5 mb-1">Automated reply</p>

                <!-- Image -->
                <div v-if="message.message_type === 'image' && message.image_path" class="mb-2">
                  <img :src="getImageUrl(message.image_path)" alt="Shared image" class="max-w-full rounded-lg cursor-pointer" @click="selectedImage = getImageUrl(message.image_path)" />
                </div>

                <!-- Text -->
                <p v-if="message.message" class="whitespace-pre-wrap break-words">{{ message.message }}</p>

                <!-- Timestamp -->
                <p :class="['text-xs mt-1', isOwnMessage(message) ? 'text-blue-200' : 'text-gray-400']">
                  {{ formatTime(message.created_at) }}
                </p>
              </div>
            </div>
          </div>
        </div>

        <!-- Resolved/Closed Banner -->
        <div v-if="conversation?.status === 'resolved'" class="flex justify-center my-4">
          <div class="bg-green-50 border border-green-200 rounded-xl px-4 py-3 text-center">
            <p class="text-green-700 font-medium">Conversation Resolved</p>
            <p class="text-sm text-green-600 mt-1">Your issue has been resolved by support staff.</p>
          </div>
        </div>
        <div v-if="conversation?.status === 'closed'" class="flex justify-center my-4">
          <div class="bg-gray-50 border border-gray-200 rounded-xl px-4 py-3 text-center">
            <p class="text-gray-700 font-medium">Conversation Closed</p>
          </div>
        </div>
      </template>
    </div>

    <!-- Message Input -->
    <div v-if="canSendMessage" class="bg-white border-t border-gray-200 px-4 py-3">
      <div class="flex items-end gap-2">
        <label class="p-2 text-gray-500 hover:text-blue-600 hover:bg-gray-100 rounded-lg cursor-pointer">
          <svg class="h-6 w-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 16l4.586-4.586a2 2 0 012.828 0L16 16m-2-2l1.586-1.586a2 2 0 012.828 0L20 14m-6-6h.01M6 20h12a2 2 0 002-2V6a2 2 0 00-2-2H6a2 2 0 00-2 2v12a2 2 0 002 2z" />
          </svg>
          <input type="file" accept="image/*" class="hidden" @change="sendImage" />
        </label>
        <div class="flex-1">
          <textarea v-model="messageText" @keydown="handleKeydown" rows="1" class="w-full px-4 py-3 border border-gray-300 rounded-xl focus:ring-2 focus:ring-blue-500 focus:border-blue-500 resize-none max-h-32" placeholder="Type a message..." />
        </div>
        <button @click="sendMessage" :disabled="!messageText.trim() || sending" class="p-3 bg-blue-600 text-white rounded-xl hover:bg-blue-700 disabled:opacity-50 disabled:cursor-not-allowed">
          <svg v-if="sending" class="h-5 w-5 animate-spin" fill="none" viewBox="0 0 24 24"><circle class="opacity-25" cx="12" cy="12" r="10" stroke="currentColor" stroke-width="4" /><path class="opacity-75" fill="currentColor" d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4zm2 5.291A7.962 7.962 0 014 12H0c0 3.042 1.135 5.824 3 7.938l3-2.647z" /></svg>
          <svg v-else class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 19l9 2-9-18-9 18 9-2zm0 0v-8" /></svg>
        </button>
      </div>
    </div>

    <!-- Disabled Input -->
    <div v-else-if="conversation" class="bg-gray-100 border-t border-gray-200 px-4 py-4 text-center">
      <p class="text-gray-500">This conversation is {{ formatStatus(conversation.status).toLowerCase() }}. You can no longer send messages.</p>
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
import { useToast } from '@/composables/useToast'

const route = useRoute()
const authStore = useAuthStore()
const toast = useToast()

const conversation = ref(null)
const messages = ref([])
const loading = ref(true)
const messageText = ref('')
const sending = ref(false)
const selectedImage = ref(null)
const messagesContainer = ref(null)

let refreshInterval = null

const clinicName = computed(() => {
  const tenant = conversation.value?.tenant
  if (!tenant) return ''
  return tenant.clinics?.[0]?.name || tenant.name
})

const canSendMessage = computed(() => {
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

function isOwnMessage(message) {
  return message.sender_id === authStore.user?.id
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

function formatCategory(category) {
  return category?.replace(/_/g, ' ').replace(/\b\w/g, l => l.toUpperCase()) || 'General'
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
    loading.value = true
    const response = await supportChatService.getMyConversation(route.params.id)
    if (response.success) {
      conversation.value = response.data
      messages.value = response.data.messages || []
      scrollToBottom()
    }
  } catch (err) {
    console.error('Failed to load conversation:', err)
  } finally {
    loading.value = false
  }
}

async function refreshMessages() {
  if (!canSendMessage.value) return
  try {
    const response = await supportChatService.getMyConversationMessages(route.params.id)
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
    const response = await supportChatService.sendPatientMessage(route.params.id, { message: text })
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
    const response = await supportChatService.sendPatientMessage(route.params.id, formData)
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

onMounted(() => {
  loadConversation()
  refreshInterval = setInterval(refreshMessages, 3000)
})

onUnmounted(() => {
  if (refreshInterval) clearInterval(refreshInterval)
})
</script>
