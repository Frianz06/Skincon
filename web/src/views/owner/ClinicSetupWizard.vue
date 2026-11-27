<template>
  <div class="min-h-screen bg-gray-50 py-8 px-4">
    <div class="max-w-3xl mx-auto">
      <!-- Header -->
      <div class="text-center mb-8">
        <h1 class="text-3xl font-bold text-gray-900">Set Up Your Clinic</h1>
        <p class="mt-2 text-gray-600">Complete these steps to get your clinic verified and active</p>
      </div>

      <!-- Progress Steps -->
      <div class="mb-8">
        <div class="flex items-center justify-center space-x-4">
          <template v-for="(step, index) in wizardSteps" :key="step.id">
            <div class="flex items-center">
              <div
                :class="[
                  'w-10 h-10 rounded-full flex items-center justify-center font-semibold text-sm transition-all',
                  currentStep > index
                    ? 'bg-green-600 text-white'
                    : currentStep === index
                      ? 'bg-blue-600 text-white ring-4 ring-blue-100'
                      : 'bg-gray-200 text-gray-500'
                ]"
              >
                <svg v-if="currentStep > index" class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7" />
                </svg>
                <span v-else>{{ index + 1 }}</span>
              </div>
              <span
                :class="[
                  'ml-2 text-sm font-medium hidden sm:inline',
                  currentStep >= index ? 'text-gray-900' : 'text-gray-500'
                ]"
              >
                {{ step.title }}
              </span>
            </div>
            <div
              v-if="index < wizardSteps.length - 1"
              :class="[
                'w-12 h-1 rounded-full mx-2',
                currentStep > index ? 'bg-green-600' : 'bg-gray-200'
              ]"
            ></div>
          </template>
        </div>
      </div>

      <!-- Loading State -->
      <div v-if="loading" class="bg-white rounded-2xl shadow-sm border border-gray-200 p-12 text-center">
        <div class="animate-spin rounded-full h-12 w-12 border-b-2 border-blue-600 mx-auto"></div>
        <p class="mt-4 text-gray-600">Loading...</p>
      </div>

      <!-- Pending Review State -->
      <div v-else-if="clinicStatus === 'pending_review'" class="bg-white rounded-2xl shadow-sm border border-gray-200 p-12 text-center">
        <div class="mx-auto h-20 w-20 bg-yellow-100 rounded-full flex items-center justify-center">
          <svg class="h-10 w-10 text-yellow-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8v4l3 3m6-3a9 9 0 11-18 0 9 9 0 0118 0z" />
          </svg>
        </div>
        <h2 class="mt-6 text-2xl font-bold text-gray-900">Under Review</h2>
        <p class="mt-2 text-gray-600 max-w-md mx-auto">
          Your clinic application has been submitted and is currently under review.
          We'll notify you via email once it's approved.
        </p>
        <p class="mt-4 text-sm text-gray-500">Submitted on: {{ formatDate(submittedAt) }}</p>
        <div class="mt-8">
          <router-link
            to="/clinic-pending"
            class="inline-flex items-center justify-center px-6 py-3 border border-transparent text-sm font-semibold rounded-lg text-white bg-blue-600 hover:bg-blue-700"
          >
            Go to Status Page
          </router-link>
        </div>
      </div>

      <!-- Approved State -->
      <div v-else-if="clinicStatus === 'approved'" class="bg-white rounded-2xl shadow-sm border border-gray-200 p-12 text-center">
        <div class="mx-auto h-20 w-20 bg-green-100 rounded-full flex items-center justify-center">
          <svg class="h-10 w-10 text-green-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z" />
          </svg>
        </div>
        <h2 class="mt-6 text-2xl font-bold text-gray-900">Clinic Approved!</h2>
        <p class="mt-2 text-gray-600 max-w-md mx-auto">
          Congratulations! Your clinic has been verified and is now active.
          You can start inviting team members and managing your clinic.
        </p>
        <div class="mt-8 flex flex-col sm:flex-row gap-4 justify-center">
          <router-link
            to="/hr/employees"
            class="inline-flex items-center justify-center px-6 py-3 border border-transparent text-sm font-semibold rounded-lg text-white bg-blue-600 hover:bg-blue-700"
          >
            Invite Employees
          </router-link>
          <router-link
            to="/dashboard"
            class="inline-flex items-center justify-center px-6 py-3 border border-gray-300 text-sm font-semibold rounded-lg text-gray-700 bg-white hover:bg-gray-50"
          >
            Go to Dashboard
          </router-link>
        </div>
      </div>

      <!-- Rejected State -->
      <div v-else-if="clinicStatus === 'rejected'" class="bg-white rounded-2xl shadow-sm border border-gray-200 p-12 text-center">
        <div class="mx-auto h-20 w-20 bg-red-100 rounded-full flex items-center justify-center">
          <svg class="h-10 w-10 text-red-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12" />
          </svg>
        </div>
        <h2 class="mt-6 text-2xl font-bold text-gray-900">Application Rejected</h2>
        <p class="mt-2 text-gray-600 max-w-md mx-auto">
          Unfortunately, your clinic application was not approved. Please review the reason below and resubmit.
        </p>
        <div v-if="rejectionReason" class="mt-4 bg-red-50 border border-red-200 rounded-lg p-4 text-left max-w-md mx-auto">
          <p class="text-sm font-medium text-red-800">Reason:</p>
          <p class="text-sm text-red-700 mt-1">{{ rejectionReason }}</p>
        </div>
        <button
          @click="resetSetup"
          class="mt-8 inline-flex items-center justify-center px-6 py-3 border border-transparent text-sm font-semibold rounded-lg text-white bg-blue-600 hover:bg-blue-700"
        >
          Resubmit Application
        </button>
      </div>

      <!-- Step Content -->
      <div v-else class="bg-white rounded-2xl shadow-sm border border-gray-200">
        <!-- Step 1: Clinic Information -->
        <div v-if="currentStep === 0" class="p-8">
          <h2 class="text-xl font-bold text-gray-900 mb-6">Clinic Information</h2>

          <form @submit.prevent="saveClinicInfo" class="space-y-6">
            <!-- Clinic Name -->
            <div>
              <label for="clinicName" class="block text-sm font-medium text-gray-700 mb-2">Clinic Name *</label>
              <input
                id="clinicName"
                v-model="clinicForm.name"
                type="text"
                required
                class="block w-full px-4 py-3 border border-gray-300 rounded-lg shadow-sm focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent"
                placeholder="Enter your clinic name"
              />
            </div>

            <!-- Description -->
            <div>
              <label for="description" class="block text-sm font-medium text-gray-700 mb-2">Description</label>
              <textarea
                id="description"
                v-model="clinicForm.description"
                rows="3"
                class="block w-full px-4 py-3 border border-gray-300 rounded-lg shadow-sm focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent"
                placeholder="Brief description of your clinic"
              ></textarea>
            </div>

            <!-- Address -->
            <div>
              <label for="address" class="block text-sm font-medium text-gray-700 mb-2">Address *</label>
              <textarea
                id="address"
                v-model="clinicForm.address"
                rows="2"
                required
                class="block w-full px-4 py-3 border border-gray-300 rounded-lg shadow-sm focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent"
                placeholder="Full clinic address"
              ></textarea>
            </div>

            <div class="grid grid-cols-1 md:grid-cols-3 gap-6">
              <!-- City -->
              <div>
                <label for="city" class="block text-sm font-medium text-gray-700 mb-2">City *</label>
                <select
                  id="city"
                  v-model="clinicForm.city"
                  @change="onCityChange"
                  required
                  class="block w-full px-4 py-3 border border-gray-300 rounded-lg shadow-sm focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent bg-white"
                >
                  <option value="" disabled>Select a city</option>
                  <option v-for="city in caviteCityOptions" :key="city" :value="city">{{ city }}</option>
                </select>
              </div>

              <!-- Province (locked to Cavite) -->
              <div>
                <label for="province" class="block text-sm font-medium text-gray-700 mb-2">Province *</label>
                <input
                  id="province"
                  :value="clinicForm.province"
                  type="text"
                  readonly
                  disabled
                  class="block w-full px-4 py-3 border border-gray-300 rounded-lg shadow-sm bg-gray-100 text-gray-600 cursor-not-allowed"
                />
                <p class="text-xs text-gray-500 mt-1">Only Cavite is supported.</p>
              </div>

              <!-- Postal Code (auto-filled) -->
              <div>
                <label for="postal_code" class="block text-sm font-medium text-gray-700 mb-2">Postal Code *</label>
                <input
                  id="postal_code"
                  v-model="clinicForm.postal_code"
                  type="text"
                  readonly
                  class="block w-full px-4 py-3 border border-gray-300 rounded-lg shadow-sm bg-gray-50 focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent"
                  placeholder="Auto-filled from city"
                />
              </div>
            </div>

            <!-- Map Location Picker -->
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">Pin Clinic Location on Map *</label>
              <LocationPicker v-model="mapCoords" />
              <p v-if="locationError" class="text-sm text-red-600 mt-2">{{ locationError }}</p>
            </div>

            <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
              <!-- Mobile -->
              <div>
                <label for="phone" class="block text-sm font-medium text-gray-700 mb-2">Mobile Number *</label>
                <input
                  id="phone"
                  v-model="clinicForm.phone"
                  type="tel"
                  required
                  maxlength="11"
                  inputmode="numeric"
                  class="block w-full px-4 py-3 border border-gray-300 rounded-lg shadow-sm focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent"
                  placeholder="09XXXXXXXXX"
                />
                <p class="text-xs text-gray-400 mt-1">11 digits, e.g. 09171234567</p>
              </div>

              <!-- Landline (optional) -->
              <div>
                <label for="landline" class="block text-sm font-medium text-gray-700 mb-2">
                  Landline <span class="text-gray-400 font-normal">(optional)</span>
                </label>
                <input
                  id="landline"
                  v-model="clinicForm.landline"
                  type="tel"
                  maxlength="11"
                  inputmode="numeric"
                  class="block w-full px-4 py-3 border border-gray-300 rounded-lg shadow-sm focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent"
                  placeholder="0464191234"
                />
                <p class="text-xs text-gray-400 mt-1">Area code + number, e.g. 046 419 1234</p>
              </div>

              <!-- Email -->
              <div>
                <label for="email" class="block text-sm font-medium text-gray-700 mb-2">Clinic Email *</label>
                <input
                  id="email"
                  v-model="clinicForm.email"
                  type="email"
                  required
                  class="block w-full px-4 py-3 border border-gray-300 rounded-lg shadow-sm focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent"
                  placeholder="clinic@example.com"
                />
              </div>
            </div>

            <!-- Clinic Logo -->
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">Clinic Logo</label>
              <div class="flex items-center gap-4">
                <div
                  v-if="clinicForm.logoPreview"
                  class="h-20 w-20 rounded-lg overflow-hidden bg-gray-100 flex items-center justify-center"
                >
                  <img :src="clinicForm.logoPreview" alt="Logo preview" class="h-full w-full object-cover" />
                </div>
                <div
                  v-else
                  class="h-20 w-20 rounded-lg bg-gray-100 flex items-center justify-center"
                >
                  <svg class="h-8 w-8 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 16l4.586-4.586a2 2 0 012.828 0L16 16m-2-2l1.586-1.586a2 2 0 012.828 0L20 14m-6-6h.01M6 20h12a2 2 0 002-2V6a2 2 0 00-2-2H6a2 2 0 00-2 2v12a2 2 0 002 2z" />
                  </svg>
                </div>
                <label class="cursor-pointer">
                  <span class="px-4 py-2 border border-gray-300 rounded-lg text-sm font-medium text-gray-700 hover:bg-gray-50">
                    {{ clinicForm.logoPreview ? 'Change Logo' : 'Upload Logo' }}
                  </span>
                  <input type="file" accept="image/*" class="hidden" @change="handleLogoUpload" />
                </label>
              </div>
            </div>

            <!-- Error Message -->
            <div v-if="error" class="rounded-lg bg-red-50 border border-red-200 p-4">
              <p class="text-sm text-red-800">{{ error }}</p>
            </div>

            <div class="flex justify-end">
              <button
                type="submit"
                :disabled="saving"
                class="px-6 py-3 border border-transparent text-sm font-semibold rounded-lg text-white bg-blue-600 hover:bg-blue-700 disabled:opacity-50"
              >
                {{ saving ? 'Saving...' : 'Save & Continue' }}
              </button>
            </div>
          </form>
        </div>

        <!-- Step 2: Business Documents -->
        <div v-if="currentStep === 1" class="p-8">
          <h2 class="text-xl font-bold text-gray-900 mb-2">Business Documents</h2>
          <p class="text-gray-600 mb-6">Upload your business registration and permit documents for verification.</p>

          <form @submit.prevent="uploadDocuments" class="space-y-6">
            <!-- Business Registration -->
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">Business Registration / SEC Certificate *</label>
              <div
                class="border-2 border-dashed border-gray-300 rounded-lg p-6 text-center hover:border-blue-400 transition cursor-pointer"
                @click="$refs.businessRegInput.click()"
              >
                <input
                  type="file"
                  ref="businessRegInput"
                  accept=".pdf,.jpg,.jpeg,.png"
                  class="hidden"
                  @change="handleDocumentUpload($event, 'businessRegistration')"
                />
                <div v-if="documents.businessRegistration">
                  <svg class="mx-auto h-10 w-10 text-green-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z" />
                  </svg>
                  <p class="mt-2 text-sm text-gray-700">{{ documents.businessRegistration.name }}</p>
                  <p class="text-xs text-gray-500">Click to replace</p>
                </div>
                <div v-else>
                  <svg class="mx-auto h-10 w-10 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M7 16a4 4 0 01-.88-7.903A5 5 0 1115.9 6L16 6a5 5 0 011 9.9M15 13l-3-3m0 0l-3 3m3-3v12" />
                  </svg>
                  <p class="mt-2 text-sm text-gray-600">Click to upload or drag and drop</p>
                  <p class="text-xs text-gray-500">PDF, JPG, PNG up to 5MB</p>
                </div>
              </div>
            </div>

            <!-- Mayor's Permit -->
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">Mayor's Permit / Business Permit *</label>
              <div
                class="border-2 border-dashed border-gray-300 rounded-lg p-6 text-center hover:border-blue-400 transition cursor-pointer"
                @click="$refs.permitInput.click()"
              >
                <input
                  type="file"
                  ref="permitInput"
                  accept=".pdf,.jpg,.jpeg,.png"
                  class="hidden"
                  @change="handleDocumentUpload($event, 'permit')"
                />
                <div v-if="documents.permit">
                  <svg class="mx-auto h-10 w-10 text-green-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z" />
                  </svg>
                  <p class="mt-2 text-sm text-gray-700">{{ documents.permit.name }}</p>
                  <p class="text-xs text-gray-500">Click to replace</p>
                </div>
                <div v-else>
                  <svg class="mx-auto h-10 w-10 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M7 16a4 4 0 01-.88-7.903A5 5 0 1115.9 6L16 6a5 5 0 011 9.9M15 13l-3-3m0 0l-3 3m3-3v12" />
                  </svg>
                  <p class="mt-2 text-sm text-gray-600">Click to upload or drag and drop</p>
                  <p class="text-xs text-gray-500">PDF, JPG, PNG up to 5MB</p>
                </div>
              </div>
            </div>

            <!-- BIR Registration (Required) -->
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">BIR Registration *</label>
              <div
                class="border-2 border-dashed border-gray-300 rounded-lg p-6 text-center hover:border-blue-400 transition cursor-pointer"
                @click="$refs.birInput.click()"
              >
                <input
                  type="file"
                  ref="birInput"
                  accept=".pdf,.jpg,.jpeg,.png"
                  class="hidden"
                  @change="handleDocumentUpload($event, 'bir')"
                />
                <div v-if="documents.bir">
                  <svg class="mx-auto h-10 w-10 text-green-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z" />
                  </svg>
                  <p class="mt-2 text-sm text-gray-700">{{ documents.bir.name }}</p>
                  <p class="text-xs text-gray-500">Click to replace</p>
                </div>
                <div v-else>
                  <svg class="mx-auto h-10 w-10 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M7 16a4 4 0 01-.88-7.903A5 5 0 1115.9 6L16 6a5 5 0 011 9.9M15 13l-3-3m0 0l-3 3m3-3v12" />
                  </svg>
                  <p class="mt-2 text-sm text-gray-600">Click to upload or drag and drop</p>
                  <p class="text-xs text-gray-500">PDF, JPG, PNG up to 5MB</p>
                </div>
              </div>
            </div>

            <!-- DOH License to Operate (LTO) (Required) -->
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">DOH License to Operate (LTO) *</label>
              <div
                class="border-2 border-dashed border-gray-300 rounded-lg p-6 text-center hover:border-blue-400 transition cursor-pointer"
                @click="$refs.dohLtoInput.click()"
              >
                <input
                  type="file"
                  ref="dohLtoInput"
                  accept=".pdf,.jpg,.jpeg,.png"
                  class="hidden"
                  @change="handleDocumentUpload($event, 'dohLto')"
                />
                <div v-if="documents.dohLto">
                  <svg class="mx-auto h-10 w-10 text-green-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z" />
                  </svg>
                  <p class="mt-2 text-sm text-gray-700">{{ documents.dohLto.name }}</p>
                  <p class="text-xs text-gray-500">Click to replace</p>
                </div>
                <div v-else>
                  <svg class="mx-auto h-10 w-10 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M7 16a4 4 0 01-.88-7.903A5 5 0 1115.9 6L16 6a5 5 0 011 9.9M15 13l-3-3m0 0l-3 3m3-3v12" />
                  </svg>
                  <p class="mt-2 text-sm text-gray-600">Click to upload or drag and drop</p>
                  <p class="text-xs text-gray-500">PDF, JPG, PNG up to 5MB</p>
                </div>
              </div>
            </div>

            <!-- Error Message -->
            <div v-if="error" class="rounded-lg bg-red-50 border border-red-200 p-4">
              <p class="text-sm text-red-800">{{ error }}</p>
            </div>

            <div class="flex justify-between">
              <button
                type="button"
                @click="currentStep = 0"
                class="px-6 py-3 border border-gray-300 text-sm font-semibold rounded-lg text-gray-700 bg-white hover:bg-gray-50"
              >
                Back
              </button>
              <button
                type="submit"
                :disabled="saving || !documents.businessRegistration || !documents.permit || !documents.bir || !documents.dohLto"
                class="px-6 py-3 border border-transparent text-sm font-semibold rounded-lg text-white bg-blue-600 hover:bg-blue-700 disabled:opacity-50"
              >
                {{ saving ? 'Uploading...' : 'Save & Continue' }}
              </button>
            </div>
          </form>
        </div>

        <!-- Step 3: Dermatologist Credentials (conditional) -->
        <div v-if="currentStep === dermCredentialsStepIndex && isAlsoDermatologist" class="p-8">
          <h2 class="text-xl font-bold text-gray-900 mb-2">Dermatologist Credentials</h2>
          <p class="text-gray-600 mb-6">Since you're also a licensed dermatologist, please provide your professional credentials.</p>

          <form @submit.prevent="saveDermatologistCredentials" class="space-y-6">
            <!-- Professional Information -->
            <div>
              <h3 class="font-semibold text-gray-900 mb-4">Professional Information</h3>
              <div class="space-y-4">
                <div>
                  <label class="block text-sm font-medium text-gray-700 mb-2">PRC License Number *</label>
                  <input
                    v-model="dermForm.prcLicenseNumber"
                    type="text"
                    required
                    placeholder="e.g., 0012345"
                    class="block w-full px-4 py-3 border border-gray-300 rounded-lg shadow-sm focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent"
                  />
                </div>

                <div>
                  <label class="block text-sm font-medium text-gray-700 mb-2">Medical License Number *</label>
                  <input
                    v-model="dermForm.medicalLicenseNumber"
                    type="text"
                    required
                    placeholder="e.g., ML-0012345"
                    class="block w-full px-4 py-3 border border-gray-300 rounded-lg shadow-sm focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent"
                  />
                </div>

                <div>
                  <label class="block text-sm font-medium text-gray-700 mb-2">Government ID Number *</label>
                  <input
                    v-model="dermForm.govIdNumber"
                    type="text"
                    required
                    placeholder="e.g., 1234-5678-9012"
                    class="block w-full px-4 py-3 border border-gray-300 rounded-lg shadow-sm focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent"
                  />
                </div>

                <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
                  <div>
                    <label class="block text-sm font-medium text-gray-700 mb-2">Years of Experience *</label>
                    <input
                      v-model="dermForm.yearsOfExperience"
                      type="number"
                      required
                      min="0"
                      max="60"
                      placeholder="0"
                      class="block w-full px-4 py-3 border border-gray-300 rounded-lg shadow-sm focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent"
                    />
                  </div>

                  <div>
                    <label class="block text-sm font-medium text-gray-700 mb-2">Consultation Fee (PHP) *</label>
                    <input
                      v-model="dermForm.consultationFee"
                      type="number"
                      required
                      min="0"
                      step="0.01"
                      placeholder="500.00"
                      class="block w-full px-4 py-3 border border-gray-300 rounded-lg shadow-sm focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent"
                    />
                  </div>
                </div>
              </div>
            </div>

            <!-- Specializations -->
            <div>
              <h3 class="font-semibold text-gray-900 mb-2">Specializations *</h3>
              <p class="text-sm text-gray-500 mb-3">Select your areas of expertise (at least one)</p>
              <div class="grid grid-cols-1 sm:grid-cols-2 gap-2">
                <label
                  v-for="spec in availableSpecializations"
                  :key="spec"
                  class="flex items-center gap-2 px-3 py-2 rounded-lg border cursor-pointer transition-all text-sm"
                  :class="[
                    dermForm.specializations.includes(spec)
                      ? 'bg-blue-50 border-blue-300 text-blue-700'
                      : 'bg-white border-gray-200 text-gray-700 hover:border-gray-300'
                  ]"
                >
                  <input
                    type="checkbox"
                    :value="spec"
                    v-model="dermForm.specializations"
                    class="w-4 h-4 text-blue-600 border-gray-300 rounded focus:ring-blue-500"
                  />
                  {{ spec }}
                </label>
                <!-- Custom specializations -->
                <label
                  v-for="(spec, idx) in customSpecializations"
                  :key="'custom-' + idx"
                  class="flex items-center gap-2 px-3 py-2 rounded-lg border transition-all text-sm bg-blue-50 border-blue-300 text-blue-700"
                >
                  <input type="checkbox" checked disabled class="w-4 h-4 text-blue-600 border-gray-300 rounded" />
                  {{ spec }}
                  <button type="button" @click="removeCustomSpecialization(idx)" class="ml-auto text-red-400 hover:text-red-600">
                    <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12"/></svg>
                  </button>
                </label>
              </div>
              <!-- Add custom specialization -->
              <div class="mt-3 flex gap-2">
                <input
                  v-model="customSpecInput"
                  type="text"
                  placeholder="Add custom specialization..."
                  class="flex-1 px-3 py-2 border border-gray-300 rounded-lg text-sm focus:ring-2 focus:ring-blue-500 focus:border-transparent"
                  @keyup.enter="addCustomSpecialization"
                />
                <button
                  type="button"
                  @click="addCustomSpecialization"
                  :disabled="!customSpecInput.trim()"
                  class="px-4 py-2 bg-blue-600 text-white text-sm rounded-lg hover:bg-blue-700 disabled:opacity-50 disabled:cursor-not-allowed"
                >
                  Add
                </button>
              </div>
            </div>

            <!-- Professional Profile (optional) -->
            <div>
              <h3 class="font-semibold text-gray-900 mb-4">Professional Profile <span class="text-sm font-normal text-gray-500">(optional)</span></h3>

              <!-- Bio -->
              <div class="mb-4">
                <label class="block text-sm font-medium text-gray-700 mb-2">Bio / Description</label>
                <textarea
                  v-model="dermForm.bio"
                  rows="4"
                  maxlength="1000"
                  placeholder="Tell patients about yourself, your experience, and approach to care..."
                  class="block w-full px-4 py-3 border border-gray-300 rounded-lg shadow-sm focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent"
                ></textarea>
                <p class="mt-1 text-xs text-gray-500 text-right">{{ dermForm.bio.length }} / 1000</p>
              </div>

              <!-- Education -->
              <div class="mb-4">
                <div class="flex items-center justify-between mb-2">
                  <label class="block text-sm font-medium text-gray-700">Education</label>
                  <button
                    type="button"
                    @click="addDermEducation"
                    class="text-blue-600 hover:text-blue-700 text-sm font-medium"
                  >
                    + Add Education
                  </button>
                </div>
                <div v-for="(edu, index) in dermForm.education" :key="'edu-' + index" class="border border-gray-200 rounded-lg p-4 mb-3">
                  <div class="flex justify-between items-start mb-3">
                    <span class="text-sm font-medium text-gray-700">Education #{{ index + 1 }}</span>
                    <button type="button" @click="removeDermEducation(index)" class="text-red-500 hover:text-red-700 text-sm">Remove</button>
                  </div>
                  <div class="grid grid-cols-1 sm:grid-cols-3 gap-3">
                    <input
                      v-model="edu.degree"
                      placeholder="Degree (e.g., MD)"
                      class="block w-full px-4 py-3 border border-gray-300 rounded-lg shadow-sm focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent text-sm"
                    />
                    <input
                      v-model="edu.institution"
                      placeholder="Institution"
                      class="block w-full px-4 py-3 border border-gray-300 rounded-lg shadow-sm focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent text-sm"
                    />
                    <input
                      v-model="edu.year"
                      placeholder="Year"
                      class="block w-full px-4 py-3 border border-gray-300 rounded-lg shadow-sm focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent text-sm"
                    />
                  </div>
                </div>
                <p v-if="dermForm.education.length === 0" class="text-gray-500 text-sm">No education entries yet</p>
              </div>

              <!-- Certifications -->
              <div>
                <div class="flex items-center justify-between mb-2">
                  <label class="block text-sm font-medium text-gray-700">Certifications</label>
                  <button
                    type="button"
                    @click="addDermCertification"
                    class="text-blue-600 hover:text-blue-700 text-sm font-medium"
                  >
                    + Add Certification
                  </button>
                </div>
                <div v-for="(cert, index) in dermForm.certifications" :key="'cert-' + index" class="border border-gray-200 rounded-lg p-4 mb-3">
                  <div class="flex justify-between items-start mb-3">
                    <span class="text-sm font-medium text-gray-700">Certification #{{ index + 1 }}</span>
                    <button type="button" @click="removeDermCertification(index)" class="text-red-500 hover:text-red-700 text-sm">Remove</button>
                  </div>
                  <div class="grid grid-cols-1 sm:grid-cols-2 gap-3">
                    <input
                      v-model="cert.name"
                      placeholder="Certification name"
                      class="block w-full px-4 py-3 border border-gray-300 rounded-lg shadow-sm focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent text-sm"
                    />
                    <input
                      v-model="cert.year"
                      placeholder="Year"
                      class="block w-full px-4 py-3 border border-gray-300 rounded-lg shadow-sm focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent text-sm"
                    />
                  </div>
                </div>
                <p v-if="dermForm.certifications.length === 0" class="text-gray-500 text-sm">No certifications yet</p>
              </div>
            </div>

            <!-- Document Uploads -->
            <div>
              <h3 class="font-semibold text-gray-900 mb-4">Required Documents</h3>
              <div class="space-y-4">
                <!-- Medical License / PRC ID -->
                <div>
                  <label class="block text-sm font-medium text-gray-700 mb-2">Medical License / PRC ID *</label>
                  <div
                    @click="$refs.dermMedicalLicenseInput.click()"
                    :class="[
                      'border-2 border-dashed rounded-lg p-6 text-center cursor-pointer transition-colors',
                      dermForm.medicalLicenseFile ? 'border-green-300 bg-green-50' : 'border-gray-300 hover:border-blue-400'
                    ]"
                  >
                    <input ref="dermMedicalLicenseInput" type="file" accept=".pdf,.jpg,.jpeg,.png" @change="handleDermFileUpload($event, 'medicalLicenseFile')" class="hidden" />
                    <div v-if="dermForm.medicalLicenseFile" class="flex items-center justify-center gap-2 text-green-700">
                      <svg class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7" />
                      </svg>
                      <span class="text-sm">{{ dermForm.medicalLicenseFile.name }}</span>
                    </div>
                    <div v-else>
                      <svg class="mx-auto h-10 w-10 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M7 16a4 4 0 01-.88-7.903A5 5 0 1115.9 6L16 6a5 5 0 011 9.9M15 13l-3-3m0 0l-3 3m3-3v12" />
                      </svg>
                      <p class="mt-2 text-sm text-gray-600">Click to upload</p>
                      <p class="text-xs text-gray-500">PDF, JPG, PNG up to 5MB</p>
                    </div>
                  </div>
                </div>

                <!-- Government-issued ID -->
                <div>
                  <label class="block text-sm font-medium text-gray-700 mb-2">Government-issued ID *</label>
                  <div
                    @click="$refs.dermGovIdInput.click()"
                    :class="[
                      'border-2 border-dashed rounded-lg p-6 text-center cursor-pointer transition-colors',
                      dermForm.governmentIdFile ? 'border-green-300 bg-green-50' : 'border-gray-300 hover:border-blue-400'
                    ]"
                  >
                    <input ref="dermGovIdInput" type="file" accept=".pdf,.jpg,.jpeg,.png" @change="handleDermFileUpload($event, 'governmentIdFile')" class="hidden" />
                    <div v-if="dermForm.governmentIdFile" class="flex items-center justify-center gap-2 text-green-700">
                      <svg class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7" />
                      </svg>
                      <span class="text-sm">{{ dermForm.governmentIdFile.name }}</span>
                    </div>
                    <div v-else>
                      <svg class="mx-auto h-10 w-10 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M7 16a4 4 0 01-.88-7.903A5 5 0 1115.9 6L16 6a5 5 0 011 9.9M15 13l-3-3m0 0l-3 3m3-3v12" />
                      </svg>
                      <p class="mt-2 text-sm text-gray-600">Click to upload</p>
                      <p class="text-xs text-gray-500">PDF, JPG, PNG up to 5MB</p>
                    </div>
                  </div>
                </div>

                <!-- Selfie Photo -->
                <div>
                  <label class="block text-sm font-medium text-gray-700 mb-2">Selfie Photo (for verification) *</label>
                  <div
                    @click="$refs.dermSelfieInput.click()"
                    :class="[
                      'border-2 border-dashed rounded-lg p-6 text-center cursor-pointer transition-colors',
                      dermForm.selfiePhotoFile ? 'border-green-300 bg-green-50' : 'border-gray-300 hover:border-blue-400'
                    ]"
                  >
                    <input ref="dermSelfieInput" type="file" accept=".jpg,.jpeg,.png" @change="handleDermFileUpload($event, 'selfiePhotoFile')" class="hidden" />
                    <div v-if="dermForm.selfiePhotoFile" class="flex items-center justify-center gap-2 text-green-700">
                      <svg class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7" />
                      </svg>
                      <span class="text-sm">{{ dermForm.selfiePhotoFile.name }}</span>
                    </div>
                    <div v-else>
                      <svg class="mx-auto h-10 w-10 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M3 9a2 2 0 012-2h.93a2 2 0 001.664-.89l.812-1.22A2 2 0 0110.07 4h3.86a2 2 0 011.664.89l.812 1.22A2 2 0 0018.07 7H19a2 2 0 012 2v9a2 2 0 01-2 2H5a2 2 0 01-2-2V9z" />
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 13a3 3 0 11-6 0 3 3 0 016 0z" />
                      </svg>
                      <p class="mt-2 text-sm text-gray-600">Click to upload a clear selfie</p>
                      <p class="text-xs text-gray-500">JPG, PNG only, up to 5MB</p>
                    </div>
                  </div>
                </div>

                <!-- Digital Signature (optional) -->
                <div>
                  <label class="block text-sm font-medium text-gray-700 mb-2">Digital Signature</label>
                  <p class="text-xs text-gray-500 mb-2">
                    Sign on white paper, photograph or scan it, and upload the image. Once approved it is
                    printed on every prescription you issue. Optional — leave blank and your name is
                    printed in a signature typeface instead.
                  </p>
                  <div
                    @click="$refs.dermSignatureInput.click()"
                    :class="[
                      'border-2 border-dashed rounded-lg p-6 text-center cursor-pointer transition-colors',
                      dermForm.signatureFile ? 'border-green-300 bg-green-50' : 'border-gray-300 hover:border-blue-400'
                    ]"
                  >
                    <input ref="dermSignatureInput" type="file" accept=".jpg,.jpeg,.png,.webp" @change="handleDermSignatureUpload($event)" class="hidden" />
                    <div v-if="dermSignaturePreview" class="space-y-2">
                      <img :src="dermSignaturePreview" alt="Signature preview" class="mx-auto max-h-20 object-contain" />
                      <div class="flex items-center justify-center gap-3 text-sm">
                        <span class="text-green-700">{{ dermForm.signatureFile.name }}</span>
                        <button type="button" class="text-red-600 hover:underline" @click.stop="removeDermSignature">Remove</button>
                      </div>
                    </div>
                    <div v-else>
                      <svg class="mx-auto h-10 w-10 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M11 5H6a2 2 0 00-2 2v11a2 2 0 002 2h11a2 2 0 002-2v-5m-1.414-9.414a2 2 0 112.828 2.828L11.828 15H9v-2.828l8.586-8.586z" />
                      </svg>
                      <p class="mt-2 text-sm text-gray-600">Click to upload your signature</p>
                      <p class="text-xs text-gray-500">JPG, PNG, WEBP — up to 2MB</p>
                    </div>
                  </div>
                  <p v-if="dermSignatureError" class="mt-2 text-sm text-red-600">{{ dermSignatureError }}</p>
                </div>
              </div>
            </div>

            <!-- Still missing checklist -->
            <div v-if="!dermCredentialsComplete" class="rounded-lg bg-amber-50 border border-amber-200 p-4">
              <p class="text-sm font-semibold text-amber-900 mb-2">Still required before you can continue:</p>
              <ul class="grid grid-cols-1 sm:grid-cols-2 gap-x-4 gap-y-1">
                <li
                  v-for="item in dermCredentialsChecklist"
                  :key="item.label"
                  class="flex items-center gap-2 text-sm"
                  :class="item.done ? 'text-green-700' : 'text-amber-800'"
                >
                  <svg v-if="item.done" class="h-4 w-4 flex-shrink-0" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7" />
                  </svg>
                  <span v-else class="h-4 w-4 flex-shrink-0 rounded-full border-2 border-amber-400"></span>
                  {{ item.label }}
                </li>
              </ul>
            </div>

            <!-- Error Message -->
            <div v-if="error" class="rounded-lg bg-red-50 border border-red-200 p-4">
              <p class="text-sm text-red-800">{{ error }}</p>
            </div>

            <div class="flex justify-between">
              <button
                type="button"
                @click="currentStep = 1"
                class="px-6 py-3 border border-gray-300 text-sm font-semibold rounded-lg text-gray-700 bg-white hover:bg-gray-50"
              >
                Back
              </button>
              <button
                type="submit"
                :disabled="saving || !dermCredentialsComplete"
                :title="dermCredentialsComplete ? '' : 'Fill in every required field and upload all three documents first'"
                class="px-6 py-3 border border-transparent text-sm font-semibold rounded-lg text-white bg-blue-600 hover:bg-blue-700 disabled:opacity-50 disabled:cursor-not-allowed"
              >
                {{ saving ? 'Saving...' : 'Save & Continue' }}
              </button>
            </div>
          </form>
        </div>

        <!-- Review & Submit (always last step) -->
        <div v-if="currentStep === reviewStepIndex" class="p-8">
          <h2 class="text-xl font-bold text-gray-900 mb-2">Review & Submit</h2>
          <p class="text-gray-600 mb-6">Please review your information before submitting for verification.</p>

          <!-- Clinic Summary -->
          <div class="bg-gray-50 rounded-lg p-6 mb-6">
            <div class="flex items-center justify-between mb-4">
              <h3 class="font-semibold text-gray-900">Clinic Information</h3>
              <button
                type="button"
                @click="currentStep = 0"
                class="text-blue-600 hover:text-blue-700 text-sm font-medium"
              >
                Edit
              </button>
            </div>
            <dl class="grid grid-cols-1 md:grid-cols-2 gap-4 text-sm">
              <div>
                <dt class="text-gray-500">Clinic Name</dt>
                <dd class="text-gray-900 font-medium">{{ clinicForm.name }}</dd>
              </div>
              <div>
                <dt class="text-gray-500">Email</dt>
                <dd class="text-gray-900 font-medium">{{ clinicForm.email }}</dd>
              </div>
              <div>
                <dt class="text-gray-500">Phone</dt>
                <dd class="text-gray-900 font-medium">{{ clinicForm.phone }}</dd>
              </div>
              <div>
                <dt class="text-gray-500">Location</dt>
                <dd class="text-gray-900 font-medium">{{ clinicForm.city }}, {{ clinicForm.province }}</dd>
              </div>
              <div class="md:col-span-2">
                <dt class="text-gray-500">Address</dt>
                <dd class="text-gray-900 font-medium">{{ clinicForm.address }}</dd>
              </div>
            </dl>
          </div>

          <!-- Documents Summary -->
          <div class="bg-gray-50 rounded-lg p-6 mb-6">
            <div class="flex items-center justify-between mb-4">
              <h3 class="font-semibold text-gray-900">Uploaded Documents</h3>
              <button
                type="button"
                @click="currentStep = 1"
                class="text-blue-600 hover:text-blue-700 text-sm font-medium"
              >
                Edit
              </button>
            </div>
            <ul class="space-y-2 text-sm">
              <li class="flex items-center text-green-700">
                <svg class="w-5 h-5 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z" />
                </svg>
                Business Registration / SEC Certificate
              </li>
              <li class="flex items-center text-green-700">
                <svg class="w-5 h-5 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z" />
                </svg>
                Mayor's Permit / Business Permit
              </li>
              <li class="flex items-center text-green-700">
                <svg class="w-5 h-5 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z" />
                </svg>
                BIR Registration
              </li>
              <li class="flex items-center text-green-700">
                <svg class="w-5 h-5 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z" />
                </svg>
                DOH License to Operate (LTO)
              </li>
            </ul>
          </div>

          <!-- Dermatologist Credentials Summary -->
          <div v-if="isAlsoDermatologist && dermatologistCredentialsSubmitted" class="bg-gray-50 rounded-lg p-6 mb-6">
            <div class="flex items-center justify-between mb-4">
              <h3 class="font-semibold text-gray-900">Dermatologist Credentials</h3>
              <button
                type="button"
                @click="currentStep = dermCredentialsStepIndex"
                class="text-blue-600 hover:text-blue-700 text-sm font-medium"
              >
                Edit
              </button>
            </div>
            <dl class="grid grid-cols-1 md:grid-cols-2 gap-4 text-sm">
              <div>
                <dt class="text-gray-500">PRC License #</dt>
                <dd class="text-gray-900 font-medium">{{ dermForm.prcLicenseNumber }}</dd>
              </div>
              <div>
                <dt class="text-gray-500">Medical License #</dt>
                <dd class="text-gray-900 font-medium">{{ dermForm.medicalLicenseNumber }}</dd>
              </div>
              <div>
                <dt class="text-gray-500">Government ID #</dt>
                <dd class="text-gray-900 font-medium">{{ dermForm.govIdNumber }}</dd>
              </div>
              <div>
                <dt class="text-gray-500">Years of Experience</dt>
                <dd class="text-gray-900 font-medium">{{ dermForm.yearsOfExperience }}</dd>
              </div>
              <div>
                <dt class="text-gray-500">Consultation Fee</dt>
                <dd class="text-gray-900 font-medium">PHP {{ dermForm.consultationFee }}</dd>
              </div>
              <div class="md:col-span-2">
                <dt class="text-gray-500">Specializations</dt>
                <dd class="text-gray-900 font-medium">{{ dermForm.specializations.join(', ') }}</dd>
              </div>
            </dl>
            <!-- Uploaded credential documents -->
            <ul class="mt-4 space-y-2 text-sm">
              <li v-if="dermForm.medicalLicenseFile" class="flex items-center text-green-700">
                <svg class="w-5 h-5 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z" />
                </svg>
                Medical License / PRC ID - {{ dermForm.medicalLicenseFile.name }}
              </li>
              <li v-if="dermForm.governmentIdFile" class="flex items-center text-green-700">
                <svg class="w-5 h-5 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z" />
                </svg>
                Government-issued ID - {{ dermForm.governmentIdFile.name }}
              </li>
              <li v-if="dermForm.selfiePhotoFile" class="flex items-center text-green-700">
                <svg class="w-5 h-5 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z" />
                </svg>
                Selfie Photo - {{ dermForm.selfiePhotoFile.name }}
              </li>
            </ul>
          </div>

          <!-- Terms -->
          <div class="mb-6">
            <label class="flex items-start">
              <input
                type="checkbox"
                v-model="agreedToTerms"
                class="w-4 h-4 text-blue-600 border-gray-300 rounded focus:ring-blue-500 mt-0.5"
              />
              <span class="ml-2 text-sm text-gray-600">
                I confirm that all information provided is accurate and I agree to the
                <a href="#" class="text-blue-600 hover:underline">Terms of Service</a> and
                <a href="#" class="text-blue-600 hover:underline">Privacy Policy</a>.
              </span>
            </label>
          </div>

          <!-- Error Message -->
          <div v-if="error" class="rounded-lg bg-red-50 border border-red-200 p-4 mb-6">
            <p class="text-sm text-red-800">{{ error }}</p>
          </div>

          <div class="flex justify-between">
            <button
              type="button"
              @click="goBackFromReview"
              class="px-6 py-3 border border-gray-300 text-sm font-semibold rounded-lg text-gray-700 bg-white hover:bg-gray-50"
            >
              Back
            </button>
            <button
              @click="submitApplication"
              :disabled="saving || !agreedToTerms"
              class="px-6 py-3 border border-transparent text-sm font-semibold rounded-lg text-white bg-green-600 hover:bg-green-700 disabled:opacity-50"
            >
              {{ saving ? 'Submitting...' : 'Submit for Verification' }}
            </button>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, reactive, computed, onMounted } from 'vue'
