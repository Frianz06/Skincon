<template>
  <div class="p-6">
    <div class="mb-6">
      <router-link to="/crm/customers" class="text-blue-600 hover:text-blue-800 text-sm mb-2 inline-flex items-center">
        <svg class="h-4 w-4 mr-1" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 19l-7-7 7-7" />
        </svg>
        Back to Customers
      </router-link>
    </div>

    <!-- Loading -->
    <div v-if="loading" class="flex justify-center py-12">
      <div class="animate-spin h-8 w-8 border-4 border-blue-500 rounded-full border-t-transparent"></div>
    </div>

    <!-- Error -->
    <div v-else-if="error" class="bg-red-50 text-red-600 p-4 rounded-lg">
      {{ error }}
      <button @click="loadCustomer" class="underline ml-2">Retry</button>
    </div>

    <template v-else-if="customer">
      <!-- Header Card -->
      <div class="bg-white rounded-lg shadow p-6 mb-6">
        <div class="flex justify-between items-start">
          <div class="flex items-center space-x-4">
            <div class="h-16 w-16 bg-blue-100 rounded-full flex items-center justify-center">
              <span class="text-blue-600 font-bold text-xl">{{ getInitials(customer) }}</span>
            </div>
            <div>
              <h1 class="text-2xl font-bold text-gray-800">{{ customer.first_name }} {{ customer.last_name || '' }}</h1>
              <div class="flex items-center space-x-2 mt-1">
                <span v-if="customer.email" class="text-sm text-gray-500">{{ customer.email }}</span>
                <span v-if="customer.email && customer.phone" class="text-gray-300">|</span>
                <span v-if="customer.phone" class="text-sm text-gray-500">{{ customer.phone }}</span>
              </div>
              <div class="flex items-center space-x-2 mt-2">
                <span :class="segmentBadgeClass(customer.segment)" class="px-2 py-1 text-xs font-medium rounded-full">{{ formatLabel(customer.segment) }}</span>
                <span :class="statusBadgeClass(customer.status)" class="px-2 py-1 text-xs font-medium rounded-full">{{ formatLabel(customer.status) }}</span>
                <span v-for="tag in customer.tags" :key="tag.id" class="px-2 py-0.5 text-xs rounded"
                  :style="{ backgroundColor: (tag.color || '#e5e7eb') + '20', color: tag.color || '#6b7280' }">
                  {{ tag.name }}
                </span>
              </div>
            </div>
          </div>
          <router-link v-if="canManage" :to="`/crm/customers/${customer.id}/edit`"
            class="bg-blue-600 text-white px-4 py-2 rounded-lg hover:bg-blue-700 transition-colors text-sm">
            Edit
          </router-link>
        </div>

        <!-- Stats -->
        <div class="mt-6">
          <CustomerStatsCard :customer="customer" />
        </div>
      </div>

      <!-- Tabs -->
      <div class="bg-white rounded-lg shadow">
        <div class="border-b border-gray-200">
          <nav class="flex -mb-px">
            <button v-for="tab in tabs" :key="tab.key" @click="activeTab = tab.key"
              :class="activeTab === tab.key ? 'border-blue-500 text-blue-600' : 'border-transparent text-gray-500 hover:text-gray-700 hover:border-gray-300'"
              class="px-6 py-3 text-sm font-medium border-b-2 transition-colors">
              {{ tab.label }}
            </button>
          </nav>
        </div>

        <div class="p-6">
          <!-- Timeline Tab -->
          <div v-if="activeTab === 'timeline'">
            <InteractionTimeline :customer-id="customer.id" :can-manage="canManage" @interaction-added="loadCustomer" />
          </div>

          <!-- Tasks Tab -->
          <div v-if="activeTab === 'tasks'">
            <!-- Add task form -->
            <div v-if="canManage" class="mb-4">
              <button v-if="!showTaskForm" @click="showTaskForm = true" class="text-sm text-blue-600 hover:text-blue-800 font-medium">+ Add Task</button>
              <div v-else class="bg-gray-50 rounded-lg p-4">
                <div class="grid grid-cols-1 md:grid-cols-2 gap-3">
                  <input v-model="newTask.title" type="text" placeholder="Task title"
                    class="px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500" />
                  <select v-model="newTask.priority" class="px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500">
                    <option value="low">Low</option>
                    <option value="medium">Medium</option>
                    <option value="high">High</option>
                    <option value="urgent">Urgent</option>
                  </select>
                </div>
                <textarea v-model="newTask.description" rows="2" placeholder="Description..." class="w-full mt-3 px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500"></textarea>
                <input v-model="newTask.due_date" type="date" class="mt-3 px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500" />
                <div class="flex justify-end space-x-2 mt-3">
                  <button @click="showTaskForm = false" class="px-3 py-1.5 text-sm text-gray-600 border border-gray-300 rounded-lg hover:bg-gray-50">Cancel</button>
                  <button @click="createTask" :disabled="savingTask" class="px-3 py-1.5 text-sm bg-blue-600 text-white rounded-lg hover:bg-blue-700 disabled:opacity-50">
                    {{ savingTask ? 'Creating...' : 'Create Task' }}
                  </button>
                </div>
              </div>
            </div>

            <!-- Tasks list -->
            <div v-if="loadingTasks" class="flex justify-center py-8">
              <div class="animate-spin h-6 w-6 border-4 border-blue-500 rounded-full border-t-transparent"></div>
            </div>
            <div v-else-if="tasks.length === 0" class="text-center py-8 text-gray-500 text-sm">No tasks yet.</div>
            <div v-else class="space-y-3">
              <div v-for="task in tasks" :key="task.id" class="flex items-center justify-between border border-gray-200 rounded-lg p-3">
                <div class="flex items-center space-x-3">
                  <button v-if="canManage && task.status !== 'completed'" @click="completeTask(task.id)"
                    class="h-5 w-5 rounded border-2 border-gray-300 hover:border-blue-500 flex-shrink-0"></button>
                  <div v-else class="h-5 w-5 rounded bg-green-500 flex-shrink-0 flex items-center justify-center">
                    <svg class="h-3 w-3 text-white" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="3" d="M5 13l4 4L19 7" /></svg>
                  </div>
                  <div>
                    <p :class="task.status === 'completed' ? 'line-through text-gray-400' : 'text-gray-900'" class="text-sm font-medium">{{ task.title }}</p>
                    <p class="text-xs text-gray-500">
                      <span v-if="task.due_date" :class="isOverdue(task) ? 'text-red-500 font-medium' : ''">Due {{ formatDate(task.due_date) }}</span>
                      <span v-if="task.assignee"> &middot; {{ task.assignee.name }}</span>
                    </p>
                  </div>
                </div>
                <span :class="priorityBadgeClass(task.priority)" class="px-2 py-0.5 text-xs font-medium rounded-full">{{ task.priority }}</span>
              </div>
            </div>
          </div>

          <!-- Notes Tab -->
          <div v-if="activeTab === 'notes'">
            <div class="mb-4">
              <textarea v-model="quickNote" rows="3" placeholder="Write a quick note..."
                class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500"></textarea>
              <div class="flex justify-end mt-2">
                <button @click="saveNote" :disabled="savingNote || !quickNote.trim()"
                  class="px-4 py-2 bg-blue-600 text-white rounded-lg hover:bg-blue-700 disabled:opacity-50 text-sm">
                  {{ savingNote ? 'Saving...' : 'Add Note' }}
                </button>
              </div>
            </div>
            <InteractionTimeline :customer-id="customer.id" :can-manage="false" :key="noteRefreshKey" />
          </div>

          <!-- Medical Records Tab (PIMS - For Derma Eyes Only) -->
          <div v-if="activeTab === 'medical-records'">
            <!-- Loading -->
            <div v-if="loadingMedicalRecords" class="flex justify-center py-12">
              <div class="animate-spin h-6 w-6 border-4 border-blue-500 rounded-full border-t-transparent"></div>
            </div>

            <!-- Error -->
            <div v-else-if="medicalRecordsError" class="bg-red-50 text-red-600 p-4 rounded-lg text-sm">
              {{ medicalRecordsError }}
              <button @click="loadMedicalRecords(true)" class="underline ml-2">Retry</button>
            </div>

            <!-- Content -->
            <template v-else-if="medicalRecords">
              <!-- Patient Profile Card -->
              <div class="bg-gradient-to-r from-blue-50 to-indigo-50 border border-blue-200 rounded-xl p-5 mb-6">
                <div class="flex items-center justify-between mb-3">
                  <h3 class="text-sm font-semibold text-blue-900 uppercase tracking-wider">Patient Health Profile</h3>
                  <div class="flex gap-2">
                    <span v-if="medicalRecords.patient_profile?.consent_data_storage" class="px-2 py-0.5 text-xs bg-green-100 text-green-700 rounded-full">Data Consent</span>
                    <span v-if="medicalRecords.patient_profile?.consent_image_storage" class="px-2 py-0.5 text-xs bg-green-100 text-green-700 rounded-full">Image Consent</span>
                    <span v-if="medicalRecords.patient_profile?.consent_telemedicine" class="px-2 py-0.5 text-xs bg-green-100 text-green-700 rounded-full">Telemedicine Consent</span>
                  </div>
                </div>
                <div v-if="medicalRecords.patient_profile" class="grid grid-cols-2 md:grid-cols-4 gap-4">
                  <div>
                    <p class="text-xs text-gray-500">Skin Type</p>
                    <p class="text-sm font-medium text-gray-800">{{ formatSkinType(medicalRecords.patient_profile.skin_type) || '—' }}</p>
                  </div>
                  <div>
                    <p class="text-xs text-gray-500">Blood Type</p>
                    <p class="text-sm font-medium text-gray-800">{{ medicalRecords.patient_profile.blood_type || '—' }}</p>
                  </div>
                  <div>
                    <p class="text-xs text-gray-500">Allergies</p>
                    <div v-if="medicalRecords.patient_profile.allergies" class="flex flex-wrap gap-1 mt-0.5">
                      <span v-for="a in csvToArray(medicalRecords.patient_profile.allergies)" :key="a" class="px-1.5 py-0.5 text-xs bg-red-50 text-red-700 rounded">{{ a }}</span>
                    </div>
                    <p v-else class="text-sm text-gray-400">None reported</p>
                  </div>
                  <div>
                    <p class="text-xs text-gray-500">Current Medications</p>
                    <div v-if="medicalRecords.patient_profile.current_medications" class="flex flex-wrap gap-1 mt-0.5">
                      <span v-for="m in csvToArray(medicalRecords.patient_profile.current_medications)" :key="m" class="px-1.5 py-0.5 text-xs bg-blue-50 text-blue-700 rounded">{{ m }}</span>
                    </div>
                    <p v-else class="text-sm text-gray-400">None</p>
                  </div>
                  <div class="col-span-2">
                    <p class="text-xs text-gray-500">Medical Conditions</p>
                    <div v-if="medicalRecords.patient_profile.medical_conditions" class="flex flex-wrap gap-1 mt-0.5">
                      <span v-for="c in csvToArray(medicalRecords.patient_profile.medical_conditions)" :key="c" class="px-1.5 py-0.5 text-xs bg-amber-50 text-amber-700 rounded">{{ c }}</span>
                    </div>
                    <p v-else class="text-sm text-gray-400">None reported</p>
                  </div>
                </div>
                <div v-else class="text-sm text-gray-500">No patient health profile on file.</div>
              </div>

              <!-- Summary Stats -->
              <div v-if="medicalRecords.summary" class="grid grid-cols-2 md:grid-cols-4 gap-4 mb-6">
                <div class="bg-white border rounded-lg p-4 text-center">
                  <p class="text-2xl font-bold text-blue-600">{{ medicalRecords.summary.total_consultations ?? 0 }}</p>
                  <p class="text-xs text-gray-500 mt-1">Consultations</p>
                </div>
                <div class="bg-white border rounded-lg p-4 text-center">
                  <p class="text-2xl font-bold text-purple-600">{{ medicalRecords.summary.total_appointments ?? 0 }}</p>
                  <p class="text-xs text-gray-500 mt-1">Appointments</p>
                </div>
                <div class="bg-white border rounded-lg p-4 text-center">
                  <p class="text-2xl font-bold text-orange-600">{{ medicalRecords.summary.total_referrals ?? 0 }}</p>
                  <p class="text-xs text-gray-500 mt-1">Referrals</p>
                </div>
                <div class="bg-white border rounded-lg p-4 text-center">
                  <p class="text-2xl font-bold text-green-600">{{ medicalRecords.summary.active_prescriptions_count ?? 0 }}</p>
                  <p class="text-xs text-gray-500 mt-1">Active Prescriptions</p>
                </div>
              </div>

              <!-- Active Prescriptions -->
              <div v-if="medicalRecords.active_prescriptions?.length" class="mb-6">
                <h3 class="text-sm font-semibold text-gray-700 uppercase tracking-wider mb-3">Active Prescriptions</h3>
                <div class="grid grid-cols-1 md:grid-cols-2 gap-3">
                  <div v-for="(rx, idx) in medicalRecords.active_prescriptions" :key="idx" class="border border-green-200 bg-green-50 rounded-lg p-4">
                    <div v-for="item in rx.items" :key="item.medication_name" class="flex justify-between items-start mb-2 last:mb-0">
                      <div>
                        <p class="text-sm font-medium text-gray-900">{{ item.medication_name }}</p>
                        <p class="text-xs text-gray-500">{{ item.dosage }} &middot; {{ item.frequency }} &middot; {{ item.duration }}</p>
                        <p v-if="item.instructions" class="text-xs text-gray-400 mt-0.5">{{ item.instructions }}</p>
                      </div>
                      <span class="px-1.5 py-0.5 text-xs bg-green-100 text-green-700 rounded capitalize">{{ item.type }}</span>
                    </div>
                    <p v-if="rx.valid_until" class="text-xs text-gray-400 mt-2 pt-2 border-t">Valid until {{ formatDateFull(rx.valid_until) }}</p>
                  </div>
                </div>
              </div>

              <!-- Consultation History -->
              <div class="mb-6">
                <h3 class="text-sm font-semibold text-gray-700 uppercase tracking-wider mb-3">Consultation History</h3>
                <div v-if="!medicalRecords.consultations?.length" class="text-center py-8 text-gray-400 text-sm">No consultations on record.</div>
                <div v-else class="space-y-3">
                  <div v-for="consult in medicalRecords.consultations" :key="consult.id" class="border border-gray-200 rounded-lg overflow-hidden">
                    <!-- Consultation Header (clickable to expand) -->
                    <button @click="toggleConsultation(consult.id)" class="w-full px-4 py-3 flex items-center justify-between bg-gray-50 hover:bg-gray-100 transition-colors text-left">
                      <div class="flex items-center gap-3">
                        <span class="text-sm font-mono text-gray-600">{{ consult.consultation_number }}</span>
                        <span :class="consultationTypeBadge(consult.type)" class="px-1.5 py-0.5 text-xs rounded capitalize">{{ formatLabel(consult.type) }}</span>
                        <span :class="consultationStatusBadge(consult.status)" class="px-1.5 py-0.5 text-xs rounded capitalize">{{ formatLabel(consult.status) }}</span>
                        <span v-if="consult.diagnosis" class="text-sm font-medium text-gray-900">{{ consult.diagnosis.condition_name }}</span>
                      </div>
                      <div class="flex items-center gap-3">
                        <span class="text-xs text-gray-400">{{ formatDateFull(consult.created_at) }}</span>
                        <span v-if="consult.dermatologist" class="text-xs text-gray-500">Dr. {{ consult.dermatologist.name }}</span>
                        <svg :class="expandedConsultations.has(consult.id) ? 'rotate-180' : ''" class="h-4 w-4 text-gray-400 transition-transform" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 9l-7 7-7-7" />
                        </svg>
                      </div>
                    </button>

                    <!-- Consultation Detail (expanded) -->
                    <div v-if="expandedConsultations.has(consult.id)" class="p-4 border-t space-y-4">
                      <!-- Chief Complaint & Symptoms -->
                      <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
                        <div v-if="consult.chief_complaint">
                          <p class="text-xs text-gray-500 font-medium uppercase">Chief Complaint</p>
                          <p class="text-sm text-gray-800 mt-1">{{ consult.chief_complaint }}</p>
                        </div>
                        <div v-if="consult.symptoms">
                          <p class="text-xs text-gray-500 font-medium uppercase">Symptoms</p>
                          <p class="text-sm text-gray-800 mt-1">{{ consult.symptoms }}</p>
                        </div>
                        <div v-if="consult.duration_of_symptoms">
                          <p class="text-xs text-gray-500 font-medium uppercase">Duration</p>
                          <p class="text-sm text-gray-800 mt-1">{{ consult.duration_of_symptoms }}</p>
                        </div>
                        <div v-if="consult.previous_treatments">
                          <p class="text-xs text-gray-500 font-medium uppercase">Previous Treatments</p>
                          <p class="text-sm text-gray-800 mt-1">{{ consult.previous_treatments }}</p>
                        </div>
                      </div>

                      <!-- Diagnosis -->
                      <div v-if="consult.diagnosis" class="bg-indigo-50 border border-indigo-200 rounded-lg p-4">
                        <div class="flex items-center gap-2 mb-2">
                          <h4 class="text-sm font-semibold text-indigo-900">Diagnosis</h4>
                          <span :class="severityBadge(consult.diagnosis.severity)" class="px-1.5 py-0.5 text-xs rounded capitalize">{{ consult.diagnosis.severity }}</span>
                          <span v-for="icd in (consult.diagnosis.icd_codes || [])" :key="icd" class="px-1.5 py-0.5 text-xs bg-gray-200 text-gray-700 rounded font-mono">{{ icd }}</span>
                        </div>
                        <p class="text-sm font-medium text-gray-900">{{ consult.diagnosis.condition_name }}</p>
                        <p v-if="consult.diagnosis.description" class="text-sm text-gray-600 mt-1">{{ consult.diagnosis.description }}</p>
                        <p v-if="consult.diagnosis.recommendations" class="text-sm text-gray-600 mt-2">
                          <span class="font-medium">Recommendations:</span> {{ consult.diagnosis.recommendations }}
                        </p>
                        <p v-if="consult.diagnosis.follow_up_date" class="text-xs text-indigo-600 mt-2">Follow-up: {{ formatDateFull(consult.diagnosis.follow_up_date) }}</p>

                        <!-- Prescription Items -->
                        <div v-if="consult.diagnosis.prescription?.items?.length" class="mt-3 pt-3 border-t border-indigo-200">
                          <p class="text-xs font-medium text-indigo-800 mb-2">Prescription</p>
                          <div class="space-y-1">
                            <div v-for="item in consult.diagnosis.prescription.items" :key="item.medication_name" class="flex items-center justify-between text-sm">
                              <div>
                                <span class="font-medium text-gray-900">{{ item.medication_name }}</span>
                                <span class="text-gray-500 ml-2">{{ item.dosage }}</span>
                              </div>
                              <span class="text-xs text-gray-400">{{ item.frequency }} &middot; {{ item.duration }}</span>
                            </div>
                          </div>
                        </div>
                      </div>

                      <!-- Clinical Images -->
                      <div v-if="consult.images?.length && medicalRecords.patient_profile?.consent_image_storage">
                        <p class="text-xs text-gray-500 font-medium uppercase mb-2">Clinical Images</p>
                        <div class="flex flex-wrap gap-2">
                          <div v-for="img in consult.images" :key="img.id" class="relative group">
                            <img :src="img.image_url" :alt="img.body_part || 'Clinical photo'" class="h-20 w-20 object-cover rounded-lg border" />
                            <div v-if="img.body_part" class="absolute bottom-0 left-0 right-0 bg-black/50 text-white text-xs px-1 py-0.5 rounded-b-lg text-center truncate">{{ img.body_part }}</div>
                          </div>
                        </div>
                      </div>
                      <div v-else-if="consult.images?.length && !medicalRecords.patient_profile?.consent_image_storage" class="text-xs text-amber-600 bg-amber-50 p-2 rounded">
                        {{ consult.images.length }} clinical image(s) available — patient has not consented to image viewing.
                      </div>
                    </div>
                  </div>
                </div>
              </div>

              <!-- Referral History -->
              <div v-if="medicalRecords.referrals?.length" class="mb-6">
                <h3 class="text-sm font-semibold text-gray-700 uppercase tracking-wider mb-3">Referral History</h3>
                <div class="space-y-3">
                  <div v-for="ref in medicalRecords.referrals" :key="ref.id" class="border border-gray-200 rounded-lg p-4">
                    <div class="flex items-center justify-between mb-2">
                      <div class="flex items-center gap-2">
                        <span class="text-sm font-mono text-gray-600">{{ ref.referral_number }}</span>
                        <span :class="referralUrgencyBadge(ref.urgency)" class="px-1.5 py-0.5 text-xs rounded capitalize">{{ ref.urgency }}</span>
                        <span :class="referralStatusBadge(ref.status)" class="px-1.5 py-0.5 text-xs rounded capitalize">{{ formatLabel(ref.status) }}</span>
                      </div>
                      <span class="text-xs text-gray-400">{{ formatDateFull(ref.created_at) }}</span>
                    </div>
                    <p class="text-sm text-gray-800">{{ ref.reason }}</p>
                    <div class="flex items-center gap-4 mt-2 text-xs text-gray-500">
                      <span v-if="ref.referring_dermatologist">From: <strong>Dr. {{ ref.referring_dermatologist.name }}</strong></span>
                      <span v-if="ref.referred_dermatologist">To: <strong>Dr. {{ ref.referred_dermatologist.name }}</strong></span>
                    </div>
                    <p v-if="ref.clinical_notes" class="text-sm text-gray-600 mt-2 pt-2 border-t italic">{{ ref.clinical_notes }}</p>
                  </div>
                </div>
              </div>

              <!-- Appointment History -->
              <div v-if="medicalRecords.appointments?.length">
                <h3 class="text-sm font-semibold text-gray-700 uppercase tracking-wider mb-3">Appointment History</h3>
                <div class="overflow-x-auto">
                  <table class="min-w-full divide-y divide-gray-200">
                    <thead class="bg-gray-50">
                      <tr>
                        <th class="px-4 py-2 text-left text-xs font-medium text-gray-500 uppercase">Date</th>
                        <th class="px-4 py-2 text-left text-xs font-medium text-gray-500 uppercase">Service</th>
                        <th class="px-4 py-2 text-left text-xs font-medium text-gray-500 uppercase">Dermatologist</th>
                        <th class="px-4 py-2 text-left text-xs font-medium text-gray-500 uppercase">Clinic</th>
                        <th class="px-4 py-2 text-left text-xs font-medium text-gray-500 uppercase">Status</th>
                        <th class="px-4 py-2 text-left text-xs font-medium text-gray-500 uppercase">Notes</th>
                      </tr>
                    </thead>
                    <tbody class="divide-y divide-gray-200">
                      <tr v-for="apt in medicalRecords.appointments" :key="apt.id" class="hover:bg-gray-50">
                        <td class="px-4 py-3 text-sm text-gray-800">{{ formatDateFull(apt.appointment_date) }}</td>
                        <td class="px-4 py-3 text-sm text-gray-600">{{ apt.service?.name || '—' }}</td>
                        <td class="px-4 py-3 text-sm text-gray-600">{{ apt.dermatologist?.name ? 'Dr. ' + apt.dermatologist.name : '—' }}</td>
                        <td class="px-4 py-3 text-sm text-gray-600">{{ apt.clinic?.name || '—' }}</td>
                        <td class="px-4 py-3">
                          <span :class="appointmentStatusBadge(apt.status)" class="px-1.5 py-0.5 text-xs rounded capitalize">{{ formatLabel(apt.status) }}</span>
                        </td>
                        <td class="px-4 py-3 text-xs text-gray-500 max-w-xs truncate">{{ apt.clinic_notes || apt.patient_notes || '—' }}</td>
                      </tr>
                    </tbody>
                  </table>
                </div>
              </div>

              <!-- Empty state when no medical data at all -->
              <div v-if="!medicalRecords.consultations?.length && !medicalRecords.referrals?.length && !medicalRecords.appointments?.length" class="text-center py-12 text-gray-400">
                <svg class="mx-auto h-12 w-12 text-gray-300 mb-3" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="1.5" d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z" />
                </svg>
                <p class="text-sm">No medical records found for this patient.</p>
              </div>
            </template>
          </div>
        </div>
      </div>
    </template>
  </div>
