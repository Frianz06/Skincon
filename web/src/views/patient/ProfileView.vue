<template>
  <div class="pb-20 lg:pb-0 max-w-4xl mx-auto">
    <!-- Page Header -->
    <div class="mb-6">
      <h1 class="text-2xl font-bold text-gray-900">My Profile</h1>
      <p class="text-gray-500">Manage your account information and preferences</p>
    </div>

    <!-- Loading State -->
    <div v-if="loading" class="flex items-center justify-center py-16">
      <div class="animate-spin rounded-full h-10 w-10 border-b-2 border-blue-600"></div>
    </div>

    <div v-else class="space-y-6">
      <!-- Profile Header Card -->
      <div class="bg-white border border-gray-200 rounded-xl p-6">
        <div class="flex flex-col sm:flex-row items-center gap-6">
          <!-- Avatar -->
          <div class="relative">
            <div class="h-24 w-24 rounded-full bg-gradient-to-br from-blue-500 to-blue-600 flex items-center justify-center text-white text-3xl font-semibold overflow-hidden">
              <img
                v-if="user?.profile_photo_url || user?.avatar"
                :src="user.profile_photo_url || user.avatar"
                :alt="user.name"
                class="w-full h-full object-cover"
              />
              <span v-else>{{ getInitials(user?.name) }}</span>
            </div>
            <label class="absolute bottom-0 right-0 h-8 w-8 bg-white border border-gray-200 rounded-full flex items-center justify-center cursor-pointer hover:bg-gray-50 shadow-sm">
              <svg class="h-4 w-4 text-gray-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M3 9a2 2 0 012-2h.93a2 2 0 001.664-.89l.812-1.22A2 2 0 0110.07 4h3.86a2 2 0 011.664.89l.812 1.22A2 2 0 0018.07 7H19a2 2 0 012 2v9a2 2 0 01-2 2H5a2 2 0 01-2-2V9z" />
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 13a3 3 0 11-6 0 3 3 0 016 0z" />
              </svg>
              <input type="file" accept="image/*" @change="uploadAvatar" class="hidden" />
            </label>
          </div>
          
          <div class="text-center sm:text-left flex-1">
            <h2 class="text-xl font-semibold text-gray-900">{{ user?.name }}</h2>
            <p class="text-gray-500">{{ user?.email }}</p>
            <div class="mt-2 flex flex-wrap items-center justify-center sm:justify-start gap-2">
              <span class="px-3 py-1 bg-blue-100 text-blue-700 text-sm font-medium rounded-full">
                Patient
              </span>
              <span v-if="user?.email_verified_at" class="px-3 py-1 bg-green-100 text-green-700 text-sm font-medium rounded-full flex items-center gap-1">
                <svg class="h-4 w-4" fill="currentColor" viewBox="0 0 20 20">
                  <path fill-rule="evenodd" d="M10 18a8 8 0 100-16 8 8 0 000 16zm3.707-9.293a1 1 0 00-1.414-1.414L9 10.586 7.707 9.293a1 1 0 00-1.414 1.414l2 2a1 1 0 001.414 0l4-4z" clip-rule="evenodd" />
                </svg>
                Verified
              </span>
            </div>
          </div>
        </div>
      </div>

      <!-- Personal Information -->
      <div class="bg-white border border-gray-200 rounded-xl p-6">
        <div class="flex items-center justify-between mb-6">
          <h3 class="text-lg font-semibold text-gray-900">Personal Information</h3>
          <button
            v-if="!editingPersonal"
            @click="startEditingPersonal"
            class="text-blue-600 hover:text-blue-700 font-medium text-sm"
          >
            Edit
          </button>
        </div>

        <form v-if="editingPersonal" @submit.prevent="savePersonalInfo" class="space-y-4">
          <div class="grid grid-cols-1 sm:grid-cols-2 gap-4">
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-1">Full Name</label>
              <input
                v-model="personalForm.name"
                type="text"
                class="w-full px-4 py-2.5 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
                required
              />
            </div>
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-1">Phone Number</label>
              <input
                v-model="personalForm.phone_number"
                type="tel"
                placeholder="09XXXXXXXXX"
                maxlength="11"
                inputmode="numeric"
                @input="personalForm.phone_number = personalForm.phone_number.replace(/\D/g, '').slice(0, 11)"
                class="w-full px-4 py-2.5 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
              />
            </div>
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-1">Date of Birth</label>
              <input
                v-model="personalForm.date_of_birth"
                type="date"
                class="w-full px-4 py-2.5 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
              />
            </div>
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-1">Gender</label>
              <select
                v-model="personalForm.gender"
                class="w-full px-4 py-2.5 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
              >
                <option value="">Select gender</option>
                <option value="male">Male</option>
                <option value="female">Female</option>
                <option value="other">Other</option>
              </select>
            </div>
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-1">Educational Attainment</label>
              <select
                v-model="personalForm.educational_attainment"
                class="w-full px-4 py-2.5 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
              >
                <option value="">Select educational attainment</option>
                <option value="elementary">Elementary</option>
                <option value="high_school">High School</option>
                <option value="senior_high_school">Senior High School</option>
                <option value="vocational">Vocational</option>
                <option value="college">College</option>
                <option value="postgraduate">Postgraduate</option>
              </select>
            </div>
          </div>
          
          <div class="flex justify-end gap-3 pt-4">
            <button
              type="button"
              @click="cancelEditingPersonal"
              class="px-4 py-2 text-gray-600 hover:text-gray-800"
            >
              Cancel
            </button>
            <button
              type="submit"
              :disabled="savingPersonal"
              class="px-6 py-2 bg-blue-600 text-white font-medium rounded-lg hover:bg-blue-700 disabled:opacity-50"
            >
              {{ savingPersonal ? 'Saving...' : 'Save Changes' }}
            </button>
          </div>
        </form>

        <div v-else class="grid grid-cols-1 sm:grid-cols-2 gap-6">
          <div>
            <p class="text-sm text-gray-500">Full Name</p>
            <p class="font-medium text-gray-900">{{ user?.name || '-' }}</p>
          </div>
          <div>
            <p class="text-sm text-gray-500">Phone Number</p>
            <p class="font-medium text-gray-900">{{ user?.phone_number || '-' }}</p>
          </div>
          <div>
            <p class="text-sm text-gray-500">Date of Birth</p>
            <p class="font-medium text-gray-900">{{ user?.date_of_birth ? formatDate(user.date_of_birth) : '-' }}</p>
          </div>
          <div>
            <p class="text-sm text-gray-500">Gender</p>
            <p class="font-medium text-gray-900 capitalize">{{ user?.gender || '-' }}</p>
          </div>
          <div>
            <p class="text-sm text-gray-500">Educational Attainment</p>
            <p class="font-medium text-gray-900">{{ educationalAttainmentLabel }}</p>
          </div>
        </div>
      </div>

      <!-- Email & Security -->
      <div class="bg-white border border-gray-200 rounded-xl p-6">
        <h3 class="text-lg font-semibold text-gray-900 mb-6">Email & Security</h3>
        
        <div class="space-y-4">
          <div>
            <p class="text-sm text-gray-500">Email Address</p>
            <p class="font-medium text-gray-900">{{ user?.email }}</p>
          </div>
          
          <div class="pt-4 border-t border-gray-100">
            <button
              @click="showChangePassword = true"
              class="text-blue-600 hover:text-blue-700 font-medium"
            >
              Change Password
            </button>
          </div>
        </div>
      </div>

      <!-- Medical Information -->
      <div class="bg-white border border-gray-200 rounded-xl p-6">
        <div class="flex items-center justify-between mb-6">
          <h3 class="text-lg font-semibold text-gray-900">Medical Information</h3>
          <button
            v-if="!editingMedical"
            @click="startEditingMedical"
            class="text-blue-600 hover:text-blue-700 font-medium text-sm"
          >
            Edit
          </button>
        </div>

        <form v-if="editingMedical" @submit.prevent="saveMedicalInfo" class="space-y-4">
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Skin Type (Fitzpatrick Scale)</label>
            <select
              v-model="medicalForm.skin_type"
              class="w-full px-4 py-2.5 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
            >
              <option value="">Select your skin type</option>
              <option v-for="opt in skinTypeOptions" :key="opt.value" :value="opt.value">
                {{ opt.label }} — {{ opt.desc }}
              </option>
            </select>
            <p class="text-xs text-gray-400 mt-1">Helps us recommend the right products and services for your skin.</p>
          </div>
          <!-- Allergies Tags -->
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-2">Allergies</label>
            <div class="flex flex-wrap gap-2 mb-2">
              <button
                v-for="preset in allergyPresets"
                :key="preset"
                type="button"
                @click="toggleTag(preset, allergyTags)"
                :class="allergyTags.includes(preset)
                  ? 'bg-red-100 border-red-300 text-red-700'
                  : 'bg-gray-50 border-gray-200 text-gray-600 hover:bg-gray-100'"
                class="px-3 py-1.5 text-xs font-medium border rounded-full transition-colors"
              >
                {{ preset }}
              </button>
            </div>
            <div class="flex flex-wrap gap-1.5 mb-2" v-if="allergyTags.filter(t => !allergyPresets.includes(t)).length">
              <span v-for="tag in allergyTags.filter(t => !allergyPresets.includes(t))" :key="tag" class="inline-flex items-center gap-1 px-2.5 py-1 bg-red-50 text-red-700 text-xs font-medium rounded-full">
                {{ tag }}
                <button type="button" @click="removeTag(tag, allergyTags)" class="text-red-400 hover:text-red-600">
                  <svg class="h-3 w-3" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12" /></svg>
                </button>
              </span>
            </div>
            <div class="flex gap-2">
              <input
                v-model="customAllergyInput"
                type="text"
                placeholder="Add other allergy..."
                class="flex-1 px-3 py-2 text-sm border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
                @keydown.enter.prevent="addCustomAllergy"
              />
              <button type="button" @click="addCustomAllergy" class="px-3 py-2 text-sm bg-gray-100 text-gray-600 rounded-lg hover:bg-gray-200">Add</button>
            </div>
            <p class="text-xs text-gray-400 mt-1">Products containing these will be flagged by the recommendation system.</p>
          </div>

          <!-- Current Medications Tags -->
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-2">Current Medications</label>
            <div class="flex flex-wrap gap-2 mb-2">
              <button
                v-for="preset in medicationPresets"
                :key="preset"
                type="button"
                @click="toggleTag(preset, medicationTags)"
                :class="medicationTags.includes(preset)
                  ? 'bg-blue-100 border-blue-300 text-blue-700'
                  : 'bg-gray-50 border-gray-200 text-gray-600 hover:bg-gray-100'"
                class="px-3 py-1.5 text-xs font-medium border rounded-full transition-colors"
              >
                {{ preset }}
              </button>
            </div>
            <div class="flex flex-wrap gap-1.5 mb-2" v-if="medicationTags.filter(t => !medicationPresets.includes(t)).length">
              <span v-for="tag in medicationTags.filter(t => !medicationPresets.includes(t))" :key="tag" class="inline-flex items-center gap-1 px-2.5 py-1 bg-blue-50 text-blue-700 text-xs font-medium rounded-full">
                {{ tag }}
                <button type="button" @click="removeTag(tag, medicationTags)" class="text-blue-400 hover:text-blue-600">
                  <svg class="h-3 w-3" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12" /></svg>
                </button>
              </span>
            </div>
            <div class="flex gap-2">
              <input
                v-model="customMedicationInput"
                type="text"
                placeholder="Add other medication..."
                class="flex-1 px-3 py-2 text-sm border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
                @keydown.enter.prevent="addCustomMedication"
              />
              <button type="button" @click="addCustomMedication" class="px-3 py-2 text-sm bg-gray-100 text-gray-600 rounded-lg hover:bg-gray-200">Add</button>
            </div>
          </div>

          <!-- Skin Conditions Tags -->
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-2">Skin Conditions</label>
            <div class="flex flex-wrap gap-2 mb-2">
              <button
                v-for="preset in conditionPresets"
                :key="preset"
                type="button"
                @click="toggleTag(preset, conditionTags)"
                :class="conditionTags.includes(preset)
                  ? 'bg-green-100 border-green-300 text-green-700'
                  : 'bg-gray-50 border-gray-200 text-gray-600 hover:bg-gray-100'"
                class="px-3 py-1.5 text-xs font-medium border rounded-full transition-colors"
              >
                {{ preset }}
              </button>
            </div>
            <div class="flex flex-wrap gap-1.5 mb-2" v-if="conditionTags.filter(t => !conditionPresets.includes(t)).length">
              <span v-for="tag in conditionTags.filter(t => !conditionPresets.includes(t))" :key="tag" class="inline-flex items-center gap-1 px-2.5 py-1 bg-green-50 text-green-700 text-xs font-medium rounded-full">
                {{ tag }}
                <button type="button" @click="removeTag(tag, conditionTags)" class="text-green-400 hover:text-green-600">
                  <svg class="h-3 w-3" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12" /></svg>
                </button>
              </span>
            </div>
            <div class="flex gap-2">
              <input
                v-model="customConditionInput"
                type="text"
                placeholder="Add other condition..."
                class="flex-1 px-3 py-2 text-sm border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
                @keydown.enter.prevent="addCustomCondition"
              />
              <button type="button" @click="addCustomCondition" class="px-3 py-2 text-sm bg-gray-100 text-gray-600 rounded-lg hover:bg-gray-200">Add</button>
            </div>
            <p class="text-xs text-gray-400 mt-1">Used to match you with specialists and recommend suitable treatments.</p>
          </div>
          
          <div class="flex justify-end gap-3 pt-4">
            <button
              type="button"
              @click="cancelEditingMedical"
              class="px-4 py-2 text-gray-600 hover:text-gray-800"
            >
              Cancel
            </button>
            <button
              type="submit"
              :disabled="savingMedical"
              class="px-6 py-2 bg-blue-600 text-white font-medium rounded-lg hover:bg-blue-700 disabled:opacity-50"
            >
              {{ savingMedical ? 'Saving...' : 'Save Changes' }}
            </button>
          </div>
        </form>

        <div v-else class="space-y-4">
          <div>
            <p class="text-sm text-gray-500">Skin Type</p>
            <p class="font-medium text-gray-900">{{ getSkinTypeLabel((user?.patient || user?.patient_profile)?.skin_type) }}</p>
          </div>
          <div>
            <p class="text-sm text-gray-500 mb-1">Allergies</p>
            <div v-if="(user?.patient || user?.patient_profile)?.allergies" class="flex flex-wrap gap-1.5">
              <span v-for="tag in csvToTags((user?.patient || user?.patient_profile)?.allergies)" :key="tag" class="px-2.5 py-1 bg-red-50 text-red-700 text-xs font-medium rounded-full">{{ tag }}</span>
            </div>
            <p v-else class="font-medium text-gray-900">None specified</p>
          </div>
          <div>
            <p class="text-sm text-gray-500 mb-1">Current Medications</p>
            <div v-if="(user?.patient || user?.patient_profile)?.current_medications" class="flex flex-wrap gap-1.5">
              <span v-for="tag in csvToTags((user?.patient || user?.patient_profile)?.current_medications)" :key="tag" class="px-2.5 py-1 bg-blue-50 text-blue-700 text-xs font-medium rounded-full">{{ tag }}</span>
            </div>
            <p v-else class="font-medium text-gray-900">None specified</p>
          </div>
          <div>
            <p class="text-sm text-gray-500 mb-1">Skin Conditions</p>
            <div v-if="(user?.patient || user?.patient_profile)?.medical_conditions" class="flex flex-wrap gap-1.5">
              <span v-for="tag in csvToTags((user?.patient || user?.patient_profile)?.medical_conditions)" :key="tag" class="px-2.5 py-1 bg-green-50 text-green-700 text-xs font-medium rounded-full">{{ tag }}</span>
            </div>
            <p v-else class="font-medium text-gray-900">None specified</p>
          </div>
        </div>
      </div>

      <!-- Quick Links -->
      <div class="bg-white border border-gray-200 rounded-xl p-6">
        <h3 class="text-lg font-semibold text-gray-900 mb-4">Quick Links</h3>
        
        <div class="grid grid-cols-1 sm:grid-cols-2 gap-3">
          <router-link
            to="/address-book"
            class="flex items-center gap-3 p-4 border border-gray-200 rounded-xl hover:bg-gray-50"
          >
            <div class="h-10 w-10 rounded-full bg-blue-100 flex items-center justify-center">
              <svg class="h-5 w-5 text-blue-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17.657 16.657L13.414 20.9a1.998 1.998 0 01-2.827 0l-4.244-4.243a8 8 0 1111.314 0z" />
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 11a3 3 0 11-6 0 3 3 0 016 0z" />
              </svg>
            </div>
            <div>
              <p class="font-medium text-gray-900">Address Book</p>
              <p class="text-sm text-gray-500">Manage your shipping addresses</p>
            </div>
            <svg class="h-5 w-5 text-gray-400 ml-auto" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5l7 7-7 7" />
            </svg>
          </router-link>
          
          <router-link
            to="/medical-records"
            class="flex items-center gap-3 p-4 border border-gray-200 rounded-xl hover:bg-gray-50"
          >
            <div class="h-10 w-10 rounded-full bg-green-100 flex items-center justify-center">
              <svg class="h-5 w-5 text-green-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z" />
              </svg>
            </div>
            <div>
              <p class="font-medium text-gray-900">Medical Records</p>
              <p class="text-sm text-gray-500">View your consultation history</p>
            </div>
            <svg class="h-5 w-5 text-gray-400 ml-auto" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5l7 7-7 7" />
            </svg>
          </router-link>
          
          <router-link
            to="/settings"
            class="flex items-center gap-3 p-4 border border-gray-200 rounded-xl hover:bg-gray-50"
          >
            <div class="h-10 w-10 rounded-full bg-gray-100 flex items-center justify-center">
              <svg class="h-5 w-5 text-gray-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M10.325 4.317c.426-1.756 2.924-1.756 3.35 0a1.724 1.724 0 002.573 1.066c1.543-.94 3.31.826 2.37 2.37a1.724 1.724 0 001.065 2.572c1.756.426 1.756 2.924 0 3.35a1.724 1.724 0 00-1.066 2.573c.94 1.543-.826 3.31-2.37 2.37a1.724 1.724 0 00-2.572 1.065c-.426 1.756-2.924 1.756-3.35 0a1.724 1.724 0 00-2.573-1.066c-1.543.94-3.31-.826-2.37-2.37a1.724 1.724 0 00-1.065-2.572c-1.756-.426-1.756-2.924 0-3.35a1.724 1.724 0 001.066-2.573c-.94-1.543.826-3.31 2.37-2.37.996.608 2.296.07 2.572-1.065z" />
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 12a3 3 0 11-6 0 3 3 0 016 0z" />
              </svg>
            </div>
            <div>
              <p class="font-medium text-gray-900">Settings</p>
              <p class="text-sm text-gray-500">App preferences & notifications</p>
            </div>
            <svg class="h-5 w-5 text-gray-400 ml-auto" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5l7 7-7 7" />
            </svg>
          </router-link>
        </div>
      </div>

      <!-- Logout Button -->
      <div class="pb-6">
        <button
          @click="showLogoutConfirm = true"
          class="w-full px-6 py-3 border-2 border-red-500 text-red-500 font-medium rounded-xl hover:bg-red-50 flex items-center justify-center gap-2"
        >
          <svg class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17 16l4-4m0 0l-4-4m4 4H7m6 4v1a3 3 0 01-3 3H6a3 3 0 01-3-3V7a3 3 0 013-3h4a3 3 0 013 3v1" />
          </svg>
          Logout
        </button>
      </div>
    </div>

    <!-- Change Password Modal -->
    <div
      v-if="showChangePassword"
      class="fixed inset-0 bg-black/50 flex items-center justify-center z-50 p-4"
      @click.self="showChangePassword = false"
    >
      <div class="bg-white rounded-2xl max-w-md w-full p-6">
        <h3 class="text-xl font-semibold text-gray-900 mb-4">Change Password</h3>
        
        <form @submit.prevent="changePassword" class="space-y-4">
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Current Password</label>
            <input
              v-model="passwordForm.current_password"
              type="password"
              required
              class="w-full px-4 py-2.5 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
            />
          </div>
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">New Password</label>
            <input
              v-model="passwordForm.password"
              type="password"
              required
              minlength="8"
              class="w-full px-4 py-2.5 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
            />
          </div>
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Confirm New Password</label>
            <input
              v-model="passwordForm.password_confirmation"
              type="password"
              required
              class="w-full px-4 py-2.5 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
            />
          </div>
          
          <p v-if="passwordError" class="text-red-600 text-sm">{{ passwordError }}</p>
          
          <div class="flex justify-end gap-3 pt-4">
            <button
              type="button"
              @click="showChangePassword = false"
              class="px-4 py-2 text-gray-600 hover:text-gray-800"
            >
              Cancel
            </button>
            <button
              type="submit"
              :disabled="changingPassword"
              class="px-6 py-2 bg-blue-600 text-white font-medium rounded-lg hover:bg-blue-700 disabled:opacity-50"
            >
              {{ changingPassword ? 'Changing...' : 'Change Password' }}
            </button>
          </div>
        </form>
      </div>
    </div>

    <!-- Logout Confirmation Modal -->
    <div v-if="showLogoutConfirm" class="fixed inset-0 z-50 flex items-center justify-center">
      <div class="absolute inset-0 bg-black/50" @click="showLogoutConfirm = false"></div>
      <div class="relative bg-white rounded-xl p-6 w-full max-w-sm shadow-xl">
        <p class="text-gray-800 mb-4">Are you sure you want to logout?</p>
        <div class="flex justify-end gap-3">
          <button @click="showLogoutConfirm = false" class="px-4 py-2 text-gray-700 hover:bg-gray-100 rounded-lg">Cancel</button>
          <button @click="handleLogout" class="px-4 py-2 bg-red-600 text-white rounded-lg hover:bg-red-700">Logout</button>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, computed, onMounted } from 'vue'