import { useRouter } from 'vue-router'
import { useAuthStore } from '@/stores/auth'
import api from '@/services/api'
import LocationPicker from '@/components/map/LocationPicker.vue'
import {
  CAVITE_PROVINCE,
  CAVITE_CITY_OPTIONS,
  isCaviteCity,
  getCavitePostalCode,
} from '@/constants/caviteCities'

const router = useRouter()
const authStore = useAuthStore()

// Dynamic wizard steps based on dermatologist flag
const wizardSteps = computed(() => {
  if (isAlsoDermatologist.value) {
    return [
      { id: 'info', title: 'Clinic Info' },
      { id: 'documents', title: 'Documents' },
      { id: 'credentials', title: 'Dermatologist Credentials' },
      { id: 'review', title: 'Review' }
    ]
  }
  return [
    { id: 'info', title: 'Clinic Info' },
    { id: 'documents', title: 'Documents' },
    { id: 'review', title: 'Review' }
  ]
})

// The dermatologist credentials step index (only valid when isAlsoDermatologist)
const dermCredentialsStepIndex = computed(() => {
  return isAlsoDermatologist.value ? 2 : -1
})

// The review step is always the last step
const reviewStepIndex = computed(() => {
  return wizardSteps.value.length - 1
})

// Every credential field and document the dermatologist step requires.
// Drives both the checklist and the disabled state of "Save & Continue".
const dermCredentialsChecklist = computed(() => [
  { label: 'PRC License Number', done: !!dermForm.prcLicenseNumber },
  { label: 'Medical License Number', done: !!dermForm.medicalLicenseNumber },
  { label: 'Government ID Number', done: !!dermForm.govIdNumber },
  { label: 'Years of Experience', done: dermForm.yearsOfExperience !== '' && dermForm.yearsOfExperience !== null },
  { label: 'Consultation Fee', done: dermForm.consultationFee !== '' && dermForm.consultationFee !== null },
  { label: 'At least one specialization', done: dermForm.specializations.length > 0 },
  { label: 'Medical License / PRC ID upload', done: !!dermForm.medicalLicenseFile },
  { label: 'Government-issued ID upload', done: !!dermForm.governmentIdFile },
  { label: 'Selfie photo upload', done: !!dermForm.selfiePhotoFile },
])

