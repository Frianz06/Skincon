<template>
  <div>
    <!-- Back Button -->
    <button @click="$router.back()" class="inline-flex items-center text-sm font-medium text-gray-500 hover:text-gray-700 mb-6 transition-colors">
      <svg class="mr-2 h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 19l-7-7 7-7" />
      </svg>
      Back to Submissions
    </button>

    <!-- Loading State -->
    <div v-if="loading" class="bg-white border border-gray-200 rounded-xl shadow-sm p-12 text-center">
      <svg class="animate-spin h-12 w-12 text-blue-600 mx-auto" fill="none" viewBox="0 0 24 24">
        <circle class="opacity-25" cx="12" cy="12" r="10" stroke="currentColor" stroke-width="4"></circle>
        <path class="opacity-75" fill="currentColor" d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4zm2 5.291A7.962 7.962 0 014 12H0c0 3.042 1.135 5.824 3 7.938l3-2.647z"></path>
      </svg>
      <p class="mt-4 text-sm text-gray-600">Loading submission...</p>
    </div>

    <!-- Content -->
    <div v-else-if="submission" class="space-y-6">
      <!-- Header Card -->
      <div class="bg-white border border-gray-200 rounded-xl shadow-sm p-8">
        <div class="flex items-start justify-between">
          <div class="flex items-center">
            <div :class="[
              'h-16 w-16 rounded-full flex items-center justify-center shadow-md',
              submission.credential_type === 'clinic' ? 'bg-gradient-to-br from-emerald-500 to-emerald-600' : 'bg-gradient-to-br from-blue-500 to-blue-600'
            ]">
              <span v-if="submission.credential_type === 'clinic'" class="text-white">
                <svg class="h-8 w-8" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 21V5a2 2 0 00-2-2H7a2 2 0 00-2 2v16m14 0h2m-2 0h-5m-9 0H3m2 0h5M9 7h1m-1 4h1m4-4h1m-1 4h1m-5 10v-5a1 1 0 011-1h2a1 1 0 011 1v5m-4 0h4" />
                </svg>
              </span>
              <span v-else class="text-white text-xl font-bold">{{ getInitials(submission.user.name) }}</span>
            </div>
            <div class="ml-5">
              <div class="flex items-center gap-3">
                <h1 class="text-2xl font-bold text-gray-900">
                  {{ submission.credential_type === 'clinic' && submission.clinic ? submission.clinic.name : submission.user.name }}
                </h1>
                <span :class="[
                  'inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-medium',
                  submission.credential_type === 'clinic' ? 'bg-emerald-100 text-emerald-800' : 'bg-blue-100 text-blue-800'
                ]">
                  {{ submission.credential_type === 'clinic' ? 'Clinic' : 'Dermatologist' }}
                </span>
              </div>
              <p class="text-sm text-gray-600 mt-1">{{ submission.user.email }}</p>
              <p class="text-sm text-gray-600">{{ submission.user.phone_number }}</p>
            </div>
          </div>
          <span :class="statusBadgeClass(submission.status)" class="inline-flex items-center px-4 py-2 rounded-full text-sm font-semibold">
            <span :class="statusDotClass(submission.status)" class="w-2.5 h-2.5 rounded-full mr-2"></span>
            {{ submission.status.charAt(0).toUpperCase() + submission.status.slice(1) }}
          </span>
        </div>
      </div>

      <!-- Clinic Information (for clinic credentials) -->
      <div v-if="submission.credential_type === 'clinic' && submission.clinic" class="bg-white border border-gray-200 rounded-xl shadow-sm p-8">
        <div class="flex items-center mb-6">
          <div class="h-10 w-10 rounded-lg bg-emerald-100 flex items-center justify-center">
            <svg class="h-6 w-6 text-emerald-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 21V5a2 2 0 00-2-2H7a2 2 0 00-2 2v16m14 0h2m-2 0h-5m-9 0H3m2 0h5M9 7h1m-1 4h1m4-4h1m-1 4h1m-5 10v-5a1 1 0 011-1h2a1 1 0 011 1v5m-4 0h4" />
            </svg>
          </div>
          <h2 class="ml-3 text-lg font-semibold text-gray-900">Clinic Information</h2>
          <span class="ml-auto inline-flex items-center px-3 py-1 rounded-full text-xs font-medium bg-emerald-100 text-emerald-800">
            Clinic Registration
          </span>
        </div>
        <dl class="grid grid-cols-1 md:grid-cols-2 gap-x-8 gap-y-6">
          <div class="md:col-span-2">
            <dt class="text-sm font-medium text-gray-500 mb-1">Clinic Name</dt>
            <dd class="text-xl font-semibold text-gray-900">{{ submission.clinic.name }}</dd>
          </div>
          <div class="md:col-span-2">
            <dt class="text-sm font-medium text-gray-500 mb-1">Description</dt>
            <dd class="text-base text-gray-900">{{ submission.clinic.description || 'N/A' }}</dd>
          </div>
          <div class="md:col-span-2">
            <dt class="text-sm font-medium text-gray-500 mb-1">Address</dt>
            <dd class="text-base text-gray-900">{{ submission.clinic.address || 'N/A' }}</dd>
          </div>
          <div>
            <dt class="text-sm font-medium text-gray-500 mb-1">City</dt>
            <dd class="text-base text-gray-900">{{ submission.clinic.city || 'N/A' }}</dd>
          </div>
          <div>
            <dt class="text-sm font-medium text-gray-500 mb-1">Province</dt>
            <dd class="text-base text-gray-900">{{ submission.clinic.province || 'N/A' }}</dd>
          </div>
          <div>
            <dt class="text-sm font-medium text-gray-500 mb-1">Clinic Email</dt>
            <dd class="text-base text-gray-900">{{ submission.clinic.email || 'N/A' }}</dd>
          </div>
          <div>
            <dt class="text-sm font-medium text-gray-500 mb-1">Clinic Phone</dt>
            <dd class="text-base text-gray-900">{{ submission.clinic.phone_number || 'N/A' }}</dd>
          </div>
          <div>
            <dt class="text-sm font-medium text-gray-500 mb-1">Submitted</dt>
            <dd class="text-base text-gray-900">{{ formatDate(submission.created_at) }}</dd>
          </div>
        </dl>
        
        <!-- Clinic Logo -->
        <div v-if="submission.clinic.logo_url" class="mt-6 pt-6 border-t border-gray-200">
          <dt class="text-sm font-medium text-gray-500 mb-3">Clinic Logo</dt>
          <dd>
            <img :src="getDocumentUrl(submission.clinic.logo_url)" alt="Clinic Logo" class="h-24 w-24 rounded-lg object-cover border border-gray-200" />
          </dd>
        </div>
      </div>

      <!-- Professional Information (for dermatologist credentials) -->
      <div v-if="submission.credential_type !== 'clinic'" class="bg-white border border-gray-200 rounded-xl shadow-sm p-8">
        <div class="flex items-center mb-6">
          <div class="h-10 w-10 rounded-lg bg-blue-100 flex items-center justify-center">
            <svg class="h-6 w-6 text-blue-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z" />
            </svg>
          </div>
          <h2 class="ml-3 text-lg font-semibold text-gray-900">Professional Information</h2>
          <span class="ml-auto inline-flex items-center px-3 py-1 rounded-full text-xs font-medium bg-blue-100 text-blue-800">
            Dermatologist
          </span>
        </div>
        <dl class="grid grid-cols-1 md:grid-cols-2 gap-x-8 gap-y-6">
          <div>
            <dt class="text-sm font-medium text-gray-500 mb-1">PRC License Number</dt>
            <dd class="text-base font-mono text-gray-900">{{ submission.prc_license_number || 'N/A' }}</dd>
          </div>
          <div>
            <dt class="text-sm font-medium text-gray-500 mb-1">Medical License Number</dt>
            <dd class="text-base font-mono text-gray-900">{{ submission.medical_license_number || 'N/A' }}</dd>
          </div>
          <div>
            <dt class="text-sm font-medium text-gray-500 mb-1">Government ID Number</dt>
            <dd class="text-base font-mono text-gray-900">{{ submission.government_id_number || 'N/A' }}</dd>
          </div>
          <div class="md:col-span-2">
            <dt class="text-sm font-medium text-gray-500 mb-2">Specializations</dt>
            <dd v-if="submission.specializations && submission.specializations.length" class="flex flex-wrap gap-2">
              <span v-for="(spec, index) in submission.specializations" :key="index" class="inline-flex items-center px-3 py-1 rounded-full text-sm font-medium bg-blue-100 text-blue-800">
                {{ spec }}
              </span>
            </dd>
            <dd v-else class="text-base text-gray-900">N/A</dd>
          </div>
          <div>
            <dt class="text-sm font-medium text-gray-500 mb-1">Years of Experience</dt>
            <dd class="text-base text-gray-900">{{ submission.years_of_experience }} years</dd>
          </div>
          <div>
            <dt class="text-sm font-medium text-gray-500 mb-1">Consultation Fee</dt>
            <dd class="text-base text-gray-900">{{ submission.consultation_fee ? '₱' + parseFloat(submission.consultation_fee).toLocaleString() : 'N/A' }}</dd>
          </div>
          <div>
            <dt class="text-sm font-medium text-gray-500 mb-1">Submitted</dt>
            <dd class="text-base text-gray-900">{{ formatDate(submission.created_at) }}</dd>
          </div>
        </dl>
        
        <!-- Bio -->
        <div v-if="submission.bio" class="mt-6 pt-6 border-t border-gray-200">
          <dt class="text-sm font-medium text-gray-500 mb-2">Professional Bio</dt>
          <dd class="text-base text-gray-900 whitespace-pre-line">{{ submission.bio }}</dd>
        </div>
      </div>

      <!-- Education & Certifications (for dermatologist credentials only) -->
      <div v-if="submission.credential_type !== 'clinic' && ((submission.education && submission.education.length) || (submission.certifications && submission.certifications.length))" class="bg-white border border-gray-200 rounded-xl shadow-sm p-8">
        <div class="flex items-center mb-6">
          <div class="h-10 w-10 rounded-lg bg-green-100 flex items-center justify-center">
            <svg class="h-6 w-6 text-green-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 14l9-5-9-5-9 5 9 5z" />
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 14l6.16-3.422a12.083 12.083 0 01.665 6.479A11.952 11.952 0 0012 20.055a11.952 11.952 0 00-6.824-2.998 12.078 12.078 0 01.665-6.479L12 14z" />
            </svg>
          </div>
          <h2 class="ml-3 text-lg font-semibold text-gray-900">Education & Certifications</h2>
        </div>
        
        <div class="grid grid-cols-1 md:grid-cols-2 gap-8">
          <!-- Education -->
          <div v-if="submission.education && submission.education.length">
            <h3 class="text-sm font-semibold text-gray-700 mb-3">Education</h3>
            <div class="space-y-3">
              <div v-for="(edu, index) in submission.education" :key="index" class="bg-gray-50 rounded-lg p-3">
                <p class="font-medium text-gray-900">{{ edu.degree }}</p>
                <p class="text-sm text-gray-600">{{ edu.school }} ({{ edu.year }})</p>
              </div>
            </div>
          </div>
          
          <!-- Certifications -->
          <div v-if="submission.certifications && submission.certifications.length">
            <h3 class="text-sm font-semibold text-gray-700 mb-3">Certifications</h3>
            <div class="space-y-3">
              <div v-for="(cert, index) in submission.certifications" :key="index" class="bg-gray-50 rounded-lg p-3">
                <p class="font-medium text-gray-900">{{ cert.name }}</p>
                <p class="text-sm text-gray-600">Year: {{ cert.year }}</p>
              </div>
            </div>
          </div>
        </div>
      </div>

      <!-- Documents -->
      <div class="bg-white border border-gray-200 rounded-xl shadow-sm p-8">
        <div class="flex items-center mb-6">
          <div class="h-10 w-10 rounded-lg bg-purple-100 flex items-center justify-center">
            <svg class="h-6 w-6 text-purple-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M7 21h10a2 2 0 002-2V9.414a1 1 0 00-.293-.707l-5.414-5.414A1 1 0 0012.586 3H7a2 2 0 00-2 2v14a2 2 0 002 2z" />
            </svg>
          </div>
          <h2 class="ml-3 text-lg font-semibold text-gray-900">{{ submission.credential_type === 'clinic' ? 'Business Documents' : 'Credential Documents' }}</h2>
        </div>
        
        <!-- Clinic Documents -->
        <div v-if="submission.credential_type === 'clinic'" class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-4">
          <div v-if="submission.business_registration_path" class="border border-gray-200 rounded-lg p-4 hover:border-emerald-300 hover:shadow-md transition-all">
            <div class="flex items-start">
              <div class="shrink-0">
                <svg class="h-8 w-8 text-emerald-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z" />
                </svg>
              </div>
              <div class="ml-3 flex-1">
                <h3 class="text-sm font-semibold text-gray-900 mb-1">Business Registration / SEC Certificate</h3>
                <button @click.prevent="openDocumentModal(getDocumentUrl(submission.business_registration_path), 'Business Registration / SEC Certificate')" class="inline-flex items-center text-sm font-medium text-emerald-600 hover:text-emerald-700 transition-colors">
                  View Document
                  <svg class="ml-1 h-4 w-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M10 6H6a2 2 0 00-2 2v10a2 2 0 002 2h10a2 2 0 002-2v-4M14 4h6m0 0v6m0-6L10 14" />
                  </svg>
                </button>
              </div>
            </div>
          </div>
          <div v-if="submission.permit_path" class="border border-gray-200 rounded-lg p-4 hover:border-emerald-300 hover:shadow-md transition-all">
            <div class="flex items-start">
              <div class="shrink-0">
                <svg class="h-8 w-8 text-amber-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m5.618-4.016A11.955 11.955 0 0112 2.944a11.955 11.955 0 01-8.618 3.04A12.02 12.02 0 003 9c0 5.591 3.824 10.29 9 11.622 5.176-1.332 9-6.03 9-11.622 0-1.042-.133-2.052-.382-3.016z" />
                </svg>
              </div>
              <div class="ml-3 flex-1">
                <h3 class="text-sm font-semibold text-gray-900 mb-1">Mayor's Permit / Business Permit</h3>
                <button @click.prevent="openDocumentModal(getDocumentUrl(submission.permit_path), 'Mayor\'s Permit / Business Permit')" class="inline-flex items-center text-sm font-medium text-amber-600 hover:text-amber-700 transition-colors">
                  View Document
                  <svg class="ml-1 h-4 w-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M10 6H6a2 2 0 00-2 2v10a2 2 0 002 2h10a2 2 0 002-2v-4M14 4h6m0 0v6m0-6L10 14" />
                  </svg>
                </button>
              </div>
            </div>
          </div>
          <div v-if="submission.bir_registration_path" class="border border-gray-200 rounded-lg p-4 hover:border-emerald-300 hover:shadow-md transition-all">
            <div class="flex items-start">
              <div class="shrink-0">
                <svg class="h-8 w-8 text-blue-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17 9V7a2 2 0 00-2-2H5a2 2 0 00-2 2v6a2 2 0 002 2h2m2 4h10a2 2 0 002-2v-6a2 2 0 00-2-2H9a2 2 0 00-2 2v6a2 2 0 002 2zm7-5a2 2 0 11-4 0 2 2 0 014 0z" />
                </svg>
              </div>
              <div class="ml-3 flex-1">
                <h3 class="text-sm font-semibold text-gray-900 mb-1">BIR Registration</h3>
                <button @click.prevent="openDocumentModal(getDocumentUrl(submission.bir_registration_path), 'BIR Registration')" class="inline-flex items-center text-sm font-medium text-blue-600 hover:text-blue-700 transition-colors">
                  View Document
                  <svg class="ml-1 h-4 w-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M10 6H6a2 2 0 00-2 2v10a2 2 0 002 2h10a2 2 0 002-2v-4M14 4h6m0 0v6m0-6L10 14" />
                  </svg>
                </button>
              </div>
            </div>
          </div>
          <div v-if="submission.doh_lto_path" class="border border-gray-200 rounded-lg p-4 hover:border-emerald-300 hover:shadow-md transition-all">
            <div class="flex items-start">
              <div class="shrink-0">
                <svg class="h-8 w-8 text-rose-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m5.618-4.016A11.955 11.955 0 0112 2.944a11.955 11.955 0 01-8.618 3.04A12.02 12.02 0 003 9c0 5.591 3.824 10.29 9 11.622 5.176-1.332 9-6.03 9-11.622 0-1.042-.133-2.052-.382-3.016z" />
                </svg>
              </div>
              <div class="ml-3 flex-1">
                <h3 class="text-sm font-semibold text-gray-900 mb-1">DOH License to Operate (LTO)</h3>
                <button @click.prevent="openDocumentModal(getDocumentUrl(submission.doh_lto_path), 'DOH License to Operate (LTO)')" class="inline-flex items-center text-sm font-medium text-rose-600 hover:text-rose-700 transition-colors">
                  View Document
                  <svg class="ml-1 h-4 w-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M10 6H6a2 2 0 00-2 2v10a2 2 0 002 2h10a2 2 0 002-2v-4M14 4h6m0 0v6m0-6L10 14" />
                  </svg>
                </button>
              </div>
            </div>
          </div>
          <!-- No clinic documents message -->
          <div v-if="!submission.business_registration_path && !submission.permit_path && !submission.bir_registration_path && !submission.doh_lto_path" class="md:col-span-3 text-center py-8 text-gray-500">
            <svg class="h-12 w-12 mx-auto text-gray-300 mb-3" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z" />
            </svg>
            <p>No business documents uploaded</p>
          </div>
        </div>
        
        <!-- Dermatologist Documents -->
        <div v-else class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-4">
          <div v-if="submission.medical_license_path" class="border border-gray-200 rounded-lg p-4 hover:border-blue-300 hover:shadow-md transition-all">
            <div class="flex items-start">
              <div class="shrink-0">
                <svg class="h-8 w-8 text-blue-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z" />
                </svg>
              </div>
              <div class="ml-3 flex-1">
                <h3 class="text-sm font-semibold text-gray-900 mb-1">Medical License</h3>
                <button @click.prevent="openDocumentModal(getDocumentUrl(submission.medical_license_path), 'Medical License')" class="inline-flex items-center text-sm font-medium text-blue-600 hover:text-blue-700 transition-colors">
                  View Document
                  <svg class="ml-1 h-4 w-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M10 6H6a2 2 0 00-2 2v10a2 2 0 002 2h10a2 2 0 002-2v-4M14 4h6m0 0v6m0-6L10 14" />
                  </svg>
                </button>
              </div>
            </div>
          </div>
          <div v-if="submission.government_id_path" class="border border-gray-200 rounded-lg p-4 hover:border-blue-300 hover:shadow-md transition-all">
            <div class="flex items-start">
              <div class="shrink-0">
                <svg class="h-8 w-8 text-green-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M10 6H5a2 2 0 00-2 2v9a2 2 0 002 2h14a2 2 0 002-2V8a2 2 0 00-2-2h-5m-4 0V5a2 2 0 114 0v1m-4 0a2 2 0 104 0m-5 8a2 2 0 100-4 2 2 0 000 4zm0 0c1.306 0 2.417.835 2.83 2M9 14a3.001 3.001 0 00-2.83 2M15 11h3m-3 4h2" />
                </svg>
              </div>
              <div class="ml-3 flex-1">
                <h3 class="text-sm font-semibold text-gray-900 mb-1">Government ID</h3>
                <button @click.prevent="openDocumentModal(getDocumentUrl(submission.government_id_path), 'Government ID')" class="inline-flex items-center text-sm font-medium text-blue-600 hover:text-blue-700 transition-colors">
                  View Document
                  <svg class="ml-1 h-4 w-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M10 6H6a2 2 0 00-2 2v10a2 2 0 002 2h10a2 2 0 002-2v-4M14 4h6m0 0v6m0-6L10 14" />
                  </svg>
                </button>
              </div>
            </div>
          </div>
          <div v-if="submission.selfie_photo_path" class="border border-gray-200 rounded-lg p-4 hover:border-blue-300 hover:shadow-md transition-all">
            <div class="flex items-start">
              <div class="shrink-0">
                <svg class="h-8 w-8 text-purple-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M16 7a4 4 0 11-8 0 4 4 0 018 0zM12 14a7 7 0 00-7 7h14a7 7 0 00-7-7z" />
                </svg>
              </div>
              <div class="ml-3 flex-1">
                <h3 class="text-sm font-semibold text-gray-900 mb-1">Selfie Photo</h3>
                <button @click.prevent="openDocumentModal(getDocumentUrl(submission.selfie_photo_path), 'Selfie Photo')" class="inline-flex items-center text-sm font-medium text-blue-600 hover:text-blue-700 transition-colors">
                  View Photo
                  <svg class="ml-1 h-4 w-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M10 6H6a2 2 0 00-2 2v10a2 2 0 002 2h10a2 2 0 002-2v-4M14 4h6m0 0v6m0-6L10 14" />
                  </svg>
                </button>
              </div>
            </div>
          </div>
          <div v-if="submission.signature_path" class="border border-gray-200 rounded-lg p-4 hover:border-blue-300 hover:shadow-md transition-all">
            <div class="flex items-start">
              <div class="shrink-0">
                <svg class="h-8 w-8 text-indigo-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M11 5H6a2 2 0 00-2 2v11a2 2 0 002 2h11a2 2 0 002-2v-5m-1.414-9.414a2 2 0 112.828 2.828L11.828 15H9v-2.828l8.586-8.586z" />
                </svg>
              </div>
              <div class="ml-3 flex-1">
                <h3 class="text-sm font-semibold text-gray-900 mb-1">Digital Signature</h3>
                <p class="text-xs text-gray-500 mb-2">Printed on this prescriber's prescriptions once approved.</p>
                <img
                  :src="getDocumentUrl(submission.signature_path)"
                  alt="Uploaded signature"
                  class="max-h-16 object-contain bg-white border border-gray-100 rounded mb-2"
                />
                <button @click.prevent="openDocumentModal(getDocumentUrl(submission.signature_path), 'Digital Signature')" class="inline-flex items-center text-sm font-medium text-blue-600 hover:text-blue-700 transition-colors">
                  View Full Size
                  <svg class="ml-1 h-4 w-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M10 6H6a2 2 0 00-2 2v10a2 2 0 002 2h10a2 2 0 002-2v-4M14 4h6m0 0v6m0-6L10 14" />
                  </svg>
                </button>
              </div>
            </div>
          </div>
          <div v-if="submission.clinic_documents_path" class="border border-gray-200 rounded-lg p-4 hover:border-blue-300 hover:shadow-md transition-all">
            <div class="flex items-start">
              <div class="shrink-0">
                <svg class="h-8 w-8 text-orange-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 21V5a2 2 0 00-2-2H7a2 2 0 00-2 2v16m14 0h2m-2 0h-5m-9 0H3m2 0h5M9 7h1m-1 4h1m4-4h1m-1 4h1m-5 10v-5a1 1 0 011-1h2a1 1 0 011 1v5m-4 0h4" />
                </svg>
              </div>
              <div class="ml-3 flex-1">
                <h3 class="text-sm font-semibold text-gray-900 mb-1">Clinic Documents</h3>
                <button @click.prevent="openDocumentModal(getDocumentUrl(submission.clinic_documents_path), 'Clinic Documents')" class="inline-flex items-center text-sm font-medium text-blue-600 hover:text-blue-700 transition-colors">
                  View Document
                  <svg class="ml-1 h-4 w-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M10 6H6a2 2 0 00-2 2v10a2 2 0 002 2h10a2 2 0 002-2v-4M14 4h6m0 0v6m0-6L10 14" />
                  </svg>
                </button>
              </div>
            </div>
          </div>
          <!-- No dermatologist documents message -->
          <div v-if="!submission.medical_license_path && !submission.government_id_path && !submission.selfie_photo_path && !submission.clinic_documents_path" class="lg:col-span-4 text-center py-8 text-gray-500">
            <svg class="h-12 w-12 mx-auto text-gray-300 mb-3" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z" />
            </svg>
            <p>No documents uploaded</p>
          </div>
        </div>
      </div>

      <!-- Rejection Details (if rejected) -->
      <div v-if="submission.status === 'rejected' && submission.rejection_reason" class="bg-red-50 border border-red-200 rounded-xl p-6">
        <div class="flex items-start">
          <svg class="h-6 w-6 text-red-600 shrink-0" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 9v2m0 4h.01m-6.938 4h13.856c1.54 0 2.502-1.667 1.732-3L13.732 4c-.77-1.333-2.694-1.333-3.464 0L3.34 16c-.77 1.333.192 3 1.732 3z" />
          </svg>
          <div class="ml-3 flex-1">
            <h3 class="text-sm font-semibold text-red-900 mb-2">Rejection Reason</h3>
            <p class="text-sm text-red-800">{{ submission.rejection_reason }}</p>
            <p class="text-xs text-red-700 mt-2">Reviewed at: {{ formatDate(submission.reviewed_at) }}</p>
          </div>
        </div>
      </div>

      <!-- Action Buttons -->
      <div v-if="submission.status === 'pending' || submission.status === 'under_review'" class="flex gap-4">
        <button @click="showApproveModal = true" class="flex-1 px-6 py-3 bg-green-600 hover:bg-green-700 text-white font-semibold rounded-lg shadow-sm transition-all focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-green-500">
          <svg class="inline-block h-5 w-5 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z" />
          </svg>
          Approve Submission
        </button>
        <button @click="showRejectModal = true" class="flex-1 px-6 py-3 bg-red-600 hover:bg-red-700 text-white font-semibold rounded-lg shadow-sm transition-all focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-red-500">
          <svg class="inline-block h-5 w-5 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M10 14l2-2m0 0l2-2m-2 2l-2-2m2 2l2 2m7-2a9 9 0 11-18 0 9 9 0 0118 0z" />
          </svg>
          Reject Submission
        </button>
      </div>
    </div>

    <!-- Approve Modal -->
    <Teleport to="body">
      <Transition
        enter-active-class="ease-out duration-300"
        enter-from-class="opacity-0"
        enter-to-class="opacity-100"
        leave-active-class="ease-in duration-200"
        leave-from-class="opacity-100"
        leave-to-class="opacity-0"
      >
        <div v-if="showApproveModal" class="fixed inset-0 z-50 overflow-y-auto" aria-labelledby="modal-title" role="dialog" aria-modal="true">
          <div class="flex items-end justify-center min-h-screen pt-4 px-4 pb-20 text-center sm:block sm:p-0">
            <!-- Background backdrop -->
            <div class="fixed inset-0 bg-black/30 backdrop-blur-sm transition-opacity" @click="showApproveModal = false" aria-hidden="true"></div>
            
            <!-- Center modal vertically -->
            <span class="hidden sm:inline-block sm:align-middle sm:h-screen" aria-hidden="true">&#8203;</span>
            
            <!-- Modal panel -->
            <div class="relative inline-block align-bottom bg-white rounded-2xl text-left overflow-hidden shadow-xl transform transition-all sm:my-8 sm:align-middle sm:max-w-lg sm:w-full z-10">
              <div class="bg-white p-8">
                <div class="flex items-center justify-center h-14 w-14 rounded-full bg-green-100 mx-auto mb-4">
                  <svg class="h-8 w-8 text-green-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z" />
                  </svg>
                </div>
                <h3 class="text-xl font-bold text-gray-900 text-center mb-2" id="modal-title">Approve Submission</h3>
                <p class="text-sm text-gray-600 text-center mb-6">
                  {{ submission.credential_type === 'clinic' 
                    ? 'Are you sure you want to approve this clinic registration?' 
                    : 'Are you sure you want to approve this dermatologist\'s credentials?' }}
                </p>
                <!-- Clinic Info -->
                <div v-if="submission.credential_type === 'clinic' && submission.clinic" class="bg-gray-50 border border-gray-200 rounded-lg p-4 mb-6">
                  <p class="text-sm font-medium text-gray-900">{{ submission.clinic.name }}</p>
                  <p class="text-sm text-gray-600">{{ submission.clinic.email }}</p>
                  <p class="text-sm text-gray-600 mt-1">{{ submission.clinic.city }}, {{ submission.clinic.province }}</p>
                </div>
                <!-- Dermatologist Info -->
                <div v-else class="bg-gray-50 border border-gray-200 rounded-lg p-4 mb-6">
                  <p class="text-sm font-medium text-gray-900">{{ submission.user.name }}</p>
                  <p class="text-sm text-gray-600">{{ submission.user.email }}</p>
                  <p class="text-sm text-gray-600 mt-1">PRC: {{ submission.prc_license_number }}</p>
                </div>
              </div>
              <div class="bg-gray-50 px-8 py-4 sm:flex sm:flex-row-reverse sm:gap-3">
                <button @click="approveSubmission" type="button" :disabled="processing" class="w-full inline-flex justify-center rounded-lg border border-transparent shadow-sm px-4 py-2.5 bg-green-600 text-sm font-semibold text-white hover:bg-green-700 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-green-500 sm:w-auto disabled:opacity-50">
                  {{ processing ? 'Approving...' : 'Confirm Approval' }}
                </button>
                <button @click="showApproveModal = false" type="button" class="mt-3 w-full inline-flex justify-center rounded-lg border border-gray-300 shadow-sm px-4 py-2.5 bg-white text-sm font-semibold text-gray-700 hover:bg-gray-50 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-indigo-500 sm:mt-0 sm:w-auto">
                  Cancel
                </button>
              </div>
            </div>
          </div>
        </div>
      </Transition>
    </Teleport>

    <!-- Reject Modal -->
    <Teleport to="body">
      <Transition
        enter-active-class="ease-out duration-300"
        enter-from-class="opacity-0"
        enter-to-class="opacity-100"
        leave-active-class="ease-in duration-200"
        leave-from-class="opacity-100"
        leave-to-class="opacity-0"
      >
        <div v-if="showRejectModal" class="fixed inset-0 z-50 overflow-y-auto" aria-labelledby="modal-title" role="dialog" aria-modal="true">
          <div class="flex items-end justify-center min-h-screen pt-4 px-4 pb-20 text-center sm:block sm:p-0">
            <!-- Background backdrop -->
            <div class="fixed inset-0 bg-black/30 backdrop-blur-sm transition-opacity" @click="showRejectModal = false" aria-hidden="true"></div>
            
            <!-- Center modal vertically -->
            <span class="hidden sm:inline-block sm:align-middle sm:h-screen" aria-hidden="true">&#8203;</span>
            
            <!-- Modal panel -->
            <div class="relative inline-block align-bottom bg-white rounded-2xl text-left overflow-hidden shadow-xl transform transition-all sm:my-8 sm:align-middle sm:max-w-lg sm:w-full z-10">
              <div class="bg-white p-8">
                <div class="flex items-center justify-center h-14 w-14 rounded-full bg-red-100 mx-auto mb-4">
                  <svg class="h-8 w-8 text-red-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M10 14l2-2m0 0l2-2m-2 2l-2-2m2 2l2 2m7-2a9 9 0 11-18 0 9 9 0 0118 0z" />
                  </svg>
                </div>
                <h3 class="text-xl font-bold text-gray-900 text-center mb-2" id="modal-title">Reject Submission</h3>
                <p class="text-sm text-gray-600 text-center mb-6">Provide a reason for rejecting this submission</p>
                <div class="mb-4">
                  <label for="rejection-reason" class="block text-sm font-medium text-gray-700 mb-2">Rejection Reason *</label>
                  <textarea v-model="rejectionReason" id="rejection-reason" rows="4" class="block w-full px-4 py-3 border border-gray-300 rounded-lg shadow-sm focus:outline-none focus:ring-2 focus:ring-red-500 focus:border-transparent transition" placeholder="Explain why this submission is being rejected..."></textarea>
                  <p v-if="rejectionError" class="mt-2 text-sm text-red-600">{{ rejectionError }}</p>
                </div>
              </div>
              <div class="bg-gray-50 px-8 py-4 sm:flex sm:flex-row-reverse sm:gap-3">
                <button @click="rejectSubmission" type="button" :disabled="processing" class="w-full inline-flex justify-center rounded-lg border border-transparent shadow-sm px-4 py-2.5 bg-red-600 text-sm font-semibold text-white hover:bg-red-700 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-red-500 sm:w-auto disabled:opacity-50">
                  {{ processing ? 'Rejecting...' : 'Confirm Rejection' }}
                </button>
                <button @click="closeRejectModal" type="button" class="mt-3 w-full inline-flex justify-center rounded-lg border border-gray-300 shadow-sm px-4 py-2.5 bg-white text-sm font-semibold text-gray-700 hover:bg-gray-50 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-indigo-500 sm:mt-0 sm:w-auto">
                  Cancel
                </button>
              </div>
            </div>
          </div>
        </div>
      </Transition>
    </Teleport>

    <!-- Document Viewer Modal -->
    <Teleport to="body">
      <Transition
        enter-active-class="ease-out duration-300"
        enter-from-class="opacity-0"
        enter-to-class="opacity-100"
        leave-active-class="ease-in duration-200"
        leave-from-class="opacity-100"
        leave-to-class="opacity-0"
      >
        <div v-if="isDocModalOpen" class="fixed inset-0 z-50 overflow-y-auto" aria-labelledby="modal-title" role="dialog" aria-modal="true">
          <div class="flex items-end justify-center min-h-screen pt-4 px-4 pb-20 text-center sm:block sm:p-0">
            <div class="fixed inset-0 bg-black/40 transition-opacity" @click="closeDocumentModal" aria-hidden="true"></div>
            <span class="hidden sm:inline-block sm:align-middle sm:h-screen" aria-hidden="true">&#8203;</span>
            <div class="relative inline-block align-bottom bg-white rounded-2xl text-left overflow-hidden shadow-xl transform transition-all sm:my-8 sm:align-middle sm:max-w-4xl sm:w-full z-10">
              <div class="bg-white p-6">
                <div class="flex items-center justify-between mb-4">
                  <h3 class="text-lg font-semibold text-gray-900" id="modal-title">{{ selectedDocumentTitle || 'Document' }}</h3>
                  <button @click="closeDocumentModal" class="text-gray-500 hover:text-gray-700">
                    <svg class="h-6 w-6" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12"/></svg>
                  </button>
                </div>
                <div class="max-h-[70vh] overflow-auto flex items-center justify-center bg-gray-50 rounded-lg p-4">
                  <!-- Image loading state -->
                  <div v-if="imageLoading" class="flex items-center justify-center py-12">
                    <svg class="animate-spin h-8 w-8 text-blue-600" fill="none" viewBox="0 0 24 24">
                      <circle class="opacity-25" cx="12" cy="12" r="10" stroke="currentColor" stroke-width="4"></circle>
                      <path class="opacity-75" fill="currentColor" d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4zm2 5.291A7.962 7.962 0 014 12H0c0 3.042 1.135 5.824 3 7.938l3-2.647z"></path>
                    </svg>
                  </div>
                  <!-- Image with error handling -->
                  <img 
                    v-if="selectedDocumentUrl && isImage(selectedDocumentUrl)" 
                    :src="selectedDocumentUrl" 
                    alt="document" 
                    class="max-h-[68vh] object-contain" 
                    :class="{ 'hidden': imageLoading || imageError }"
                    @load="imageLoading = false; imageError = false"
                    @error="imageLoading = false; imageError = true"
                  />
                  <!-- Image error state -->
                  <div v-if="imageError && isImage(selectedDocumentUrl)" class="text-center py-8">
                    <svg class="mx-auto h-12 w-12 text-red-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                      <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 9v2m0 4h.01m-6.938 4h13.856c1.54 0 2.502-1.667 1.732-3L13.732 4c-.77-1.333-2.694-1.333-3.464 0L3.34 16c-.77 1.333.192 3 1.732 3z" />
                    </svg>
                    <p class="mt-2 text-sm text-gray-600">Failed to load image</p>
                    <a :href="selectedDocumentUrl" target="_blank" class="mt-4 inline-flex items-center px-4 py-2 bg-blue-600 text-white rounded-lg hover:bg-blue-700">
                      <svg class="h-4 w-4 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M10 6H6a2 2 0 00-2 2v10a2 2 0 002 2h10a2 2 0 002-2v-4M14 4h6m0 0v6m0-6L10 14" />
                      </svg>
                      Open in New Tab
                    </a>
                  </div>
                  <!-- Non-image file -->
                  <div v-else-if="selectedDocumentUrl && !isImage(selectedDocumentUrl)" class="text-center py-8">
                    <svg class="mx-auto h-12 w-12 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                      <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M7 21h10a2 2 0 002-2V9.414a1 1 0 00-.293-.707l-5.414-5.414A1 1 0 0012.586 3H7a2 2 0 00-2 2v14a2 2 0 002 2z" />
                    </svg>
                    <p class="mt-2 text-sm text-gray-600">Cannot preview this file type</p>
                    <a :href="selectedDocumentUrl" target="_blank" class="mt-4 inline-flex items-center px-4 py-2 bg-blue-600 text-white rounded-lg hover:bg-blue-700">
                      <svg class="h-4 w-4 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 16v1a3 3 0 003 3h10a3 3 0 003-3v-1m-4-4l-4 4m0 0l-4-4m4 4V4" />
                      </svg>
                      Download
                    </a>
                  </div>
                </div>
              </div>
            </div>
          </div>
        </div>
      </Transition>
    </Teleport>
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import { credentialService } from '@/services'
import { useToast } from '@/composables/useToast'