import { useRouter } from 'vue-router'
import { useAuthStore } from '@/stores/auth'
import api from '@/services/api'
import { useToast } from '@/composables/useToast'

const router = useRouter()
const authStore = useAuthStore()
const toast = useToast()
const showLogoutConfirm = ref(false)

const user = ref(null)
const loading = ref(true)

// Personal info editing
const editingPersonal = ref(false)
const savingPersonal = ref(false)
const personalForm = ref({
  name: '',
  phone_number: '',
  date_of_birth: '',
  gender: '',
  educational_attainment: ''
})

const EDUCATIONAL_ATTAINMENT_LABELS = {
  elementary: 'Elementary',
  high_school: 'High School',
  senior_high_school: 'Senior High School',
  vocational: 'Vocational',
  college: 'College',
  postgraduate: 'Postgraduate'
}

const educationalAttainmentLabel = computed(() => {
  const p = user.value?.patient || user.value?.patient_profile
  return EDUCATIONAL_ATTAINMENT_LABELS[p?.educational_attainment] || '-'
})

// Medical info editing
const editingMedical = ref(false)
const savingMedical = ref(false)
const medicalForm = ref({
  skin_type: '',
  allergies: '',
  current_medications: '',
  medical_conditions: ''
})

// Tag-based selections for medical fields
const allergyTags = ref([])
const medicationTags = ref([])
const conditionTags = ref([])
const customAllergyInput = ref('')
const customMedicationInput = ref('')
const customConditionInput = ref('')