const dermCredentialsComplete = computed(() =>
  dermCredentialsChecklist.value.every((item) => item.done)
)

const loading = ref(true)
const saving = ref(false)
const error = ref('')
const currentStep = ref(0)
const clinicStatus = ref('draft')
const submittedAt = ref(null)
const rejectionReason = ref('')
const isAlsoDermatologist = ref(false)
const dermatologistCredentialsSubmitted = ref(false)
const agreedToTerms = ref(false)

const clinicForm = reactive({
  name: '',
  description: '',
  address: '',
  city: '',
  province: CAVITE_PROVINCE,
  postal_code: '',
  latitude: null,
  longitude: null,
  phone: '',
  landline: '',
  email: '',
  logoPreview: null,
  logoFile: null
})

const caviteCityOptions = CAVITE_CITY_OPTIONS
const locationError = ref('')

const mapCoords = computed({
  get() {
    return {
      lat: clinicForm.latitude != null ? Number(clinicForm.latitude) : null,
      lng: clinicForm.longitude != null ? Number(clinicForm.longitude) : null,
    }
  },
  set(val) {
    clinicForm.latitude = val?.lat ?? null
    clinicForm.longitude = val?.lng ?? null
    if (clinicForm.latitude != null && clinicForm.longitude != null) {
      locationError.value = ''
    }
  },
})

