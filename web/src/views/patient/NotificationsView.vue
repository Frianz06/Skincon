<template>
  <div class="pb-20 lg:pb-0 max-w-4xl mx-auto">
    <!-- Page Header -->
    <div class="flex items-center justify-between mb-6">
      <div>
        <h1 class="text-2xl font-bold text-gray-900">Notifications</h1>
        <p class="text-gray-500">Stay updated with your consultations and orders</p>
      </div>
      <button
        v-if="notifications.length > 0 && unreadCount > 0"
        @click="markAllAsRead"
        class="text-blue-600 hover:text-blue-700 text-sm font-medium"
      >
        Mark all as read
      </button>
    </div>

    <!-- Loading State -->
    <div v-if="loading" class="flex items-center justify-center py-16">
      <div class="animate-spin rounded-full h-10 w-10 border-b-2 border-blue-600"></div>
    </div>

    <!-- Empty State -->
    <div v-else-if="notifications.length === 0" class="bg-white border border-gray-200 rounded-xl p-12 text-center">
      <div class="h-16 w-16 rounded-full bg-gray-100 flex items-center justify-center mx-auto mb-4">
        <svg class="h-8 w-8 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 17h5l-1.405-1.405A2.032 2.032 0 0118 14.158V11a6.002 6.002 0 00-4-5.659V5a2 2 0 10-4 0v.341C7.67 6.165 6 8.388 6 11v3.159c0 .538-.214 1.055-.595 1.436L4 17h5m6 0v1a3 3 0 11-6 0v-1m6 0H9" />
        </svg>
      </div>
      <h3 class="text-lg font-semibold text-gray-900 mb-2">No notifications</h3>
      <p class="text-gray-500">You're all caught up! Check back later for updates.</p>
    </div>

    <!-- Notifications List -->
    <div v-else class="space-y-3">
      <div
        v-for="notification in notifications"
        :key="notification.id"
        @click="handleNotificationClick(notification)"
        :class="[
          'bg-white border rounded-xl p-4 cursor-pointer transition-all hover:shadow-md',
          notification.read_at ? 'border-gray-200' : 'border-blue-200 bg-blue-50/30'
        ]"
      >
        <div class="flex gap-4">
          <!-- Icon -->
          <div :class="[
            'h-10 w-10 rounded-full flex items-center justify-center flex-shrink-0',
            getNotificationIconStyles(getNotificationType(notification)).bg
          ]">
            <svg :class="['h-5 w-5', getNotificationIconStyles(getNotificationType(notification)).text]" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" :d="getNotificationIconStyles(getNotificationType(notification)).path" />
            </svg>
          </div>

          <!-- Content -->
          <div class="flex-1 min-w-0">
            <div class="flex items-start justify-between gap-2">
              <p :class="['font-medium', notification.read_at ? 'text-gray-700' : 'text-gray-900']">
                {{ getNotificationTitle(notification) }}
              </p>
              <span class="text-xs text-gray-400 whitespace-nowrap">{{ formatTime(notification.created_at) }}</span>
            </div>
            <p v-if="getNotificationBody(notification)" class="text-sm text-gray-500 mt-1">{{ getNotificationBody(notification) }}</p>
            
            <!-- Action Button -->
            <button
              v-if="getActionUrl(notification)"
              class="mt-2 text-sm text-blue-600 hover:text-blue-700 font-medium"
            >
              View Details →
            </button>
          </div>

          <!-- Unread Indicator -->
          <div v-if="!notification.read_at" class="w-2 h-2 rounded-full bg-blue-500 flex-shrink-0 mt-2"></div>
        </div>
      </div>

      <!-- Load More -->
      <div v-if="hasMore" class="text-center pt-4">
        <button
          @click="loadMore"
          :disabled="loadingMore"
          class="px-6 py-2.5 border border-gray-300 text-gray-700 font-medium rounded-xl hover:bg-gray-50"
        >
          {{ loadingMore ? 'Loading...' : 'Load More' }}
        </button>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import { useRouter } from 'vue-router'
import api from '@/services/api'

