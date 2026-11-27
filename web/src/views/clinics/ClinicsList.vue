<template>
  <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-8">
    <!-- Header -->
    <div class="mb-8">
      <div class="flex justify-between items-center">
        <div>
          <h1 class="text-3xl font-bold text-gray-900">Clinics</h1>
          <p class="mt-2 text-sm text-gray-600">Manage clinic locations and information</p>
        </div>
        <router-link
          v-if="canManage"
          to="/clinics/create"
          class="inline-flex items-center px-4 py-2 bg-blue-600 hover:bg-blue-700 text-white font-medium rounded-lg transition-colors"
        >
          <svg class="w-5 h-5 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 4v16m8-8H4" />
          </svg>
          Add Clinic
        </router-link>
      </div>
    </div>

    <!-- Filters -->
    <div class="bg-white rounded-lg shadow-sm p-4 mb-6">
      <div class="grid grid-cols-1 md:grid-cols-4 gap-4">
        <!-- Search -->
        <div class="md:col-span-2">
          <label class="block text-sm font-medium text-gray-700 mb-1">Search</label>
          <input
            v-model="filters.search"
            @input="debouncedSearch"
            type="text"
            placeholder="Search by name, city, province..."
            class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent"
          />
        </div>

        <!-- City Filter -->
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-1">City</label>
          <select
            v-model="filters.city"
            @change="fetchClinics"
            class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent"
          >
            <option value="">All Cities</option>
            <option v-for="city in cities" :key="city" :value="city">{{ city }}</option>
          </select>
        </div>

        <!-- Status Filter -->
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-1">Status</label>
          <select
            v-model="filters.is_active"
            @change="fetchClinics"
            class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent"
          >
            <option value="">All</option>
            <option value="1">Active</option>
            <option value="0">Inactive</option>
          </select>
        </div>
      </div>
    </div>

    <!-- Clinics Table -->
    <div class="bg-white rounded-lg shadow-sm overflow-hidden">
      <div v-if="loading" class="p-8 text-center">
        <div class="inline-block animate-spin rounded-full h-8 w-8 border-b-2 border-blue-600"></div>
        <p class="mt-2 text-gray-600">Loading clinics...</p>
      </div>

      <div v-else-if="clinics.length === 0" class="p-8 text-center">
        <svg class="mx-auto h-12 w-12 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 21V5a2 2 0 00-2-2H7a2 2 0 00-2 2v16m14 0h2m-2 0h-5m-9 0H3m2 0h5M9 7h1m-1 4h1m4-4h1m-1 4h1m-5 10v-5a1 1 0 011-1h2a1 1 0 011 1v5m-4 0h4" />
        </svg>
        <h3 class="mt-2 text-sm font-medium text-gray-900">No clinics found</h3>
        <p class="mt-1 text-sm text-gray-500">Get started by creating a new clinic.</p>
        <div v-if="canManage" class="mt-6">
          <router-link
            to="/clinics/create"
            class="inline-flex items-center px-4 py-2 bg-blue-600 hover:bg-blue-700 text-white font-medium rounded-lg transition-colors"
          >
            <svg class="w-5 h-5 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 4v16m8-8H4" />
            </svg>
            Add Clinic
          </router-link>
        </div>
      </div>

      <table v-else class="min-w-full divide-y divide-gray-200">
        <thead class="bg-gray-50">
          <tr>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Clinic</th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Location</th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Contact</th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Plan</th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Status</th>
            <th v-if="canManage || canDelete" class="px-6 py-3 text-right text-xs font-medium text-gray-500 uppercase tracking-wider">Actions</th>
          </tr>
        </thead>
        <tbody class="bg-white divide-y divide-gray-200">
          <tr v-for="clinic in clinics" :key="clinic.id" class="hover:bg-gray-50">
            <td class="px-6 py-4">
              <div class="flex items-center">
                <img
                  v-if="clinic.logo_path"
                  :src="`${storageBaseURL}/${clinic.logo_path}`"
                  :alt="clinic.name"
                  class="h-10 w-10 rounded-full object-cover"
                />
                <div :class="clinic.logo_path ? 'ml-4' : ''">
                  <div class="text-sm font-medium text-gray-900">{{ clinic.name }}</div>
                  <div v-if="clinic.description" class="text-sm text-gray-500 truncate max-w-xs">{{ clinic.description }}</div>
                </div>
              </div>
            </td>
            <td class="px-6 py-4">
              <div class="text-sm text-gray-900">{{ clinic.city || 'N/A' }}</div>
              <div class="text-sm text-gray-500">{{ clinic.province || 'N/A' }}</div>
            </td>
            <td class="px-6 py-4">
              <div class="text-sm text-gray-900">{{ clinic.phone_number || 'N/A' }}</div>
              <div class="text-sm text-gray-500">{{ clinic.email || 'N/A' }}</div>
            </td>
            <td class="px-6 py-4">
              <span
                :class="{
                  'bg-gray-100 text-gray-800': clinic.subscription_plan === 'free',
                  'bg-blue-100 text-blue-800': clinic.subscription_plan === 'basic',
                  'bg-purple-100 text-purple-800': clinic.subscription_plan === 'premium'
                }"
                class="px-2 inline-flex text-xs leading-5 font-semibold rounded-full capitalize"
              >
                {{ clinic.subscription_plan || 'free' }}
              </span>
            </td>
            <td class="px-6 py-4">
              <!-- Approval status badge -->
              <span v-if="clinic.setup_status === 'pending_review'"
                class="px-2 inline-flex text-xs leading-5 font-semibold rounded-full bg-yellow-100 text-yellow-800">
                Pending Approval
              </span>
              <span v-else-if="clinic.setup_status === 'rejected'"
                class="px-2 inline-flex text-xs leading-5 font-semibold rounded-full bg-red-100 text-red-800"
                :title="clinic.rejection_reason || ''">
                Rejected
              </span>
              <span v-else
                :class="clinic.is_active ? 'bg-green-100 text-green-800' : 'bg-red-100 text-red-800'"
                class="px-2 inline-flex text-xs leading-5 font-semibold rounded-full">
                {{ clinic.is_active ? 'Active' : 'Inactive' }}
              </span>
              <!-- Rejection reason tooltip -->
              <p v-if="clinic.setup_status === 'rejected' && clinic.rejection_reason"
                class="text-xs text-red-500 mt-1 max-w-xs truncate" :title="clinic.rejection_reason">
                {{ clinic.rejection_reason }}
              </p>
            </td>
            <td v-if="canManage || canDelete" class="px-6 py-4 text-right text-sm font-medium space-x-2">
              <router-link
                v-if="canManage && (clinic.setup_status === 'approved' || clinic.setup_status === null)"
                :to="`/clinics/${clinic.id}/edit`"
                class="text-blue-600 hover:text-blue-900"
              >
                Edit
              </router-link>
              <span v-else-if="canManage" class="text-gray-400 cursor-not-allowed" title="Clinic must be approved before editing">
                Edit
              </span>
              <button
                v-if="canDelete"
                @click="confirmDelete(clinic)"
                class="text-red-600 hover:text-red-900"
              >
                Delete
              </button>
            </td>
          </tr>
        </tbody>
      </table>
    </div>

    <!-- Pagination -->
    <div v-if="clinics.length > 0" class="mt-6 flex items-center justify-between">
      <div class="text-sm text-gray-700">
        Showing {{ meta.from }} to {{ meta.to }} of {{ meta.total }} clinics
      </div>
      <div class="flex gap-2">
        <button
          @click="changePage(meta.current_page - 1)"
          :disabled="meta.current_page === 1"
          :class="meta.current_page === 1 ? 'opacity-50 cursor-not-allowed' : 'hover:bg-gray-100'"
          class="px-4 py-2 border border-gray-300 rounded-lg text-sm font-medium text-gray-700 bg-white transition-colors"
        >
          Previous
        </button>
        <button
          @click="changePage(meta.current_page + 1)"
          :disabled="meta.current_page === meta.last_page"
          :class="meta.current_page === meta.last_page ? 'opacity-50 cursor-not-allowed' : 'hover:bg-gray-100'"
          class="px-4 py-2 border border-gray-300 rounded-lg text-sm font-medium text-gray-700 bg-white transition-colors"
        >
          Next
        </button>
      </div>
    </div>

    <!-- Delete Confirmation Modal -->
    <Teleport to="body">
      <Transition
        enter-active-class="ease-out duration-300"
        enter-from-class="opacity-0"
        enter-to-class="opacity-100"
        leave-active-class="ease-in duration-200"
        leave-from-class="opacity-100"
        leave-to-class="opacity-0"
      >
        <div v-if="showDeleteModal" class="fixed inset-0 z-50 overflow-y-auto" aria-labelledby="modal-title" role="dialog" aria-modal="true">
          <div class="flex items-end justify-center min-h-screen pt-4 px-4 pb-20 text-center sm:block sm:p-0">
            <!-- Background backdrop -->
            <div class="fixed inset-0 bg-black/30 backdrop-blur-sm transition-opacity" @click="showDeleteModal = false" aria-hidden="true"></div>
            
            <!-- Center modal vertically -->
            <span class="hidden sm:inline-block sm:align-middle sm:h-screen" aria-hidden="true">&#8203;</span>
            
            <!-- Modal panel -->
            <div class="relative inline-block align-bottom bg-white rounded-lg text-left overflow-hidden shadow-xl transform transition-all sm:my-8 sm:align-middle sm:max-w-lg sm:w-full z-10">
              <div class="bg-white px-4 pt-5 pb-4 sm:p-6 sm:pb-4">
                <div class="sm:flex sm:items-start">
                  <div class="mx-auto flex-shrink-0 flex items-center justify-center h-12 w-12 rounded-full bg-red-100 sm:mx-0 sm:h-10 sm:w-10">
                    <svg class="h-6 w-6 text-red-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                      <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 9v2m0 4h.01m-6.938 4h13.856c1.54 0 2.502-1.667 1.732-3L13.732 4c-.77-1.333-2.694-1.333-3.464 0L3.34 16c-.77 1.333.192 3 1.732 3z" />
                    </svg>
                  </div>
                  <div class="mt-3 text-center sm:mt-0 sm:ml-4 sm:text-left">
                    <h3 class="text-lg leading-6 font-medium text-gray-900" id="modal-title">
                      Delete Clinic
                    </h3>
                    <div class="mt-2">
                      <p class="text-sm text-gray-500">
                        Are you sure you want to delete <span class="font-semibold">"{{ clinicToDelete?.name }}"</span>? This action cannot be undone.
                      </p>
                    </div>
                  </div>
                </div>
              </div>
              <div class="bg-gray-50 px-4 py-3 sm:px-6 sm:flex sm:flex-row-reverse">
                <button 
                  @click="deleteClinic" 
                  type="button"
                  class="w-full inline-flex justify-center rounded-md border border-transparent shadow-sm px-4 py-2 bg-red-600 text-base font-medium text-white hover:bg-red-700 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-red-500 sm:ml-3 sm:w-auto sm:text-sm"
                >
                  Delete
                </button>
                <button 
                  @click="showDeleteModal = false" 
                  type="button"
                  class="mt-3 w-full inline-flex justify-center rounded-md border border-gray-300 shadow-sm px-4 py-2 bg-white text-base font-medium text-gray-700 hover:bg-gray-50 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-indigo-500 sm:mt-0 sm:ml-3 sm:w-auto sm:text-sm"
                >
                  Cancel
                </button>
              </div>
            </div>
          </div>
        </div>
      </Transition>
    </Teleport>
  </div>