const onCityChange = () => {
  clinicForm.postal_code = getCavitePostalCode(clinicForm.city)
}

const documents = reactive({
  businessRegistration: null,
  permit: null,
  bir: null,
  dohLto: null
})

// Dermatologist credential form data
const availableSpecializations = [
  'General Dermatology',
  'Clinical Dermatology',
  'Cosmetic/Aesthetic Dermatology',
  'Pediatric Dermatology',
  'Surgical Dermatology',
  'Dermatopathology',
  'Immunodermatology',
  'Teledermatology',
  'Mohs Micrographic Surgery',
  'Laser & Light Therapy',
  'Hair & Scalp Disorders',
  'Nail Disorders',
  'Skin Cancer Screening',
  'Acne & Rosacea',
  'Psoriasis & Eczema',
  'Allergy & Contact Dermatitis',
  'Wound Care'
]

const customSpecializations = ref([])
const customSpecInput = ref('')

const addCustomSpecialization = () => {
  const val = customSpecInput.value.trim()
  if (val && !availableSpecializations.includes(val) && !customSpecializations.value.includes(val)) {
    customSpecializations.value.push(val)
    dermForm.specializations.push(val)
    customSpecInput.value = ''
  }
}

const removeCustomSpecialization = (idx) => {
  const removed = customSpecializations.value.splice(idx, 1)[0]
  const i = dermForm.specializations.indexOf(removed)
  if (i > -1) dermForm.specializations.splice(i, 1)
}

