<template>
  <div class="max-w-4xl mx-auto px-4 sm:px-6 lg:px-8 py-8">
    <!-- Header -->
    <div class="mb-8">
      <router-link to="/clinics" class="text-blue-600 hover:text-blue-800 text-sm font-medium mb-4 inline-block">
        ← Back to Clinics
      </router-link>
      <h1 class="text-3xl font-bold text-gray-900">{{ isEdit ? 'Edit Clinic' : 'Add New Clinic' }}</h1>
    </div>

    <!-- Load Error -->
    <div v-if="loadError" class="bg-red-50 border border-red-200 rounded-xl p-6 text-center mb-6">
      <p class="text-red-600">{{ loadError }}</p>
      <button @click="fetchClinic" class="mt-4 text-blue-600 hover:underline">Try again</button>
    </div>

    <!-- Form -->
    <form v-else @submit.prevent="submitForm" class="bg-white rounded-lg shadow-sm p-6 space-y-6">
      <!-- Basic Information -->
      <div>
        <h2 class="text-lg font-semibold text-gray-900 mb-4">Basic Information</h2>
        
        <!-- Name -->
        <div class="mb-4">
          <label class="block text-sm font-medium text-gray-700 mb-1">Clinic Name *</label>
          <input
            v-model="form.name"
            type="text"
            required
            class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent"
          />
        </div>

        <!-- Description -->
        <div class="mb-4">
          <label class="block text-sm font-medium text-gray-700 mb-1">Description</label>
          <textarea
            v-model="form.description"
            rows="3"
            class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent"
          ></textarea>
        </div>

        <!-- Logo -->
        <div class="mb-4">
          <label class="block text-sm font-medium text-gray-700 mb-1">Logo</label>
          <div v-if="logoPreview || form.logo_path" class="mb-2">
            <img
              :src="logoPreview || `${storageBaseURL}/${form.logo_path}`"
              alt="Logo preview"
              class="h-20 w-20 object-cover rounded-lg"
            />
            <button
              v-if="logoPreview || form.logo_path"
              @click.prevent="removeLogo"
              type="button"
              class="mt-2 text-sm text-red-600 hover:text-red-800"
            >
              Remove Logo
            </button>
          </div>
          <input
            @change="handleLogoUpload"
            type="file"
            accept="image/jpeg,image/png,image/webp,image/avif"
            class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500"
          />
          <p class="text-xs text-gray-500 mt-1">Max 5MB. Supported: JPG, PNG, WEBP, AVIF</p>
        </div>
      </div>

      <!-- Contact Information -->
      <div>
        <h2 class="text-lg font-semibold text-gray-900 mb-4">Contact Information</h2>
        
        <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Email</label>
            <input
              v-model="form.email"
              type="email"
              class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent"
            />
          </div>
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Mobile Number</label>
            <input
              v-model="form.phone_number"
              type="tel"
              placeholder="09XXXXXXXXX"
              maxlength="11"
              inputmode="numeric"
              class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent"
            />
            <p class="text-xs text-gray-400 mt-1">11 digits, e.g. 09171234567</p>
          </div>
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">
              Landline <span class="text-gray-400 font-normal">(optional)</span>
            </label>
            <input
              v-model="form.landline_number"
              type="tel"
              placeholder="0464191234"
              maxlength="11"
              inputmode="numeric"
              class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent"
            />
            <p class="text-xs text-gray-400 mt-1">Area code + number, e.g. 046 419 1234</p>
          </div>
        </div>
      </div>

      <!-- Address -->
      <div>
        <h2 class="text-lg font-semibold text-gray-900 mb-4">Address</h2>
        
        <div class="mb-4">
          <label class="block text-sm font-medium text-gray-700 mb-1">Street Address</label>
          <textarea
            v-model="form.address"
            rows="2"
            class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent"
          ></textarea>
        </div>

        <div class="grid grid-cols-1 md:grid-cols-3 gap-4">
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">City *</label>
            <select
              v-model="form.city"
              @change="onCityChange"
              required
              class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent bg-white"
            >
              <option value="" disabled>Select a city</option>
              <option v-for="city in caviteCityOptions" :key="city" :value="city">{{ city }}</option>
            </select>
          </div>
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Province *</label>
            <input
              :value="form.province"
              type="text"
              readonly
              disabled
              class="w-full px-3 py-2 border border-gray-300 rounded-lg bg-gray-100 text-gray-600 cursor-not-allowed"
            />
            <p class="text-xs text-gray-500 mt-1">Only clinics in Cavite are supported.</p>
          </div>
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Postal Code *</label>
            <input
              v-model="form.postal_code"
              type="text"
              readonly
              class="w-full px-3 py-2 border border-gray-300 rounded-lg bg-gray-50 focus:ring-2 focus:ring-blue-500 focus:border-transparent"
            />
          </div>
        </div>

        <!-- Map Location Picker -->
        <div class="mt-6">
          <label class="block text-sm font-medium text-gray-700 mb-2">Pin Clinic Location on Map *</label>
          <LocationPicker v-model="mapCoords" />
          <p v-if="locationError" class="text-sm text-red-600 mt-2">{{ locationError }}</p>
        </div>
      </div>

      <!-- Settings -->
      <div>
        <h2 class="text-lg font-semibold text-gray-900 mb-4">Settings</h2>

        <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Subscription Plan</label>
            <select
              v-model="form.subscription_plan"
              class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent"
            >
              <option value="free">Free</option>
              <option value="basic">Basic</option>
              <option value="premium">Premium</option>
            </select>
          </div>
          <!-- Only super admin can toggle active status -->
          <div v-if="isSuperAdmin" class="flex items-center pt-6">
            <input
              v-model="form.is_active"
              type="checkbox"
              class="h-4 w-4 text-blue-600 focus:ring-blue-500 border-gray-300 rounded"
            />
            <label class="ml-2 block text-sm text-gray-900">Active</label>
          </div>
        </div>
      </div>

      <!-- Business Documents (only for owners creating new clinics) -->
      <div v-if="!isEdit && !isSuperAdmin">
        <h2 class="text-lg font-semibold text-gray-900 mb-4">Business Documents</h2>
        <p class="text-sm text-gray-500 mb-4">Upload your clinic's business documents for verification. Accepted formats: PDF, JPG, PNG (max 5MB each).</p>

        <div class="space-y-4">
          <!-- Business Registration / SEC Certificate -->
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">
              Business Registration / SEC Certificate <span class="text-red-500">*</span>
            </label>
            <input
              @change="handleDocumentUpload($event, 'business_permit')"
              type="file"
              accept=".pdf,.jpg,.jpeg,.png"
              class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500"
            />
            <p v-if="documentFiles.business_permit" class="text-xs text-green-600 mt-1">{{ documentFiles.business_permit.name }} selected</p>
          </div>

          <!-- Mayor's Permit / Business Permit -->
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">
              Mayor's Permit / Business Permit <span class="text-red-500">*</span>
            </label>
            <input
              @change="handleDocumentUpload($event, 'dti_registration')"
              type="file"
              accept=".pdf,.jpg,.jpeg,.png"
              class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500"
            />
            <p v-if="documentFiles.dti_registration" class="text-xs text-green-600 mt-1">{{ documentFiles.dti_registration.name }} selected</p>
          </div>

          <!-- BIR Registration -->
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">
              BIR Registration <span class="text-red-500">*</span>
            </label>
            <input
              @change="handleDocumentUpload($event, 'bir_registration')"
              type="file"
              accept=".pdf,.jpg,.jpeg,.png"
              class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500"
            />
            <p v-if="documentFiles.bir_registration" class="text-xs text-green-600 mt-1">{{ documentFiles.bir_registration.name }} selected</p>
          </div>

          <!-- DOH License to Operate (LTO) -->
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">
              DOH License to Operate (LTO) <span class="text-red-500">*</span>
            </label>
            <input
              @change="handleDocumentUpload($event, 'doh_lto')"
              type="file"
              accept=".pdf,.jpg,.jpeg,.png"
              class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500"
            />
            <p v-if="documentFiles.doh_lto" class="text-xs text-green-600 mt-1">{{ documentFiles.doh_lto.name }} selected</p>
          </div>
        </div>
        <p v-if="documentError" class="text-sm text-red-600 mt-2">{{ documentError }}</p>
      </div>

      <!-- Booking Policy (Edit Mode) -->
      <div v-if="isEdit" class="border-t border-gray-200 pt-6">
        <h3 class="text-lg font-semibold text-gray-900 mb-1">Booking Policy</h3>
        <p class="text-sm text-gray-500 mb-4">These rules are shown to patients before they book and are enforced automatically.</p>
        <div class="grid grid-cols-1 md:grid-cols-3 gap-4">
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Downpayment (%)</label>
            <input
              v-model.number="bookingPolicies.downpayment_percentage"
              type="number" min="0" max="100"
              class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500"
              placeholder="e.g., 30"
            />
            <p class="text-xs text-gray-400 mt-1">Set 0 to require no downpayment. Recommended: 20–30%.</p>
          </div>
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Min. Advance Booking (hours)</label>
            <input
              v-model.number="bookingPolicies.min_advance_booking_hours"
              type="number" min="0" max="720"
              class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500"
              placeholder="e.g., 2"
            />
          </div>
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Cancellation Window (hours)</label>
            <input
              v-model.number="bookingPolicies.cancellation_window_hours"
              type="number" min="0" max="720"
              class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500"
              placeholder="e.g., 24"
            />
            <p class="text-xs text-gray-400 mt-1">Patients cannot cancel within this window before the appointment.</p>
          </div>
        </div>
        <div class="mt-4">
          <label class="block text-sm font-medium text-gray-700 mb-1">Additional Policy Notes</label>
          <textarea
            v-model="bookingPolicies.policy_notes"
            rows="2"
            class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500"
            placeholder="e.g., Downpayments are non-refundable for no-shows."
          ></textarea>
        </div>
      </div>

      <!-- Owner Approval Notice (only for owners creating new clinics) -->
      <div v-if="!isEdit && !isSuperAdmin" class="flex items-start gap-3 p-4 bg-amber-50 border border-amber-200 rounded-lg">
        <svg class="h-5 w-5 text-amber-500 flex-shrink-0 mt-0.5" fill="none" viewBox="0 0 24 24" stroke="currentColor">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 9v2m0 4h.01m-6.938 4h13.856c1.54 0 2.502-1.667 1.732-2.5L13.732 4c-.77-.833-1.964-.833-2.732 0L4.082 16.5c-.77.833.192 2.5 1.732 2.5z" />
        </svg>
        <div>
          <p class="text-sm font-medium text-amber-800">Approval Required</p>
          <p class="text-xs text-amber-600 mt-1">
            New clinics require approval from the platform administrator before they become active.
            You will be notified once your clinic is approved.
          </p>
        </div>
      </div>

      <!-- Actions -->
      <div class="flex gap-4 pt-4">
        <button
          type="submit"
          :disabled="submitting"
          class="flex-1 px-6 py-3 bg-blue-600 text-white font-medium rounded-lg hover:bg-blue-700 transition-colors disabled:opacity-50 disabled:cursor-not-allowed"
        >
          {{ submitting ? 'Saving...' : (isEdit ? 'Update Clinic' : 'Create Clinic') }}
        </button>
        <router-link
          to="/clinics"
          class="flex-1 px-6 py-3 bg-gray-200 text-gray-700 font-medium rounded-lg hover:bg-gray-300 transition-colors text-center"
        >
          Cancel
        </router-link>
      </div>

      <!-- Delete Button (Edit Mode Only) -->
      <div v-if="isEdit" class="pt-4 border-t border-gray-200">
        <button
          @click.prevent="confirmDelete"
          type="button"
          class="px-6 py-2 bg-red-600 text-white font-medium rounded-lg hover:bg-red-700 transition-colors"
        >
          Delete Clinic
        </button>
      </div>
    </form>

    <!-- Delete Confirmation Modal -->
    <div v-if="showDeleteModal" class="fixed inset-0 z-50 overflow-y-auto" role="dialog" aria-modal="true" @keydown.esc="showDeleteModal = false">
      <div class="fixed inset-0 bg-black/50 backdrop-blur-sm" @click="showDeleteModal = false"></div>
      <div class="relative min-h-screen flex items-center justify-center p-4">
      <div class="relative bg-white rounded-xl shadow-xl p-6 w-full max-w-sm">
        <div class="mt-3 text-center">
          <div class="mx-auto flex items-center justify-center h-12 w-12 rounded-full bg-red-100">
            <svg class="h-6 w-6 text-red-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12" />
            </svg>
          </div>
          <h3 class="text-lg leading-6 font-medium text-gray-900 mt-4">Delete Clinic</h3>
          <div class="mt-2 px-7 py-3">
            <p class="text-sm text-gray-500">
              Are you sure you want to delete this clinic? This action cannot be undone.
            </p>
          </div>
          <div class="flex gap-4 px-4 py-3">
            <button
              @click="showDeleteModal = false"
              class="flex-1 px-4 py-2 bg-gray-300 text-gray-700 rounded-lg hover:bg-gray-400 transition-colors"
            >
              Cancel
            </button>
            <button
              @click="deleteClinic"
              class="flex-1 px-4 py-2 bg-red-600 text-white rounded-lg hover:bg-red-700 transition-colors"
            >
              Delete
            </button>
          </div>
        </div>
      </div>
      </div>
    </div>
  </div>