const router = useRouter()

const notifications = ref([])
const loading = ref(true)
const loadingMore = ref(false)
const hasMore = ref(false)
const page = ref(1)
const unreadCount = ref(0)

function getNotificationIconStyles(type) {
  const styles = {
    consultation: {
      bg: 'bg-blue-100',
      text: 'text-blue-600',
      path: 'M8 10h.01M12 10h.01M16 10h.01M9 16H5a2 2 0 01-2-2V6a2 2 0 012-2h14a2 2 0 012 2v8a2 2 0 01-2 2h-5l-5 5v-5z'
    },
    appointment: {
      bg: 'bg-green-100',
      text: 'text-green-600',
      path: 'M8 7V3m8 4V3m-9 8h10M5 21h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v12a2 2 0 002 2z'
    },
    order: {
      bg: 'bg-purple-100',
      text: 'text-purple-600',
      path: 'M16 11V7a4 4 0 00-8 0v4M5 9h14l1 12H4L5 9z'
    },
    payment: {
      bg: 'bg-yellow-100',
      text: 'text-yellow-600',
      path: 'M17 9V7a2 2 0 00-2-2H5a2 2 0 00-2 2v6a2 2 0 002 2h2m2 4h10a2 2 0 002-2v-6a2 2 0 00-2-2H9a2 2 0 00-2 2v6a2 2 0 002 2zm7-5a2 2 0 11-4 0 2 2 0 014 0z'
    },
    diagnosis: {
      bg: 'bg-purple-100',
      text: 'text-purple-600',
      path: 'M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z'
    },
    system: {
      bg: 'bg-gray-100',
      text: 'text-gray-600',
      path: 'M13 16h-1v-4h-1m1-4h.01M21 12a9 9 0 11-18 0 9 9 0 0118 0z'
    }
  }
  return styles[type] || styles.system
}

/**
 * Map notification data.type or class-based type to an icon category.
 */
function getNotificationType(notification) {
  const dataType = notification.data?.type || ''
  const classType = notification.type || ''

  // Map from data.type values
  const typeMap = {
    'new_chat_message': 'consultation',
    'consultation_accepted': 'consultation',
    'consultation_completed': 'consultation',
    'consultation_cancelled': 'consultation',
    'consultation_rejected': 'consultation',
    'consultation_assigned': 'consultation',
    'payment_confirmed': 'payment',
    'payment_received': 'payment',
    'order_placed': 'order',
    'order_confirmed': 'order',
    'order_shipped': 'order',
    'order_delivered': 'order',
    'order_status_updated': 'order',
    'appointment_scheduled': 'appointment',
    'appointment_reminder': 'appointment',
    'appointment_cancelled': 'appointment',
    'diagnosis_created': 'diagnosis',
    'diagnosis_updated': 'diagnosis',
    'prescription_added': 'diagnosis',
  }

  if (typeMap[dataType]) return typeMap[dataType]

  // Fallback: parse from Laravel class name (e.g. "App\Notifications\NewChatMessageNotification")
  const className = classType.split('\\').pop()?.toLowerCase() || ''
  if (className.includes('chat') || className.includes('consultation')) return 'consultation'
  if (className.includes('order')) return 'order'
  if (className.includes('payment')) return 'payment'
  if (className.includes('appointment') || className.includes('booking')) return 'appointment'
  if (className.includes('diagnosis') || className.includes('prescription')) return 'diagnosis'

  return 'system'
}

/**
 * Extract a human-readable title from the notification.
 */
