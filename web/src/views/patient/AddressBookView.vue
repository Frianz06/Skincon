<template>
  <div class="pb-20 lg:pb-0 max-w-4xl mx-auto">
    <!-- Page Header -->
    <div class="flex items-center justify-between mb-6">
      <div>
        <button @click="$router.push('/profile')" class="flex items-center text-gray-600 hover:text-gray-900 mb-2">
          <svg class="h-5 w-5 mr-1" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 19l-7-7 7-7" />
          </svg>
          Back to Profile
        </button>
        <h1 class="text-2xl font-bold text-gray-900">Address Book</h1>
        <p class="text-gray-500">Manage your shipping addresses</p>
      </div>
      <button
        @click="openAddModal"
        class="px-4 py-2.5 bg-blue-600 text-white font-medium rounded-xl hover:bg-blue-700 flex items-center gap-2"
      >
        <svg class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 4v16m8-8H4" />
        </svg>
        <span class="hidden sm:inline">Add Address</span>
      </button>
    </div>

    <!-- Loading State -->
    <div v-if="loading" class="flex items-center justify-center py-16">
      <div class="animate-spin rounded-full h-10 w-10 border-b-2 border-blue-600"></div>
    </div>

    <!-- Empty State -->
    <div v-else-if="addresses.length === 0" class="bg-white border border-gray-200 rounded-xl p-12 text-center">
      <div class="h-16 w-16 rounded-full bg-gray-100 flex items-center justify-center mx-auto mb-4">
        <svg class="h-8 w-8 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17.657 16.657L13.414 20.9a1.998 1.998 0 01-2.827 0l-4.244-4.243a8 8 0 1111.314 0z" />
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 11a3 3 0 11-6 0 3 3 0 016 0z" />
        </svg>
      </div>
      <h3 class="text-lg font-semibold text-gray-900 mb-2">No addresses yet</h3>
      <p class="text-gray-500 mb-6">Add your first address to get started</p>
      <button
        @click="openAddModal"
        class="px-6 py-2.5 bg-blue-600 text-white font-medium rounded-xl hover:bg-blue-700"
      >
        Add Address
      </button>
    </div>

    <!-- Address List -->
    <div v-else class="space-y-4">
      <div
        v-for="address in addresses"
        :key="address.id"
        class="bg-white border border-gray-200 rounded-xl p-6 relative"
      >
        <!-- Default Badge -->
        <div v-if="address.is_default" class="absolute top-4 right-4">
          <span class="px-3 py-1 bg-blue-100 text-blue-700 text-sm font-medium rounded-full">
            Default
          </span>
        </div>

        <div class="pr-24">
          <h3 class="font-semibold text-gray-900">{{ address.label || 'Address' }}</h3>
          <p class="text-gray-600 mt-1">{{ address.recipient_name }}</p>
          <p class="text-gray-600">{{ address.phone }}</p>
          <p class="text-gray-500 mt-2">
            {{ address.address_line }}<br />
            {{ address.city }}, {{ address.province }} {{ address.postal_code }}
          </p>
        </div>

        <!-- Actions -->
        <div class="flex items-center gap-4 mt-4 pt-4 border-t border-gray-100">
          <button
            v-if="!address.is_default"
            @click="setDefault(address.id)"
            :disabled="settingDefault === address.id"
            class="text-blue-600 hover:text-blue-700 text-sm font-medium"
          >
            {{ settingDefault === address.id ? 'Setting...' : 'Set as Default' }}
          </button>
          <button
            @click="openEditModal(address)"
            class="text-gray-600 hover:text-gray-900 text-sm font-medium"
          >
            Edit
          </button>
          <button
            @click="confirmDeleteAddress(address.id)"
            :disabled="deleting === address.id"
            class="text-red-600 hover:text-red-700 text-sm font-medium"
          >
            {{ deleting === address.id ? 'Deleting...' : 'Delete' }}
          </button>
        </div>
      </div>
    </div>

    <!-- Add/Edit Address Modal -->
    <div
      v-if="showModal"
      class="fixed inset-0 bg-black/50 flex items-center justify-center z-50 p-4"
      @click.self="closeModal"
    >
      <div class="bg-white rounded-2xl max-w-lg w-full p-6 max-h-[90vh] overflow-y-auto">
        <h3 class="text-xl font-semibold text-gray-900 mb-4">
          {{ editingAddress ? 'Edit Address' : 'Add New Address' }}
        </h3>

        <form @submit.prevent="saveAddress" class="space-y-4">
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Label (Optional)</label>
            <input
              v-model="form.label"
              type="text"
              placeholder="Home, Office, etc."
              class="w-full px-4 py-2.5 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
            />
          </div>

          <div class="grid grid-cols-1 sm:grid-cols-2 gap-4">
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-1">Full Name *</label>
              <input
                v-model="form.recipient_name"
                type="text"
                required
                class="w-full px-4 py-2.5 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
              />
            </div>
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-1">Phone Number *</label>
              <input
                v-model="form.phone"
                type="tel"
                required
                class="w-full px-4 py-2.5 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
              />
            </div>
          </div>

          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Street Address *</label>
            <input
              v-model="form.address_line"
              type="text"
              required
              placeholder="House/Unit No., Street, Building"
              class="w-full px-4 py-2.5 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
            />
          </div>

          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Barangay</label>
            <input
              v-model="form.barangay"
              type="text"
              class="w-full px-4 py-2.5 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
            />
          </div>

          <div class="grid grid-cols-1 sm:grid-cols-2 gap-4">
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-1">City/Municipality *</label>
              <input
                v-model="form.city"
                type="text"
                required
                class="w-full px-4 py-2.5 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
              />
            </div>
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-1">Province *</label>
              <input
                v-model="form.province"
                type="text"
                required
                class="w-full px-4 py-2.5 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
              />
            </div>
          </div>

          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">ZIP Code *</label>
            <input
              v-model="form.postal_code"
              type="text"
              required
              class="w-full max-w-[150px] px-4 py-2.5 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
            />
          </div>

          <div class="flex items-center gap-2">
            <input
              v-model="form.is_default"
              type="checkbox"
              id="is-default"
              class="h-4 w-4 text-blue-600 border-gray-300 rounded focus:ring-blue-500"
            />
            <label for="is-default" class="text-sm text-gray-700">Set as default address</label>
          </div>

          <div class="flex justify-end gap-3 pt-4">
            <button
              type="button"
              @click="closeModal"
              class="px-4 py-2 text-gray-600 hover:text-gray-800"
            >
              Cancel
            </button>
            <button
              type="submit"
              :disabled="saving"
              class="px-6 py-2.5 bg-blue-600 text-white font-medium rounded-lg hover:bg-blue-700 disabled:opacity-50"
            >
              {{ saving ? 'Saving...' : (editingAddress ? 'Save Changes' : 'Add Address') }}
            </button>
          </div>
        </form>
      </div>
    </div>

    <!-- Delete Confirmation Modal -->
    <div v-if="showDeleteConfirm" class="fixed inset-0 z-50 flex items-center justify-center">
      <div class="absolute inset-0 bg-black/50" @click="showDeleteConfirm = false"></div>
      <div class="relative bg-white rounded-xl p-6 w-full max-w-sm shadow-xl">
        <p class="text-gray-800 mb-4">Are you sure you want to delete this address?</p>
        <div class="flex justify-end gap-3">
          <button @click="showDeleteConfirm = false" class="px-4 py-2 text-gray-700 hover:bg-gray-100 rounded-lg">Cancel</button>
          <button @click="deleteAddress" class="px-4 py-2 bg-red-600 text-white rounded-lg hover:bg-red-700">Delete</button>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import api from '@/services/api'