</template>

<script>
import clinicsApi from '@/services/clinics';
import { useToast } from '@/composables/useToast';
import { useAuthStore } from '@/stores/auth';

const toast = useToast();

export default {
  name: 'ClinicsList',
  computed: {
    canManage() {
      const auth = useAuthStore();
      if (auth.user?.access_level === 0) return true;
      const perms = auth.user?.permissions || [];
      return perms.includes('manage_clinic');
    },
    canDelete() {
      const auth = useAuthStore();
      if (auth.user?.access_level === 0) return true;
      return (auth.user?.roles || []).includes('platform_admin');
    },
  },
  data() {
    return {
      clinics: [],
      cities: [],
      loading: false,
      storageBaseURL: import.meta.env.VITE_STORAGE_BASE_URL || 'http://127.0.0.1:8000/storage',
      filters: {
        search: '',
        city: '',
        is_active: '',
        page: 1,
        per_page: 15,
      },
      meta: {
        current_page: 1,
        last_page: 1,
        from: 0,
        to: 0,
        total: 0,
      },
      showDeleteModal: false,
      clinicToDelete: null,
      searchDebounce: null,
    };
  },
  mounted() {
    this.fetchClinics();
    this.fetchCities();
  },
  methods: {
    async fetchClinics() {
      this.loading = true;
      try {
        const response = await clinicsApi.getClinics(this.filters);
        this.clinics = response.data.data;
        this.meta = response.data.meta;
      } catch (error) {
        console.error('Error fetching clinics:', error);
        toast.error('Failed to load clinics');
      } finally {
        this.loading = false;
      }
    },
    async fetchCities() {
      try {
        const response = await clinicsApi.getCities();
        this.cities = response.data.data;
      } catch (error) {
        console.error('Error fetching cities:', error);
      }
    },
    debouncedSearch() {
      clearTimeout(this.searchDebounce);
      this.searchDebounce = setTimeout(() => {
        this.filters.page = 1;
        this.fetchClinics();
      }, 500);
    },
    changePage(page) {
      if (page >= 1 && page <= this.meta.last_page) {
        this.filters.page = page;
        this.fetchClinics();
      }
    },
    confirmDelete(clinic) {
      this.clinicToDelete = clinic;
      this.showDeleteModal = true;
    },
    async deleteClinic() {
      try {
        await clinicsApi.deleteClinic(this.clinicToDelete.id);
        this.showDeleteModal = false;
        this.clinicToDelete = null;
        this.fetchClinics();
      } catch (error) {
        console.error('Error deleting clinic:', error);
        toast.error('Failed to delete clinic');
      }
    },
  },
};
</script>