const allergyPresets = [
  'Penicillin', 'Sulfa Drugs', 'Latex', 'Iodine',
  'Retinoids', 'Salicylic Acid', 'Benzoyl Peroxide',
  'Hydroquinone', 'Fragrances', 'Nickel', 'Parabens', 'Formaldehyde'
]

const medicationPresets = [
  'Tretinoin', 'Isotretinoin', 'Adapalene', 'Metformin',
  'Hydrocortisone', 'Clindamycin', 'Doxycycline', 'Prednisone',
  'Tacrolimus', 'Methotrexate', 'Spironolactone'
]

const conditionPresets = [
  'Acne Vulgaris', 'Eczema', 'Psoriasis', 'Rosacea',
  'Contact Dermatitis', 'Seborrheic Dermatitis', 'Melasma',
  'Vitiligo', 'Hives (Urticaria)', 'Fungal Infection', 'Alopecia'
]

function toggleTag(tag, tagArray) {
  const idx = tagArray.indexOf(tag)
  if (idx >= 0) tagArray.splice(idx, 1)
  else tagArray.push(tag)
}

function addCustomAllergy() {
  const val = customAllergyInput.value.trim()
  if (val && !allergyTags.value.includes(val)) allergyTags.value.push(val)
  customAllergyInput.value = ''
}