const dermForm = reactive({
  prcLicenseNumber: '',
  medicalLicenseNumber: '',
  govIdNumber: '',
  yearsOfExperience: '',
  consultationFee: '',
  specializations: [],
  bio: '',
  education: [],
  certifications: [],
  medicalLicenseFile: null,
  governmentIdFile: null,
  selfiePhotoFile: null,
  signatureFile: null
})

const dermSignaturePreview = ref(null)
const dermSignatureError = ref('')

const SIGNATURE_MAX_BYTES = 2 * 1024 * 1024
const SIGNATURE_TYPES = ['image/jpeg', 'image/png', 'image/webp']

const handleDermSignatureUpload = (event) => {
  const file = event.target.files?.[0]
  event.target.value = ''          // allow re-picking the same file after a rejection
  if (!file) return

  dermSignatureError.value = ''
  if (!SIGNATURE_TYPES.includes(file.type)) {
    dermSignatureError.value = 'The signature must be a JPG, PNG or WEBP image.'
    return
  }
  if (file.size > SIGNATURE_MAX_BYTES) {
    dermSignatureError.value = 'The signature image must be 2MB or smaller.'
    return
  }

  dermForm.signatureFile = file
  const reader = new FileReader()
  reader.onload = (e) => { dermSignaturePreview.value = e.target.result }
  reader.readAsDataURL(file)
}