</template>

<script>
import clinicsApi from '@/services/clinics';
import { useToast } from '@/composables/useToast';
import { useAuthStore } from '@/stores/auth';
import LocationPicker from '@/components/map/LocationPicker.vue';
import {
  CAVITE_PROVINCE,
  CAVITE_CITIES,
  CAVITE_CITY_OPTIONS,
  isCaviteCity,
  getCavitePostalCode,
} from '@/constants/caviteCities';

const toast = useToast();

export default {
  name: 'ClinicForm',
  components: { LocationPicker },
  computed: {
    isSuperAdmin() {
      const auth = useAuthStore();
      return auth.user?.access_level === 0;
    },
    caviteCityOptions() {
      return CAVITE_CITY_OPTIONS;
    },
    mapCoords: {
      get() {
        return {
          lat: this.form.latitude != null ? Number(this.form.latitude) : null,
          lng: this.form.longitude != null ? Number(this.form.longitude) : null,
        };
      },
      set(val) {
        this.form.latitude = val?.lat ?? null;
        this.form.longitude = val?.lng ?? null;
        if (this.form.latitude != null && this.form.longitude != null) {
          this.locationError = '';
        }
      },
    },
  },
  data() {
    return {
      isEdit: false,
      submitting: false,
      showDeleteModal: false,
      loadError: null,
      logoPreview: null,
      logoFile: null,
      locationError: '',
      documentFiles: {
        business_permit: null,
        dti_registration: null,
        bir_registration: null,
        doh_lto: null,
      },
      documentError: '',
      storageBaseURL: import.meta.env.VITE_STORAGE_BASE_URL || 'http://127.0.0.1:8000/storage',
      form: {
        name: '',
        description: '',
        logo_path: '',
        email: '',
        phone_number: '',
        landline_number: '',
        address: '',
        city: '',
        province: CAVITE_PROVINCE,
        postal_code: '',
        latitude: null,
        longitude: null,
        subscription_plan: 'free',
        is_active: true,
      },
      bookingPolicies: {
        downpayment_percentage: 30,
        min_advance_booking_hours: 2,
        cancellation_window_hours: 24,
        policy_notes: '',
      },
    };
  },
  mounted() {
    if (this.$route.params.id) {
      this.isEdit = true;
      this.fetchClinic();
    }
  },
  methods: {
    async fetchClinic() {
      try {
        const response = await clinicsApi.getClinic(this.$route.params.id);
        const data = response.data.data;
        // Silently normalize legacy province to Cavite (readonly field enforces this going forward)
        this.form = {
          ...data,
          province: CAVITE_PROVINCE,
          latitude: data.latitude != null ? Number(data.latitude) : null,
          longitude: data.longitude != null ? Number(data.longitude) : null,
        };
        if (data.booking_policies) {
          this.bookingPolicies = { ...this.bookingPolicies, ...data.booking_policies };
        }
        // Normalize city/postal: valid Cavite city -> recompute postal from canonical map;
        // non-Cavite legacy city -> clear so owner must reselect from the dropdown.
        if (this.form.city) {
          if (isCaviteCity(this.form.city)) {
            this.form.postal_code = getCavitePostalCode(this.form.city);
          } else {
            this.form.city = '';
            this.form.postal_code = '';
          }
        }
      } catch (error) {
        console.error('Error fetching clinic:', error);
        this.loadError = error.response?.data?.message || 'Failed to load clinic';
      }
    },
    onCityChange() {
      this.form.postal_code = getCavitePostalCode(this.form.city);
    },
    handleDocumentUpload(event, fieldName) {
      const file = event.target.files[0];
      if (!file) return;
      if (file.size > 5 * 1024 * 1024) {
        this.documentError = `${file.name} exceeds 5MB limit.`;
        event.target.value = '';
        return;
      }
      this.documentError = '';
      this.documentFiles[fieldName] = file;
    },
    handleLogoUpload(event) {
      const file = event.target.files[0];
      if (file) {
        this.logoFile = file;
        const reader = new FileReader();
        reader.onload = (e) => {
          this.logoPreview = e.target.result;
        };
        reader.readAsDataURL(file);
      }
    },
    removeLogo() {
      this.logoFile = null;
      this.logoPreview = null;
      this.form.logo_path = '';
    },
    async submitForm() {
      // Frontend guards (backend enforces the same rules server-side)
      if (this.form.province !== CAVITE_PROVINCE) {
        toast.error('Invalid province.');
        return;
      }
      if (!isCaviteCity(this.form.city)) {
        toast.error('Please select a valid Cavite city.');
        return;
      }
      if (this.form.latitude == null || this.form.longitude == null) {
        this.locationError = 'Please pin your clinic location on the map before submitting.';
        toast.error(this.locationError);
        return;
      }
      this.locationError = '';

      // When an owner creates a clinic here (not edit), all three business documents are required.
      if (!this.isEdit && !this.isSuperAdmin) {
        const missing = [];
        if (!this.documentFiles.business_permit) missing.push('Business Registration / SEC Certificate');
        if (!this.documentFiles.dti_registration) missing.push("Mayor's Permit / Business Permit");
        if (!this.documentFiles.bir_registration) missing.push('BIR Registration');
        if (!this.documentFiles.doh_lto) missing.push('DOH License to Operate (LTO)');
        if (missing.length > 0) {
          this.documentError = `Please upload: ${missing.join(', ')}.`;
          toast.error(this.documentError);
          return;
        }
        this.documentError = '';
      }
      this.submitting = true;
      try {
        const formData = new FormData();
        
        // Laravel requires _method field for PUT with multipart/form-data
        if (this.isEdit) {
          formData.append('_method', 'PUT');
        }
        
        // Add all form fields
        Object.keys(this.form).forEach(key => {
          if (this.form[key] !== null && this.form[key] !== undefined && key !== 'logo_path' && key !== 'booking_policies') {
            if (key === 'is_active') {
              formData.append(key, this.form[key] ? '1' : '0');
            } else if (typeof this.form[key] === 'object') {
              // Skip nested objects/arrays that came from the API payload
            } else {
              formData.append(key, this.form[key]);
            }
          }
        });

        // Add booking policies (edit mode)
        if (this.isEdit) {
          Object.entries(this.bookingPolicies).forEach(([key, value]) => {
            if (value !== null && value !== undefined && value !== '') {
              formData.append(`booking_policies[${key}]`, value);
            }
          });
        }

        // Add logo file if selected
        if (this.logoFile) {
          formData.append('logo', this.logoFile);
        }

        // Add business documents (for new clinic registration)
        if (!this.isEdit) {
          if (this.documentFiles.business_permit) {
            formData.append('business_permit', this.documentFiles.business_permit);
          }
          if (this.documentFiles.dti_registration) {
            formData.append('dti_registration', this.documentFiles.dti_registration);
          }
          if (this.documentFiles.bir_registration) {
            formData.append('bir_registration', this.documentFiles.bir_registration);
          }
          if (this.documentFiles.doh_lto) {
            formData.append('doh_lto', this.documentFiles.doh_lto);
          }
        }

        if (this.isEdit) {
          await clinicsApi.updateClinic(this.$route.params.id, formData);
          toast.success('Clinic updated successfully.');
        } else {
          const res = await clinicsApi.createClinic(formData);
          if (res.data?.requires_approval) {
            toast.success('Clinic submitted for approval. You will be notified once approved.');
          } else {
            toast.success('Clinic created successfully.');
          }
        }

        this.$router.push('/clinics');
      } catch (error) {
        console.error('Error saving clinic:', error);
        toast.error(error.response?.data?.message || 'Failed to save clinic');
      } finally {
        this.submitting = false;
      }
    },
    confirmDelete() {
      this.showDeleteModal = true;
    },
    async deleteClinic() {
      try {
        await clinicsApi.deleteClinic(this.$route.params.id);
        this.$router.push('/clinics');
      } catch (error) {
        console.error('Error deleting clinic:', error);
        toast.error('Failed to delete clinic');
      }
    },
  },
};
</script>