import { useToast } from '@/composables/useToast'

const toast = useToast()
const addresses = ref([])
const loading = ref(true)
const saving = ref(false)
const showDeleteConfirm = ref(false)
const addressToDelete = ref(null)
const deleting = ref(null)
const settingDefault = ref(null)

const showModal = ref(false)
const editingAddress = ref(null)
const form = ref({
  label: '',
  name: '',
  phone: '',
  address_line: '',
  barangay: '',
  city: '',
  province: '',
  zip_code: '',
  is_default: false
})

function openAddModal() {
  editingAddress.value = null
  form.value = {
    label: '',
    recipient_name: '',
    phone: '',
    address_line: '',
    barangay: '',
    city: '',
    province: '',
    postal_code: '',
    is_default: addresses.value.length === 0
  }
  showModal.value = true
}

function openEditModal(address) {
  editingAddress.value = address
  form.value = {
    label: address.label || '',
    recipient_name: address.recipient_name,
    phone: address.phone,
    address_line: address.address_line,
    barangay: '', // Barangay is stored in address_line on backend
    city: address.city,
    province: address.province,
    postal_code: address.postal_code,
    is_default: address.is_default
  }
  showModal.value = true
}

function closeModal() {
  showModal.value = false
  editingAddress.value = null
}

async function loadAddresses() {
  try {
    loading.value = true
    const response = await api.get('/addresses')
    if (response.data.success) {
      addresses.value = response.data.data
    }
  } catch (err) {
    console.error('Failed to load addresses:', err)
  } finally {
    loading.value = false
  }
}

async function saveAddress() {
  try {
    saving.value = true
    
    // Prepare payload - Handle barangay concatenation
    const payload = { ...form.value }
    if (payload.barangay) {
      payload.address_line = `${payload.address_line}, ${payload.barangay}`
    }

    if (editingAddress.value) {
      const response = await api.put(`/addresses/${editingAddress.value.id}`, payload)
      if (response.data.success) {
        const index = addresses.value.findIndex(a => a.id === editingAddress.value.id)
        if (index !== -1) {
          addresses.value[index] = response.data.data
        }
        if (form.value.is_default) {
          addresses.value.forEach((a, i) => {
            if (i !== index) a.is_default = false
          })
        }
      }
    } else {
      const response = await api.post('/addresses', payload)
      if (response.data.success) {
        if (form.value.is_default) {
          addresses.value.forEach(a => a.is_default = false)
        }
        addresses.value.push(response.data.data)
      }
    }
    
    closeModal()
  } catch (err) {
    toast.error(err.response?.data?.message || 'Failed to save address')
  } finally {
    saving.value = false
  }
}

function confirmDeleteAddress(id) {
  addressToDelete.value = id
  showDeleteConfirm.value = true
}

async function deleteAddress() {
  const id = addressToDelete.value
  showDeleteConfirm.value = false
  try {
    deleting.value = id
    await api.delete(`/addresses/${id}`)
    addresses.value = addresses.value.filter(a => a.id !== id)
  } catch (err) {
    toast.error(err.response?.data?.message || 'Failed to delete address')
  } finally {
    deleting.value = null
  }
}

async function setDefault(id) {
  try {
    settingDefault.value = id
    const response = await api.post(`/addresses/${id}/default`)
    if (response.data.success) {
      addresses.value.forEach(a => {
        a.is_default = a.id === id
      })
    }
  } catch (err) {
    toast.error(err.response?.data?.message || 'Failed to set default address')
  } finally {
    settingDefault.value = null
  }
}

onMounted(() => {
  loadAddresses()
})
</script>
