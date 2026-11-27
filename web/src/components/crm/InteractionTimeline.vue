<template>
  <div>
    <!-- Add interaction button -->
    <div v-if="canManage" class="mb-4 flex justify-end">
      <button @click="showAddForm = true" class="text-sm text-blue-600 hover:text-blue-800 font-medium">
        + Add Interaction
      </button>
    </div>

    <!-- Add interaction form -->
    <div v-if="showAddForm" class="bg-gray-50 rounded-lg p-4 mb-4">
      <div class="space-y-3">
        <div class="grid grid-cols-2 gap-3">
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Type</label>
            <select v-model="newInteraction.type" class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500">
              <option value="note">Note</option>
              <option value="call">Call</option>
              <option value="email">Email</option>
              <option value="other">Other</option>
            </select>
          </div>
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Subject</label>
            <input v-model="newInteraction.subject" type="text" placeholder="Subject"
              class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500" />
          </div>
        </div>
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-1">Notes</label>
          <textarea v-model="newInteraction.notes" rows="2" placeholder="Details..."
            class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500"></textarea>
        </div>
        <div class="flex justify-end space-x-2">
          <button @click="showAddForm = false" class="px-3 py-1.5 text-sm text-gray-600 border border-gray-300 rounded-lg hover:bg-gray-50">Cancel</button>
          <button @click="addInteraction" :disabled="saving" class="px-3 py-1.5 text-sm bg-blue-600 text-white rounded-lg hover:bg-blue-700 disabled:opacity-50">
            {{ saving ? 'Saving...' : 'Save' }}
          </button>
        </div>
      </div>
    </div>

    <!-- Loading -->
    <div v-if="loading" class="flex justify-center py-8">
      <div class="animate-spin h-8 w-8 border-4 border-blue-500 rounded-full border-t-transparent"></div>
    </div>

    <!-- Empty -->
    <div v-else-if="interactions.length === 0" class="text-center py-8 text-gray-500">
      <p class="text-sm">No interactions yet.</p>
    </div>

    <!-- Timeline -->
    <div v-else class="space-y-4">
      <div v-for="interaction in interactions" :key="interaction.id" class="flex space-x-3">
        <!-- Icon -->
        <div class="flex-shrink-0">
          <div :class="typeIconClass(interaction.type)" class="h-8 w-8 rounded-full flex items-center justify-center">
            <svg class="h-4 w-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" :d="typeIconPath(interaction.type)" />
            </svg>
          </div>
        </div>
        <!-- Content -->
        <div class="flex-1 min-w-0">
          <div class="flex items-center space-x-2">
            <span class="text-sm font-medium text-gray-900">{{ interaction.subject || formatType(interaction.type) }}</span>
            <span class="text-xs text-gray-400">{{ formatDate(interaction.interaction_date) }}</span>
          </div>
          <p v-if="interaction.notes" class="text-sm text-gray-600 mt-0.5">{{ interaction.notes }}</p>
          <p class="text-xs text-gray-400 mt-0.5">by {{ interaction.user?.name || 'System' }}</p>
        </div>
      </div>
    </div>

    <!-- Pagination -->
    <div v-if="meta.last_page > 1" class="flex justify-center mt-4 space-x-2">
      <button @click="loadPage(meta.current_page - 1)" :disabled="meta.current_page <= 1"
        class="px-3 py-1 border rounded text-sm disabled:opacity-50 hover:bg-gray-50">Previous</button>
      <button @click="loadPage(meta.current_page + 1)" :disabled="meta.current_page >= meta.last_page"
        class="px-3 py-1 border rounded text-sm disabled:opacity-50 hover:bg-gray-50">Next</button>
    </div>
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import { crmService } from '@/services/crm'
import { useToast } from '@/composables/useToast'

const props = defineProps({
  customerId: { type: [Number, String], required: true },
  canManage: { type: Boolean, default: false }
})

const emit = defineEmits(['interaction-added'])
const toast = useToast()