const removeDermSignature = () => {
  dermForm.signatureFile = null
  dermSignaturePreview.value = null
  dermSignatureError.value = ''
}

const formatDate = (dateString) => {
  if (!dateString) return ''
  return new Date(dateString).toLocaleDateString('en-US', {
    year: 'numeric',
    month: 'long',
    day: 'numeric',
    hour: '2-digit',
    minute: '2-digit'
  })
}

const fetchStatus = async () => {
  try {
    loading.value = true
    const response = await api.get('/clinic-setup/status')
    const data = response.data.data

    clinicStatus.value = data.clinic?.setup_status || data.setup_step || 'draft'

    // If status is pending_review, redirect to pending page immediately
    if (clinicStatus.value === 'pending_review') {
      await authStore.fetchUser()
      router.replace('/clinic-pending')
      return
    }

    // If approved, redirect to dashboard
    if (clinicStatus.value === 'approved') {
      await authStore.fetchUser()
      router.replace('/dashboard')
      return
    }

    // Load isAlsoDermatologist first so step mapping is correct
    isAlsoDermatologist.value = authStore.user?.is_also_dermatologist || false

    // Map setup_step to currentStep index (accounts for dynamic dermatologist step)
    const reviewIdx = isAlsoDermatologist.value ? 3 : 2
    const stepMap = isAlsoDermatologist.value
      ? { 'clinic_info': 0, 'documents': 1, 'dermatologist_credentials': 2, 'review': reviewIdx }
      : { 'clinic_info': 0, 'documents': 1, 'review': reviewIdx }
    currentStep.value = stepMap[data.setup_step] ?? 0
    submittedAt.value = data.clinic?.submitted_at
    rejectionReason.value = data.clinic?.rejection_reason
    dermatologistCredentialsSubmitted.value = data.dermatologist_credential?.status != null

    if (data.clinic) {
      const legacyCity = data.clinic.city || ''
      const validCity = isCaviteCity(legacyCity) ? legacyCity : ''
      Object.assign(clinicForm, {
        name: data.clinic.name || '',
        description: data.clinic.description || '',
        address: data.clinic.address || '',
        city: validCity,
        // Always enforce Cavite — silently normalize legacy values
        province: CAVITE_PROVINCE,
        postal_code: validCity ? getCavitePostalCode(validCity) : '',
        latitude: data.clinic.latitude != null ? Number(data.clinic.latitude) : null,
        longitude: data.clinic.longitude != null ? Number(data.clinic.longitude) : null,
        phone: data.clinic.phone_number || data.clinic.phone || '',
        landline: data.clinic.landline_number || '',
        email: data.clinic.email || '',
        logoPreview: data.clinic.logo_url || null
      })
    }

    // Prefill dermatologist credentials if they exist
    if (data.dermatologist_credential?.submission_data) {
      const creds = data.dermatologist_credential.submission_data
      dermForm.prcLicenseNumber = creds.prc_license_number || ''
      dermForm.medicalLicenseNumber = creds.medical_license_number || ''
      dermForm.govIdNumber = creds.government_id_number || ''
      dermForm.yearsOfExperience = creds.years_of_experience || ''
      dermForm.consultationFee = creds.consultation_fee || ''
      dermForm.specializations = creds.specializations || []
      dermForm.bio = creds.bio || ''
      dermForm.education = creds.education || []
      dermForm.certifications = creds.certifications || []
    }
  } catch (err) {
    error.value = 'Failed to load setup status'
    console.error(err)
  } finally {
    loading.value = false
  }
}