function addCustomMedication() {
  const val = customMedicationInput.value.trim()
  if (val && !medicationTags.value.includes(val)) medicationTags.value.push(val)
  customMedicationInput.value = ''
}

function addCustomCondition() {
  const val = customConditionInput.value.trim()
  if (val && !conditionTags.value.includes(val)) conditionTags.value.push(val)
  customConditionInput.value = ''
}

function removeTag(tag, tagArray) {
  const idx = tagArray.indexOf(tag)
  if (idx >= 0) tagArray.splice(idx, 1)
}

function csvToTags(csv) {
  if (!csv) return []
  return csv.split(',').map(s => s.trim()).filter(Boolean)
}

function tagsToCsv(tags) {
  return tags.length > 0 ? tags.join(', ') : null
}

const skinTypeOptions = [
  { value: 'type_1', label: 'Type I - Very Fair', desc: 'Always burns, never tans' },
  { value: 'type_2', label: 'Type II - Fair', desc: 'Burns easily, tans minimally' },
  { value: 'type_3', label: 'Type III - Medium', desc: 'Burns moderately, tans gradually' },
  { value: 'type_4', label: 'Type IV - Olive', desc: 'Burns minimally, tans well' },
  { value: 'type_5', label: 'Type V - Brown', desc: 'Rarely burns, tans darkly' },
  { value: 'type_6', label: 'Type VI - Dark', desc: 'Never burns, deeply pigmented' },
]