const loading = ref(true)
const saving = ref(false)
const interactions = ref([])
const meta = ref({})
const showAddForm = ref(false)
const newInteraction = ref({ type: 'note', subject: '', notes: '' })

const loadTimeline = async (page = 1) => {
  loading.value = true
  try {
    const response = await crmService.getCustomerTimeline(props.customerId, { page, per_page: 20 })
    interactions.value = response.data || []
    meta.value = response.meta || {}
  } catch (err) {
    console.error('Failed to load timeline:', err)
  } finally {
    loading.value = false
  }
}

const loadPage = (page) => loadTimeline(page)

const addInteraction = async () => {
  saving.value = true
  try {
    await crmService.createInteraction({
      customer_id: props.customerId,
      ...newInteraction.value
    })
    showAddForm.value = false
    newInteraction.value = { type: 'note', subject: '', notes: '' }
    await loadTimeline()
    emit('interaction-added')
  } catch (err) {
    toast.error(err.response?.data?.message || 'Failed to save interaction')
  } finally {
    saving.value = false
  }
}

const typeIconClass = (type) => {
  const classes = {
    note: 'bg-gray-100 text-gray-600',
    call: 'bg-green-100 text-green-600',
    email: 'bg-blue-100 text-blue-600',
    consultation: 'bg-purple-100 text-purple-600',
    order: 'bg-orange-100 text-orange-600',
    appointment: 'bg-teal-100 text-teal-600',
    support_chat: 'bg-pink-100 text-pink-600',
    other: 'bg-gray-100 text-gray-500',
  }
  return classes[type] || 'bg-gray-100 text-gray-500'
}

const typeIconPath = (type) => {
  const paths = {
    note: 'M11 5H6a2 2 0 00-2 2v11a2 2 0 002 2h11a2 2 0 002-2v-5m-1.414-9.414a2 2 0 112.828 2.828L11.828 15H9v-2.828l8.586-8.586z',
    call: 'M3 5a2 2 0 012-2h3.28a1 1 0 01.948.684l1.498 4.493a1 1 0 01-.502 1.21l-2.257 1.13a11.042 11.042 0 005.516 5.516l1.13-2.257a1 1 0 011.21-.502l4.493 1.498a1 1 0 01.684.949V19a2 2 0 01-2 2h-1C9.716 21 3 14.284 3 6V5z',
    email: 'M3 8l7.89 5.26a2 2 0 002.22 0L21 8M5 19h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v10a2 2 0 002 2z',
    consultation: 'M8 12h.01M12 12h.01M16 12h.01M21 12c0 4.418-4.03 8-9 8a9.863 9.863 0 01-4.255-.949L3 20l1.395-3.72C3.512 15.042 3 13.574 3 12c0-4.418 4.03-8 9-8s9 3.582 9 8z',
    order: 'M3 3h2l.4 2M7 13h10l4-8H5.4M7 13L5.4 5M7 13l-2.293 2.293c-.63.63-.184 1.707.707 1.707H17m0 0a2 2 0 100 4 2 2 0 000-4zm-8 2a2 2 0 100 4 2 2 0 000-4z',
    appointment: 'M8 7V3m8 4V3m-9 8h10M5 21h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v12a2 2 0 002 2z',
    support_chat: 'M18.364 5.636l-3.536 3.536m0 5.656l3.536 3.536M9.172 9.172L5.636 5.636m3.536 9.192l-3.536 3.536M21 12a9 9 0 11-18 0 9 9 0 0118 0zm-5 0a4 4 0 11-8 0 4 4 0 018 0z',
  }
  return paths[type] || paths.note
}

const formatType = (type) => type?.replace(/_/g, ' ').replace(/\b\w/g, l => l.toUpperCase()) || ''
const formatDate = (date) => date ? new Date(date).toLocaleDateString('en-US', { month: 'short', day: 'numeric', year: 'numeric', hour: '2-digit', minute: '2-digit' }) : ''

onMounted(() => loadTimeline())
</script>