const route = useRoute()
const router = useRouter()
const toast = useToast()
const submission = ref(null)
const loading = ref(true)
const processing = ref(false)
const showApproveModal = ref(false)
const showRejectModal = ref(false)
const rejectionReason = ref('')
const rejectionError = ref('')

// Image modal state
const imageLoading = ref(false)
const imageError = ref(false)

const getInitials = (name) => {
  return name.split(' ').map(n => n[0]).join('').toUpperCase().slice(0, 2)
}

const statusBadgeClass = (status) => {
  const classes = {
    pending: 'bg-yellow-100 text-yellow-800',
    under_review: 'bg-blue-100 text-blue-800',
    approved: 'bg-green-100 text-green-800',
    rejected: 'bg-red-100 text-red-800'
  }
  return classes[status] || 'bg-gray-100 text-gray-800'
}

const statusDotClass = (status) => {
  const classes = {
    pending: 'bg-yellow-600',
    under_review: 'bg-blue-600',
    approved: 'bg-green-600',
    rejected: 'bg-red-600'
  }
  return classes[status] || 'bg-gray-600'
}

const getDocumentUrl = (path) => {
  if (!path) return ''
  // If path already includes http, return as-is
  if (path.startsWith('http://') || path.startsWith('https://')) {
    return path
  }
  const storageBaseUrl = import.meta.env.VITE_STORAGE_BASE_URL || 'http://127.0.0.1:8000/storage'
  // Remove leading slash if present to avoid double slashes
  const cleanPath = path.startsWith('/') ? path.slice(1) : path
  return `${storageBaseUrl}/${cleanPath}`
}