</template>

<script setup>
import { ref, computed, onMounted, watch } from 'vue'
import { useRoute } from 'vue-router'
import { useAuthStore } from '@/stores/auth'
import { crmService } from '@/services/crm'
import { useToast } from '@/composables/useToast'
import CustomerStatsCard from '@/components/crm/CustomerStatsCard.vue'
import InteractionTimeline from '@/components/crm/InteractionTimeline.vue'

const route = useRoute()
const auth = useAuthStore()
const toast = useToast()

const loading = ref(true)
const error = ref(null)
const customer = ref(null)
const activeTab = ref('timeline')

const canManage = computed(() => auth.bypassesRbac || auth.hasPermission('manage_crm_customers'))
const canViewMedicalRecords = computed(() => auth.bypassesRbac || auth.user?.roles?.includes('owner') || auth.user?.roles?.includes('dermatologist'))

const tabs = computed(() => {
  const baseTabs = [
    { key: 'timeline', label: 'Timeline' },
    { key: 'tasks', label: 'Tasks' },
    { key: 'notes', label: 'Notes' },
  ]
  if (canViewMedicalRecords.value && customer.value?.user_id) {
    baseTabs.push({ key: 'medical-records', label: 'Medical Records' })
  }
  return baseTabs
})

// Tasks
const tasks = ref([])
const loadingTasks = ref(false)
const showTaskForm = ref(false)
const savingTask = ref(false)
const newTask = ref({ title: '', description: '', priority: 'medium', due_date: '' })