// Password change
const showChangePassword = ref(false)
const changingPassword = ref(false)
const passwordError = ref('')
const passwordForm = ref({
  current_password: '',
  password: '',
  password_confirmation: ''
})

function getSkinTypeLabel(value) {
  if (!value) return 'Not specified'
  const opt = skinTypeOptions.find(o => o.value === value)
  return opt ? opt.label : value
}

function getInitials(name) {
  if (!name) return '?'
  return name.split(' ').map(n => n[0]).join('').toUpperCase().substring(0, 2)
}

function formatDate(dateStr) {
  return new Date(dateStr).toLocaleDateString('en-PH', {
    month: 'long',
    day: 'numeric',
    year: 'numeric'
  })
}

function startEditingPersonal() {
  const p = user.value?.patient || user.value?.patient_profile
  personalForm.value = {
    name: user.value?.name || '',
    phone_number: user.value?.phone_number || '',
    date_of_birth: user.value?.date_of_birth || '',
    gender: user.value?.gender || '',
    educational_attainment: p?.educational_attainment || ''
  }
  editingPersonal.value = true
}

function cancelEditingPersonal() {
  editingPersonal.value = false
}

function startEditingMedical() {
  const p = user.value?.patient || user.value?.patient_profile
  medicalForm.value = {
    skin_type: p?.skin_type || '',
    allergies: p?.allergies || '',
    current_medications: p?.current_medications || '',
    medical_conditions: p?.medical_conditions || ''
  }
  allergyTags.value = csvToTags(p?.allergies)
  medicationTags.value = csvToTags(p?.current_medications)
  conditionTags.value = csvToTags(p?.medical_conditions)
  customAllergyInput.value = ''
  customMedicationInput.value = ''
  customConditionInput.value = ''
  editingMedical.value = true
}