function getNotificationTitle(notification) {
  const data = notification.data || {}

  // Notification titles by data.type
  const titleMap = {
    'new_chat_message': `New message from Dr. ${data.sender_name || 'Dermatologist'}`,
    'consultation_accepted': 'Consultation Accepted',
    'consultation_completed': 'Consultation Completed',
    'consultation_cancelled': 'Consultation Cancelled',
    'consultation_rejected': 'Consultation Declined',
    'consultation_assigned': 'Consultation Assigned',
    'payment_confirmed': 'Payment Confirmed',
    'payment_received': 'Payment Received',
    'order_placed': 'Order Placed',
    'order_confirmed': 'Order Confirmed',
    'order_shipped': 'Order Shipped',
    'order_delivered': 'Order Delivered',
    'order_status_updated': 'Order Updated',
    'appointment_scheduled': 'Appointment Scheduled',
    'appointment_reminder': 'Appointment Reminder',
    'appointment_cancelled': 'Appointment Cancelled',
    'diagnosis_created': 'New Diagnosis',
    'diagnosis_updated': 'Diagnosis Updated',
    'prescription_added': 'New Prescription',
  }

  return titleMap[data.type] || data.title || data.message || 'Notification'
}

/**
 * Extract body/preview text from the notification.
 */
function getNotificationBody(notification) {
  const data = notification.data || {}

  // For chat messages, show the preview
  if (data.type === 'new_chat_message') {
    return data.preview || data.message || ''
  }

  // For other types, use the message field as body
  return data.message || data.body || ''
}

/**
 * Build an action URL from notification data.
 */
function getActionUrl(notification) {
  const data = notification.data || {}

  if (data.consultation_id) {
    if (data.type === 'new_chat_message') {
      return `/my-consultations/${data.consultation_id}/chat`
    }
    return `/my-consultations/${data.consultation_id}`
  }
  if (data.order_id) return `/my-orders/${data.order_id}`
  if (data.order_number) return `/my-orders/${data.order_number}`
  if (data.appointment_id) return `/my-appointments/${data.appointment_id}`
  if (data.action_url) return data.action_url

  return null
}

function formatTime(dateStr) {
  const date = new Date(dateStr)
  const now = new Date()
  const diff = now - date
  
  // Less than 1 minute
  if (diff < 60000) return 'Just now'
  // Less than 1 hour
  if (diff < 3600000) return `${Math.floor(diff / 60000)}m ago`
  // Less than 24 hours
  if (diff < 86400000) return `${Math.floor(diff / 3600000)}h ago`
  // Less than 7 days
  if (diff < 604800000) return `${Math.floor(diff / 86400000)}d ago`
  // Otherwise show date
  return date.toLocaleDateString('en-PH', { month: 'short', day: 'numeric' })
}

async function loadNotifications(append = false) {
  try {
    if (append) {
      loadingMore.value = true
    } else {
      loading.value = true
    }
    
    const response = await api.get('/notifications', {
      params: { page: page.value, per_page: 20 }
    })
    
    if (response.data.success) {
      const items = response.data.data
      const meta = response.data.meta
      if (append) {
        notifications.value.push(...(Array.isArray(items) ? items : items.data || []))
      } else {
        notifications.value = Array.isArray(items) ? items : items.data || []
      }
      if (meta) {
        hasMore.value = meta.current_page < meta.last_page
      } else if (items.current_page) {
        hasMore.value = items.current_page < items.last_page
      }
      
      // Count unread
      unreadCount.value = notifications.value.filter(n => !n.read_at).length
    }
  } catch (err) {
    console.error('Failed to load notifications:', err)
  } finally {
    loading.value = false
    loadingMore.value = false
  }
}

function loadMore() {
  page.value++
  loadNotifications(true)
}

async function handleNotificationClick(notification) {
  // Mark as read if not already
  if (!notification.read_at) {
    try {
      await api.post(`/notifications/${notification.id}/read`)
      notification.read_at = new Date().toISOString()
      unreadCount.value = Math.max(0, unreadCount.value - 1)
    } catch (err) {
      console.error('Failed to mark notification as read:', err)
    }
  }
  
  // Navigate based on notification data
  const url = getActionUrl(notification)
  if (url) {
    router.push(url)
  }
}

async function markAllAsRead() {
  try {
    await api.post('/notifications/mark-all-read')
    notifications.value.forEach(n => {
      n.read_at = new Date().toISOString()
    })
    unreadCount.value = 0
  } catch (err) {
    console.error('Failed to mark all as read:', err)
  }
}

onMounted(() => {
  loadNotifications()
})
</script>