// Notes
const quickNote = ref('')
const savingNote = ref(false)
const noteRefreshKey = ref(0)

// Medical Records (PIMS)
const medicalRecords = ref(null)
const loadingMedicalRecords = ref(false)
const medicalRecordsError = ref(null)
const expandedConsultations = ref(new Set())

const loadMedicalRecords = async (force = false) => {
  if (medicalRecords.value && !force) return
  loadingMedicalRecords.value = true
  medicalRecordsError.value = null
  try {
    const response = await crmService.getCustomerMedicalRecords(route.params.id)
    medicalRecords.value = response.data
  } catch (err) {
    medicalRecordsError.value = err.response?.data?.message || 'Failed to load medical records'
  } finally {
    loadingMedicalRecords.value = false
  }
}

watch(activeTab, (tab) => {
  if (tab === 'medical-records' && !medicalRecords.value) {
    loadMedicalRecords()
  }
})

const toggleConsultation = (id) => {
  if (expandedConsultations.value.has(id)) {
    expandedConsultations.value.delete(id)
  } else {
    expandedConsultations.value.add(id)
  }
  expandedConsultations.value = new Set(expandedConsultations.value) // trigger reactivity
}

const loadCustomer = async () => {
  loading.value = true
  error.value = null
  try {
    const response = await crmService.getCustomer(route.params.id)
    customer.value = response.data
    await loadTasks()
  } catch (err) {
    error.value = err.response?.data?.message || 'Failed to load customer'
  } finally {
    loading.value = false
  }
}