function cancelEditingMedical() {
  editingMedical.value = false
}

async function loadProfile() {
  try {
    loading.value = true
    const response = await api.get('/patient/profile')
    if (response.data.success) {
      user.value = response.data.data
    }
  } catch (err) {
    console.error('Failed to load profile:', err)
    user.value = authStore.user
  } finally {
    loading.value = false
  }
}

async function savePersonalInfo() {
  try {
    savingPersonal.value = true
    const response = await api.put('/patient/profile', personalForm.value)
    if (response.data.success) {
      const { educational_attainment, ...userFields } = personalForm.value
      const existingPatient = user.value?.patient || user.value?.patient_profile || {}
      user.value = {
        ...user.value,
        ...userFields,
        patient: { ...existingPatient, educational_attainment }
      }
      editingPersonal.value = false
    }
  } catch (err) {
    toast.error(err.response?.data?.message || 'Failed to save changes')
  } finally {
    savingPersonal.value = false
  }
}

async function saveMedicalInfo() {
  try {
    savingMedical.value = true
    // Convert tags to comma-separated strings
    medicalForm.value.allergies = tagsToCsv(allergyTags.value)
    medicalForm.value.current_medications = tagsToCsv(medicationTags.value)
    medicalForm.value.medical_conditions = tagsToCsv(conditionTags.value)
    const response = await api.put('/patient/profile/medical', medicalForm.value)
    if (response.data.success) {
      // Update both possible keys for compatibility
      const updated = response.data.data?.patient || medicalForm.value
      user.value.patient = { ...(user.value.patient || {}), ...updated }
      user.value.patient_profile = { ...(user.value.patient_profile || {}), ...updated }
      // Sync to auth store so other pages (e.g. Discover) see updated medical info
      if (authStore.user) {
        authStore.user.patient = { ...(authStore.user.patient || {}), ...updated }
        authStore.user.patient_profile = { ...(authStore.user.patient_profile || {}), ...updated }
        localStorage.setItem('user', JSON.stringify(authStore.user))
      }
      editingMedical.value = false
      toast.success('Medical information saved')
    }
  } catch (err) {
    toast.error(err.response?.data?.message || 'Failed to save changes')
  } finally {
    savingMedical.value = false
  }
}

async function uploadAvatar(event) {
  const file = event.target.files?.[0]
  if (!file) return
  
  const formData = new FormData()
  formData.append('photo', file)

  try {
    const response = await api.post('/patient/profile/avatar', formData, {
      headers: { 'Content-Type': 'multipart/form-data' }
    })
    if (response.data.success) {
      user.value.profile_photo_url = response.data.data.profile_photo_url
    }
  } catch (err) {
    toast.error(err.response?.data?.message || 'Failed to upload avatar')
  }
}

async function changePassword() {
  passwordError.value = ''
  
  if (passwordForm.value.password !== passwordForm.value.password_confirmation) {
    passwordError.value = 'Passwords do not match'
    return
  }
  
  try {
    changingPassword.value = true
    await api.put('/patient/profile/password', passwordForm.value)
    showChangePassword.value = false
    passwordForm.value = { current_password: '', password: '', password_confirmation: '' }
    toast.success('Password changed successfully')
  } catch (err) {
    passwordError.value = err.response?.data?.message || 'Failed to change password'
  } finally {
    changingPassword.value = false
  }
}

async function handleLogout() {
  showLogoutConfirm.value = false
  await authStore.logout()
  router.push('/login')
}

onMounted(() => {
  loadProfile()
})
</script>