const handleLogoUpload = (event) => {
  const file = event.target.files[0]
  if (file) {
    clinicForm.logoFile = file
    clinicForm.logoPreview = URL.createObjectURL(file)
  }
}

const handleDocumentUpload = (event, type) => {
  const file = event.target.files[0]
  if (file) {
    const maxSize = 5 * 1024 * 1024
    if (file.size > maxSize) {
      error.value = `File size must not exceed 5MB. Current file: ${(file.size / 1024 / 1024).toFixed(2)}MB`
      event.target.value = ''
      return
    }
    error.value = ''
    documents[type] = file
  }
}

const handleDermFileUpload = (event, field) => {
  const file = event.target.files?.[0]
  if (!file) return

  const maxSize = 5 * 1024 * 1024
  if (file.size > maxSize) {
    error.value = `File size must not exceed 5MB. Current file: ${(file.size / 1024 / 1024).toFixed(2)}MB`
    event.target.value = ''
    return
  }

  error.value = ''
  dermForm[field] = file
}

const addDermEducation = () => {
  dermForm.education.push({ degree: '', institution: '', year: '' })
}

const removeDermEducation = (index) => {
  dermForm.education.splice(index, 1)
}

const addDermCertification = () => {
  dermForm.certifications.push({ name: '', year: '' })
}