const loadTasks = async () => {
  loadingTasks.value = true
  try {
    const response = await crmService.getTasks({ customer_id: route.params.id, per_page: 50 })
    tasks.value = response.data || []
  } catch (err) {
    console.error('Failed to load tasks:', err)
  } finally {
    loadingTasks.value = false
  }
}

const createTask = async () => {
  if (!newTask.value.title?.trim()) return
  savingTask.value = true
  try {
    await crmService.createTask({ ...newTask.value, customer_id: route.params.id })
    showTaskForm.value = false
    newTask.value = { title: '', description: '', priority: 'medium', due_date: '' }
    await loadTasks()
  } catch (err) {
    toast.error(err.response?.data?.message || 'Failed to create task')
  } finally {
    savingTask.value = false
  }
}

const completeTask = async (taskId) => {
  try {
    await crmService.completeTask(taskId)
    await loadTasks()
  } catch (err) {
    toast.error(err.response?.data?.message || 'Failed to complete task')
  }
}

const saveNote = async () => {
  if (!quickNote.value.trim()) return
  savingNote.value = true
  try {
    await crmService.createInteraction({
      customer_id: route.params.id,
      type: 'note',
      subject: 'Quick Note',
      notes: quickNote.value,
    })
    quickNote.value = ''
    noteRefreshKey.value++
  } catch (err) {
    toast.error(err.response?.data?.message || 'Failed to save note')
  } finally {
    savingNote.value = false
  }
}

