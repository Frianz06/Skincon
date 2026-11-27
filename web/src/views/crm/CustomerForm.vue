<template>
  <div class="p-6">
    <div class="mb-6">
      <router-link to="/crm/customers" class="text-blue-600 hover:text-blue-800 text-sm mb-2 inline-flex items-center">
        <svg class="h-4 w-4 mr-1" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 19l-7-7 7-7" />
        </svg>
        Back to Customers
      </router-link>
      <h1 class="text-2xl font-bold text-gray-800 mt-2">{{ isEdit ? 'Edit Customer' : 'Add Customer' }}</h1>
    </div>

    <!-- Loading -->
    <div v-if="loading" class="flex justify-center py-12">
      <div class="animate-spin h-8 w-8 border-4 border-blue-500 rounded-full border-t-transparent"></div>
    </div>

    <!-- Form -->
    <div v-else class="bg-white rounded-lg shadow p-6">
      <div class="space-y-6">
        <!-- Name row -->
        <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">First Name *</label>
            <input v-model="form.first_name" type="text" placeholder="First name"
              class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent"
              :class="{ 'border-red-300': errors.first_name }" />
            <p v-if="errors.first_name" class="text-red-500 text-xs mt-1">{{ errors.first_name }}</p>
          </div>
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Last Name</label>
            <input v-model="form.last_name" type="text" placeholder="Last name"
              class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent" />
          </div>
        </div>

        <!-- Contact row -->
        <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Email</label>
            <input v-model="form.email" type="email" placeholder="email@example.com"
              class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent"
              :class="{ 'border-red-300': errors.email }" />
            <p v-if="errors.email" class="text-red-500 text-xs mt-1">{{ errors.email }}</p>
          </div>
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Phone</label>
            <input v-model="form.phone" type="text" placeholder="Phone number"
              class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent" />
          </div>
        </div>

        <!-- Classification row -->
        <div class="grid grid-cols-1 md:grid-cols-3 gap-4">
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Source</label>
            <select v-model="form.source" class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500">
              <option value="">Select source</option>
              <option value="walk_in">Walk In</option>
              <option value="online">Online</option>
              <option value="referral">Referral</option>
              <option value="social_media">Social Media</option>
              <option value="imported">Imported</option>
              <option value="other">Other</option>
            </select>
          </div>
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Segment</label>
            <select v-model="form.segment" class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500">
              <option value="">Select segment</option>
              <option value="new">New</option>
              <option value="regular">Regular</option>
              <option value="loyal">Loyal</option>
              <option value="vip">VIP</option>
            </select>
          </div>
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Status</label>
            <select v-model="form.status" class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500">
              <option value="active">Active</option>
              <option value="inactive">Inactive</option>
              <option value="churned">Churned</option>
            </select>
          </div>
        </div>

        <!-- Tags -->
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-1">Tags</label>
          <div class="flex flex-wrap gap-2">
            <label v-for="tag in allTags" :key="tag.id" class="inline-flex items-center space-x-1 cursor-pointer">
              <input type="checkbox" :value="tag.id" v-model="form.tag_ids" class="rounded border-gray-300 text-blue-600 focus:ring-blue-500" />
              <span class="text-sm text-gray-700">{{ tag.name }}</span>
            </label>
          </div>
          <p v-if="allTags.length === 0" class="text-sm text-gray-400 mt-1">No tags created yet</p>
        </div>

        <!-- Notes -->
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-1">Notes</label>
          <textarea v-model="form.notes" rows="3" placeholder="Additional notes..."
            class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent"></textarea>
        </div>

        <!-- Actions -->
        <div class="flex justify-end space-x-3 pt-4 border-t">
          <router-link to="/crm/customers" class="px-4 py-2 text-gray-600 border border-gray-300 rounded-lg hover:bg-gray-50">Cancel</router-link>
          <button @click="saveCustomer" :disabled="saving"
            class="px-4 py-2 bg-blue-600 text-white rounded-lg hover:bg-blue-700 disabled:opacity-50">
            {{ saving ? 'Saving...' : (isEdit ? 'Update' : 'Create') }}
          </button>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, reactive, computed, onMounted } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import { crmService } from '@/services/crm'
import { useToast } from '@/composables/useToast'

const route = useRoute()
const router = useRouter()
const toast = useToast()
const loading = ref(false)
const saving = ref(false)
const allTags = ref([])
const errors = reactive({})

const isEdit = computed(() => !!route.params.id)

const form = reactive({
  first_name: '',
  last_name: '',
  email: '',
  phone: '',
  source: '',
  segment: '',
  status: 'active',
  notes: '',
  tag_ids: [],
})

const loadCustomer = async () => {
  if (!isEdit.value) return
  loading.value = true
  try {
    const response = await crmService.getCustomer(route.params.id)
    const c = response.data
    Object.assign(form, {
      first_name: c.first_name || '',
      last_name: c.last_name || '',
      email: c.email || '',
      phone: c.phone || '',
      source: c.source || '',
      segment: c.segment || '',
      status: c.status || 'active',
      notes: c.notes || '',
      tag_ids: c.tags?.map(t => t.id) || [],
    })
  } catch (err) {
    toast.error(err.response?.data?.message || 'Failed to load customer')
    router.push('/crm/customers')
  } finally {
    loading.value = false
  }
}

const loadTags = async () => {
  try {
    const response = await crmService.getTags()
    allTags.value = response.data || []
  } catch (err) {
    console.error('Failed to load tags:', err)
  }
}

const validate = () => {
  Object.keys(errors).forEach(k => delete errors[k])
  if (!form.first_name?.trim()) errors.first_name = 'First name is required'
  if (form.email && !/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(form.email)) errors.email = 'Invalid email format'
  return Object.keys(errors).length === 0
}

const saveCustomer = async () => {
  if (!validate()) return
  saving.value = true
  try {
    if (isEdit.value) {
      await crmService.updateCustomer(route.params.id, form)
    } else {
      await crmService.createCustomer(form)
    }
    router.push('/crm/customers')
  } catch (err) {
    const msg = err.response?.data?.message || 'Failed to save'
    if (err.response?.data?.errors) {
      Object.assign(errors, err.response.data.errors)
    } else {
      toast.error(msg)
    }
  } finally {
    saving.value = false
  }
}

onMounted(() => { loadTags(); loadCustomer() })
</script>