const removeDermCertification = (index) => {
  dermForm.certifications.splice(index, 1)
}

const saveClinicInfo = async () => {
  // Frontend guards (backend enforces the same rules server-side)
  if (clinicForm.province !== CAVITE_PROVINCE) {
    error.value = 'Invalid province.'
    return
  }
  if (!isCaviteCity(clinicForm.city)) {
    error.value = 'Please select a valid Cavite city.'
    return
  }
  if (clinicForm.latitude == null || clinicForm.longitude == null) {
    locationError.value = 'Please pin your clinic location on the map before continuing.'
    error.value = locationError.value
    return
  }
  locationError.value = ''

  try {
    saving.value = true
    error.value = ''

    const formData = new FormData()
    formData.append('name', clinicForm.name)
    formData.append('description', clinicForm.description)
    formData.append('address', clinicForm.address)
    formData.append('city', clinicForm.city)
    formData.append('province', CAVITE_PROVINCE)
    formData.append('postal_code', clinicForm.postal_code)
    formData.append('latitude', clinicForm.latitude)
    formData.append('longitude', clinicForm.longitude)
    formData.append('phone_number', clinicForm.phone)
    if (clinicForm.landline) formData.append('landline_number', clinicForm.landline)
    formData.append('email', clinicForm.email)

    if (clinicForm.logoFile) {
      formData.append('logo', clinicForm.logoFile)
    }

    await api.post('/clinic-setup/clinic-info', formData, {
      headers: { 'Content-Type': 'multipart/form-data' }
    })

    currentStep.value = 1
  } catch (err) {
    error.value = err.response?.data?.message || 'Failed to save clinic information'
  } finally {
    saving.value = false
  }
}

const uploadDocuments = async () => {
  try {
    saving.value = true
    error.value = ''

    if (!documents.businessRegistration || !documents.permit || !documents.bir || !documents.dohLto) {
      error.value = 'Please upload all required documents (Business Registration, Mayor\'s Permit, BIR Registration, and DOH License to Operate).'
      saving.value = false
      return
    }

    const formData = new FormData()
    formData.append('business_permit', documents.businessRegistration)
    formData.append('dti_registration', documents.permit)
    formData.append('bir_registration', documents.bir)
    formData.append('doh_lto', documents.dohLto)

    await api.post('/clinic-setup/documents', formData, {
      headers: { 'Content-Type': 'multipart/form-data' }
    })

    // After documents, go to credentials step if dermatologist, otherwise go to review
    if (isAlsoDermatologist.value) {
      currentStep.value = dermCredentialsStepIndex.value
    } else {
      currentStep.value = reviewStepIndex.value
    }
  } catch (err) {
    error.value = err.response?.data?.message || 'Failed to upload documents'
  } finally {
    saving.value = false
  }
}

const saveDermatologistCredentials = async () => {
  try {
    // Validate required fields
    if (!dermForm.prcLicenseNumber || !dermForm.medicalLicenseNumber || !dermForm.govIdNumber) {
      error.value = 'Please fill in all required license and ID fields.'
      return
    }
    if (!dermForm.yearsOfExperience && dermForm.yearsOfExperience !== 0) {
      error.value = 'Please enter your years of experience.'
      return
    }
    if (!dermForm.consultationFee && dermForm.consultationFee !== 0) {
      error.value = 'Please enter your consultation fee.'
      return
    }
    if (dermForm.specializations.length === 0) {
      error.value = 'Please select at least one specialization.'
      return
    }
    if (!dermForm.medicalLicenseFile) {
      error.value = 'Please upload your Medical License / PRC ID.'
      return
    }
    if (!dermForm.governmentIdFile) {
      error.value = 'Please upload your Government-issued ID.'
      return
    }
    if (!dermForm.selfiePhotoFile) {
      error.value = 'Please upload your selfie photo for verification.'
      return
    }

    saving.value = true
    error.value = ''

    const formData = new FormData()
    formData.append('prc_license_number', dermForm.prcLicenseNumber)
    formData.append('medical_license_number', dermForm.medicalLicenseNumber)
    formData.append('government_id_number', dermForm.govIdNumber)
    formData.append('years_of_experience', dermForm.yearsOfExperience)
    formData.append('consultation_fee', dermForm.consultationFee)
    formData.append('bio', dermForm.bio)
    formData.append('specializations', JSON.stringify(dermForm.specializations))
    formData.append('education', JSON.stringify(dermForm.education))
    formData.append('certifications', JSON.stringify(dermForm.certifications))
    formData.append('medical_license', dermForm.medicalLicenseFile)
    formData.append('government_id', dermForm.governmentIdFile)
    formData.append('selfie_photo', dermForm.selfiePhotoFile)
    if (dermForm.signatureFile) {
      formData.append('signature', dermForm.signatureFile)
    }

    await api.post('/clinic-setup/dermatologist-credentials', formData, {
      headers: { 'Content-Type': 'multipart/form-data' }
    })

    dermatologistCredentialsSubmitted.value = true
    currentStep.value = reviewStepIndex.value
  } catch (err) {
    if (err.response?.data?.errors) {
      const errors = err.response.data.errors
      const firstError = Object.values(errors)[0]
      error.value = Array.isArray(firstError) ? firstError[0] : firstError
    } else {
      error.value = err.response?.data?.message || 'Failed to save dermatologist credentials'
    }
  } finally {
    saving.value = false
  }
}

const goBackFromReview = () => {
  if (isAlsoDermatologist.value) {
    currentStep.value = dermCredentialsStepIndex.value
  } else {
    currentStep.value = 1
  }
}

const submitApplication = async () => {
  try {
    saving.value = true
    error.value = ''

    // Submit clinic for review
    const response = await api.post('/clinic-setup/submit')

    // Refresh user data in auth store to update owned_clinic status
    await authStore.fetchUser()

    // Redirect to pending review page immediately
    window.location.href = '/clinic-pending'
  } catch (err) {
    error.value = err.response?.data?.message || 'Failed to submit application'
  } finally {
    saving.value = false
  }
}

const resetSetup = () => {
  clinicStatus.value = 'draft'
  currentStep.value = 0
  rejectionReason.value = ''
}

onMounted(async () => {
  // Ensure we have fresh user data (includes is_also_dermatologist)
  await authStore.fetchUser()
  // Set dermatologist flag immediately from auth store before API call
  isAlsoDermatologist.value = authStore.user?.is_also_dermatologist || false
  fetchStatus()
})
</script>