const getInitials = (c) => ((c.first_name?.[0] || '') + (c.last_name?.[0] || '')).toUpperCase() || '?'
const segmentBadgeClass = (s) => ({ new: 'bg-blue-100 text-blue-800', regular: 'bg-gray-100 text-gray-800', loyal: 'bg-green-100 text-green-800', vip: 'bg-yellow-100 text-yellow-800' }[s] || 'bg-gray-100 text-gray-800')
const statusBadgeClass = (s) => ({ active: 'bg-green-100 text-green-800', inactive: 'bg-gray-100 text-gray-800', churned: 'bg-red-100 text-red-800' }[s] || 'bg-gray-100 text-gray-800')
const priorityBadgeClass = (p) => ({ urgent: 'bg-red-100 text-red-800', high: 'bg-orange-100 text-orange-800', medium: 'bg-yellow-100 text-yellow-800', low: 'bg-gray-100 text-gray-800' }[p] || 'bg-gray-100 text-gray-800')
const formatLabel = (val) => val?.replace(/_/g, ' ').replace(/\b\w/g, l => l.toUpperCase()) || '-'
const formatDate = (date) => date ? new Date(date).toLocaleDateString('en-US', { month: 'short', day: 'numeric' }) : ''
const isOverdue = (task) => task.status !== 'completed' && task.due_date && new Date(task.due_date) < new Date()