// Document viewer state
const isDocModalOpen = ref(false)
const selectedDocumentUrl = ref('')
const selectedDocumentTitle = ref('')

const openDocumentModal = (url, title = '') => {
  selectedDocumentUrl.value = url
  selectedDocumentTitle.value = title
  imageLoading.value = isImage(url) // Only show loading for images
  imageError.value = false
  isDocModalOpen.value = true
}

const closeDocumentModal = () => {
  isDocModalOpen.value = false
  selectedDocumentUrl.value = ''
  selectedDocumentTitle.value = ''
  imageLoading.value = false
  imageError.value = false
}

const isImage = (url) => {
  if (!url) return false
  return /\.(jpg|jpeg|png|gif|webp|bmp|svg)(\?|$)/i.test(url)
}

const formatDate = (dateString) => {
  if (!dateString) return 'N/A'
  const date = new Date(dateString)
  if (isNaN(date.getTime())) return 'Invalid date'
  return new Intl.DateTimeFormat('en-US', {
    month: 'long',
    day: 'numeric',
    year: 'numeric',
    hour: '2-digit',
    minute: '2-digit'
  }).format(date)
}

const fetchSubmission = async () => {
  try {
    loading.value = true
    const response = await credentialService.getSubmissionById(route.params.id)
    if (response.success) {
      submission.value = response.data
    }
  } catch (error) {
    console.error('Error fetching submission:', error)
  } finally {
    loading.value = false
  }
}

const approveSubmission = async () => {
  try {
    processing.value = true
    await credentialService.approveSubmission(route.params.id)
    router.push('/credentials')
  } catch (error) {
    console.error('Error approving submission:', error)
    toast.error('Failed to approve submission')
  } finally {
    processing.value = false
  }
}

const rejectSubmission = async () => {
  if (!rejectionReason.value.trim()) {
    rejectionError.value = 'Please provide a rejection reason'
    return
  }

  try {
    processing.value = true
    rejectionError.value = ''
    await credentialService.rejectSubmission(route.params.id, rejectionReason.value)
    router.push('/credentials')
  } catch (error) {
    console.error('Error rejecting submission:', error)
    rejectionError.value = 'Failed to reject submission'
  } finally {
    processing.value = false
  }
}

const closeRejectModal = () => {
  showRejectModal.value = false
  rejectionReason.value = ''
  rejectionError.value = ''
}

onMounted(() => {
  fetchSubmission()
})
</script>