// Medical Records helpers
const csvToArray = (str) => str ? str.split(',').map(s => s.trim()).filter(Boolean) : []
const formatSkinType = (t) => ({ type_1: 'Type I - Very Fair', type_2: 'Type II - Fair', type_3: 'Type III - Medium', type_4: 'Type IV - Olive', type_5: 'Type V - Brown', type_6: 'Type VI - Dark' }[t] || t || '')
const formatDateFull = (d) => d ? new Date(d).toLocaleDateString('en-US', { year: 'numeric', month: 'short', day: 'numeric' }) : ''
const severityBadge = (s) => ({ mild: 'bg-green-100 text-green-800', moderate: 'bg-yellow-100 text-yellow-800', severe: 'bg-orange-100 text-orange-800', critical: 'bg-red-100 text-red-800' }[s] || 'bg-gray-100 text-gray-800')
const consultationTypeBadge = (t) => ({ online_chat: 'bg-blue-100 text-blue-800', online_video: 'bg-purple-100 text-purple-800', in_person: 'bg-green-100 text-green-800' }[t] || 'bg-gray-100 text-gray-800')
const consultationStatusBadge = (s) => ({ pending: 'bg-yellow-100 text-yellow-800', assigned: 'bg-blue-100 text-blue-800', in_progress: 'bg-indigo-100 text-indigo-800', completed: 'bg-green-100 text-green-800', cancelled: 'bg-red-100 text-red-800' }[s] || 'bg-gray-100 text-gray-800')
const referralUrgencyBadge = (u) => ({ routine: 'bg-gray-100 text-gray-700', soon: 'bg-yellow-100 text-yellow-800', urgent: 'bg-red-100 text-red-800' }[u] || 'bg-gray-100 text-gray-800')
const referralStatusBadge = (s) => ({ pending: 'bg-yellow-100 text-yellow-800', accepted: 'bg-green-100 text-green-800', declined: 'bg-red-100 text-red-800', completed: 'bg-blue-100 text-blue-800', cancelled: 'bg-gray-100 text-gray-800' }[s] || 'bg-gray-100 text-gray-800')
const appointmentStatusBadge = (s) => ({ pending: 'bg-yellow-100 text-yellow-800', confirmed: 'bg-blue-100 text-blue-800', in_progress: 'bg-indigo-100 text-indigo-800', completed: 'bg-green-100 text-green-800', cancelled: 'bg-red-100 text-red-800', no_show: 'bg-gray-100 text-gray-800' }[s] || 'bg-gray-100 text-gray-800')

onMounted(loadCustomer)
</script>
