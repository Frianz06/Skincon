<template>
  <div class="pb-20 lg:pb-0">
    <!-- Back Button -->
    <button @click="$router.back()" class="flex items-center text-gray-600 hover:text-gray-900 mb-6">
      <svg class="h-5 w-5 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 19l-7-7 7-7" />
      </svg>
      Back
    </button>

    <!-- Loading State -->
    <div v-if="loadingDermatologist" class="flex items-center justify-center py-16">
      <div class="animate-spin rounded-full h-10 w-10 border-b-2 border-blue-600"></div>
    </div>

    <div v-else class="max-w-3xl mx-auto">
      <h1 class="text-2xl lg:text-3xl font-bold text-gray-900 mb-6">Book Consultation</h1>

      <!-- Dermatologist Info Card -->
      <div v-if="dermatologist" class="bg-white border border-gray-200 rounded-xl p-6 mb-6">
        <div class="flex items-center gap-4">
          <div class="h-16 w-16 rounded-full bg-gradient-to-br from-blue-500 to-blue-600 flex items-center justify-center flex-shrink-0 overflow-hidden">
            <img v-if="dermatologist.profile_picture" :src="dermatologist.profile_picture" :alt="dermatologist.name" class="h-full w-full object-cover" />
            <span v-else class="text-white font-bold text-xl">{{ getInitials(dermatologist.name) }}</span>
          </div>
          <div class="flex-1">
            <h2 class="text-xl font-semibold text-gray-900">{{ dermatologist.name.startsWith('Dr.') ? dermatologist.name : 'Dr. ' + dermatologist.name }}</h2>
            <p class="text-gray-500">{{ formatSpecialties(dermatologist.specialties) }}</p>
            <div class="flex items-center mt-1">
              <svg class="h-4 w-4 text-yellow-400 fill-current" viewBox="0 0 20 20">
                <path d="M10 15l-5.878 3.09 1.123-6.545L.489 6.91l6.572-.955L10 0l2.939 5.955 6.572.955-4.756 4.635 1.123 6.545z"/>
              </svg>
              <span class="ml-1 text-sm text-gray-600">{{ dermatologist.average_rating > 0 ? dermatologist.average_rating.toFixed(1) : 'New' }}</span>
            </div>
          </div>
          <div class="text-right">
            <p class="text-sm text-gray-500">Consultation Fee</p>
            <p class="text-2xl font-bold text-blue-600">₱{{ formatPrice(dermatologist.consultation_fee) }}</p>
          </div>
        </div>
      </div>

      <!-- Booking Form -->
      <form @submit.prevent="submitBooking" class="space-y-6">
        <!-- Consultation Type -->
        <div class="bg-white border border-gray-200 rounded-xl p-6">
          <h3 class="text-lg font-semibold text-gray-900 mb-4">Consultation Type</h3>
          <div class="grid grid-cols-2 gap-4">
            <label
              :class="form.type === 'online_chat' ? 'border-blue-500 bg-blue-50 ring-2 ring-blue-200' : 'border-gray-200 hover:border-blue-300'"
              class="flex items-center gap-3 p-4 border-2 rounded-xl cursor-pointer transition-all"
            >
              <input v-model="form.type" type="radio" value="online_chat" class="hidden" />
              <div class="h-10 w-10 rounded-full bg-blue-100 flex items-center justify-center flex-shrink-0">
                <svg class="h-5 w-5 text-blue-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M8 12h.01M12 12h.01M16 12h.01M21 12c0 4.418-4.03 8-9 8a9.863 9.863 0 01-4.255-.949L3 20l1.395-3.72C3.512 15.042 3 13.574 3 12c0-4.418 4.03-8 9-8s9 3.582 9 8z" />
                </svg>
              </div>
              <div>
                <p class="text-sm font-semibold text-gray-900">Online Chat</p>
                <p class="text-xs text-gray-500">Text-based consultation</p>
              </div>
            </label>
            <label
              :class="form.type === 'in_person' ? 'border-green-500 bg-green-50 ring-2 ring-green-200' : 'border-gray-200 hover:border-green-300'"
              class="flex items-center gap-3 p-4 border-2 rounded-xl cursor-pointer transition-all"
            >
              <input v-model="form.type" type="radio" value="in_person" class="hidden" />
              <div class="h-10 w-10 rounded-full bg-green-100 flex items-center justify-center flex-shrink-0">
                <svg class="h-5 w-5 text-green-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17.657 16.657L13.414 20.9a1.998 1.998 0 01-2.827 0l-4.244-4.243a8 8 0 1111.314 0z" />
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 11a3 3 0 11-6 0 3 3 0 016 0z" />
                </svg>
              </div>
              <div>
                <p class="text-sm font-semibold text-gray-900">In-Person Visit</p>
                <p class="text-xs text-gray-500">Visit the clinic</p>
              </div>
            </label>
          </div>
        </div>

        <!-- Schedule Selection -->
        <div class="bg-white border border-gray-200 rounded-xl p-6">
          <h3 class="text-lg font-semibold text-gray-900 mb-4">Preferred Schedule</h3>
          <div>
            <h4 class="text-sm font-medium text-gray-700 mb-1">Select a Date & Time *</h4>
            <p class="text-xs text-gray-400 mb-3">Choose your preferred consultation schedule</p>

            <!-- Date Selector -->
            <div v-if="loadingDates" class="flex items-center justify-center py-4">
              <div class="animate-spin rounded-full h-6 w-6 border-b-2 border-blue-600"></div>
            </div>
            <div v-else-if="availableDates.length === 0" class="text-center py-4">
              <p class="text-gray-500 text-sm">No available dates found for this dermatologist.</p>
            </div>
            <div v-else>
              <div class="flex gap-2 overflow-x-auto pb-2 mb-4">
                <button
                  v-for="dateObj in availableDates"
                  :key="dateObj.date"
                  type="button"
                  @click="selectDate(dateObj.date)"
                  :class="selectedDate === dateObj.date ? 'bg-blue-600 text-white border-blue-600' : 'bg-white text-gray-700 border-gray-200 hover:border-blue-300'"
                  class="flex-shrink-0 px-4 py-3 border-2 rounded-xl text-center transition-colors min-w-[90px]"
                >
                  <p class="text-xs font-medium" :class="selectedDate === dateObj.date ? 'text-blue-100' : 'text-gray-500'">{{ formatDayOfWeek(dateObj.date) }}</p>
                  <p class="text-lg font-bold">{{ formatDayNumber(dateObj.date) }}</p>
                  <p class="text-xs" :class="selectedDate === dateObj.date ? 'text-blue-200' : 'text-gray-400'">{{ formatMonth(dateObj.date) }}</p>
                </button>
              </div>

              <!-- Time Slots -->
              <div v-if="selectedDate">
                <div v-if="loadingSlots" class="flex items-center justify-center py-4">
                  <div class="animate-spin rounded-full h-5 w-5 border-b-2 border-blue-600"></div>
                </div>
                <div v-else-if="availableSlots.length === 0" class="text-center py-4">
                  <p class="text-gray-500 text-sm">No available time slots for this date.</p>
                </div>
                <div v-else class="grid grid-cols-3 sm:grid-cols-4 gap-2">
                  <button
                    v-for="slot in availableSlots"
                    :key="slot.start"
                    type="button"
                    @click="selectedTime = slot.start"
                    :class="selectedTime === slot.start ? 'bg-blue-600 text-white border-blue-600' : 'bg-white text-gray-700 border-gray-200 hover:border-blue-300'"
                    class="px-3 py-2 border-2 rounded-lg text-sm font-medium transition-colors"
                  >
                    {{ slot.formatted_start || formatSlotTime(slot.start) }}
                  </button>
                </div>
              </div>
            </div>
          </div>
        </div>

        <!-- Chief Complaint -->
        <div class="bg-white border border-gray-200 rounded-xl p-6">
          <h3 class="text-lg font-semibold text-gray-900 mb-4">What brings you here?</h3>
          
          <div class="mb-4">
            <label class="block text-sm font-medium text-gray-700 mb-2">Chief Complaint *</label>
            <textarea
              v-model="form.chief_complaint"
              rows="3"
              class="w-full px-4 py-3 border border-gray-300 rounded-xl focus:ring-2 focus:ring-blue-500 focus:border-blue-500 resize-none"
              placeholder="Describe your skin concern or condition..."
              required
            ></textarea>
          </div>

          <div>
            <label class="block text-sm font-medium text-gray-700 mb-2">How long have you had this condition?</label>
            <select
              v-model="form.duration"
              class="w-full px-4 py-3 border border-gray-300 rounded-xl focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
            >
              <option value="">Select duration</option>
              <option value="less_than_week">Less than a week</option>
              <option value="1_2_weeks">1-2 weeks</option>
              <option value="1_month">About a month</option>
              <option value="1_3_months">1-3 months</option>
              <option value="3_6_months">3-6 months</option>
              <option value="more_than_6_months">More than 6 months</option>
            </select>
          </div>
        </div>

        <!-- Upload Photos -->
        <div class="bg-white border border-gray-200 rounded-xl p-6">
          <h3 class="text-lg font-semibold text-gray-900 mb-2">Upload Photos</h3>
          <p class="text-sm text-gray-500 mb-4">Photos help the dermatologist assess your condition better (optional)</p>

          <div class="grid grid-cols-3 gap-4 mb-4">
            <!-- Uploaded Photos -->
            <div
              v-for="(photo, index) in photos"
              :key="index"
              class="relative aspect-square rounded-xl overflow-hidden border-2 border-gray-200"
            >
              <img :src="photo.preview" alt="Uploaded photo" class="w-full h-full object-cover" />
              <button
                type="button"
                @click="removePhoto(index)"
                class="absolute top-1 right-1 p-1 bg-red-500 text-white rounded-full hover:bg-red-600"
              >
                <svg class="h-4 w-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12" />
                </svg>
              </button>
            </div>

            <!-- Add Photo Button -->
            <label
              v-if="photos.length < 5"
              class="aspect-square rounded-xl border-2 border-dashed border-gray-300 flex flex-col items-center justify-center cursor-pointer hover:border-blue-500 hover:bg-blue-50 transition-colors"
            >
              <svg class="h-8 w-8 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 4v16m8-8H4" />
              </svg>
              <span class="text-sm text-gray-500 mt-1">Add Photo</span>
              <input
                type="file"
                accept="image/*"
                class="hidden"
                @change="handlePhotoUpload"
                multiple
              />
            </label>
          </div>

          <p class="text-xs text-gray-400">You can upload up to 5 photos. Max 5MB each.</p>
        </div>

        <!-- Medical History -->
        <div class="bg-white border border-gray-200 rounded-xl p-6">
          <h3 class="text-lg font-semibold text-gray-900 mb-4">Medical History (Optional)</h3>

          <div class="space-y-4">
            <!-- Allergies Checkboxes -->
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">Any allergies?</label>
              <div class="grid grid-cols-2 sm:grid-cols-3 gap-2 mb-2">
                <label v-for="allergy in allergyOptions" :key="allergy" class="flex items-center gap-2 px-3 py-2 border rounded-lg transition-colors" :class="[
                  selectedAllergies.includes(allergy) ? 'bg-blue-50 border-blue-300' : 'border-gray-200 hover:bg-gray-50',
                  selectedAllergies.includes('None') && allergy !== 'None' ? 'opacity-40 cursor-not-allowed' : 'cursor-pointer'
                ]" @click.prevent="toggleAllergy(allergy)">
                  <input type="checkbox" :checked="selectedAllergies.includes(allergy)" :disabled="selectedAllergies.includes('None') && allergy !== 'None'" class="h-4 w-4 rounded border-gray-300 text-blue-600 focus:ring-blue-500 pointer-events-none" />
                  <span class="text-sm text-gray-700">{{ allergy }}</span>
                </label>
              </div>
              <div v-if="selectedAllergies.includes('Other')" class="mt-2">
                <input v-model="otherAllergy" type="text" class="w-full px-4 py-2.5 border border-gray-300 rounded-xl focus:ring-2 focus:ring-blue-500 focus:border-blue-500 text-sm" placeholder="Specify other allergy..." />
              </div>
            </div>

            <!-- Medications Tags -->
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">Current medications</label>
              <div class="flex flex-wrap gap-2 mb-2">
                <span v-for="(med, i) in medicationTags" :key="i" class="inline-flex items-center gap-1 px-3 py-1 bg-blue-50 text-blue-700 text-sm rounded-full">
                  {{ med }}
                  <button type="button" @click="medicationTags.splice(i, 1)" class="text-blue-400 hover:text-blue-600">
                    <svg class="h-3.5 w-3.5" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12" /></svg>
                  </button>
                </span>
              </div>
              <div class="flex gap-2">
                <input v-model="newMedication" type="text" class="flex-1 px-4 py-2.5 border border-gray-300 rounded-xl focus:ring-2 focus:ring-blue-500 focus:border-blue-500 text-sm" placeholder="Type a medication and press Enter" @keydown.enter.prevent="addMedication" />
                <button type="button" @click="addMedication" class="px-3 py-2 bg-gray-100 text-gray-600 rounded-xl hover:bg-gray-200 text-sm">Add</button>
              </div>
            </div>

            <!-- Previous Treatments (unchanged) -->
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">Previous skin treatments</label>
              <textarea
                v-model="form.previous_treatments"
                rows="2"
                class="w-full px-4 py-3 border border-gray-300 rounded-xl focus:ring-2 focus:ring-blue-500 focus:border-blue-500 resize-none"
                placeholder="Any previous treatments for this or similar conditions"
              ></textarea>
            </div>
          </div>
        </div>

        <!-- Payment Summary -->
        <div class="bg-blue-50 border border-blue-100 rounded-xl p-6">
          <h3 class="text-lg font-semibold text-gray-900 mb-4">Payment Summary</h3>
          
          <div class="flex justify-between mb-4 pb-4 border-b border-blue-200">
            <span class="text-gray-600">Consultation Fee</span>
            <span class="font-medium">₱{{ formatPrice(dermatologist?.consultation_fee) }}</span>
          </div>
          <div class="flex justify-between text-lg">
            <span class="font-semibold text-gray-900">Total</span>
            <span class="font-bold text-blue-600">₱{{ formatPrice(dermatologist?.consultation_fee) }}</span>
          </div>
        </div>

        <!-- Error Message -->
        <div v-if="error" class="bg-red-50 border border-red-200 rounded-xl p-4">
          <p class="text-red-600">{{ error }}</p>
        </div>

        <!-- Terms & Conditions -->
        <div class="bg-white border border-gray-200 rounded-xl p-6">
          <label class="flex items-start gap-3 cursor-pointer">
            <input
              type="checkbox"
              v-model="termsAccepted"
              class="mt-1 h-4 w-4 rounded border-gray-300 text-blue-600 focus:ring-blue-500"
            />
            <span class="text-sm text-gray-700">
              I have read and agree to the
              <button type="button" @click="showTermsModal = true" class="text-blue-600 hover:underline font-medium">Terms and Conditions</button>
            </span>
          </label>
        </div>

        <!-- Submit Button -->
        <button
          type="submit"
          :disabled="submitting || !form.chief_complaint || !termsAccepted || !selectedDate || !selectedTime"
          class="w-full flex items-center justify-center px-6 py-4 bg-blue-600 text-white font-semibold rounded-xl hover:bg-blue-700 transition-colors disabled:opacity-50 disabled:cursor-not-allowed"
        >
          <span v-if="submitting">Processing...</span>
          <span v-else>Book Consultation - ₱{{ formatPrice(dermatologist?.consultation_fee) }}</span>
        </button>
      </form>
    </div>

    <!-- Terms & Conditions Modal -->
    <div
      v-if="showTermsModal"
      class="fixed inset-0 bg-black/50 z-50 flex items-center justify-center p-4"
      role="dialog" aria-modal="true" @keydown.esc="showTermsModal = false"
      @click.self="showTermsModal = false"
    >
      <div class="bg-white rounded-2xl shadow-xl w-full max-w-lg max-h-[80vh] flex flex-col">
        <div class="p-6 border-b border-gray-200">
          <h3 class="text-lg font-semibold text-gray-900">Terms and Conditions</h3>
        </div>
        <div class="p-6 overflow-y-auto flex-1 space-y-4 text-sm text-gray-700">
          <div>
            <h4 class="font-semibold text-gray-900 mb-1">1. Consultation Services</h4>
            <p>This consultation is between you (the patient) and a licensed dermatologist facilitated through the DermaApp platform. The platform serves as an intermediary and does not provide medical advice directly.</p>
          </div>
          <div>
            <h4 class="font-semibold text-gray-900 mb-1">2. Payment Terms</h4>
            <p>Payment of the consultation fee is required before the chat session with your dermatologist is opened. The fee covers one consultation session as described at the time of booking.</p>
          </div>
          <div>
            <h4 class="font-semibold text-red-700 mb-1">3. Cancellation and Refund Policy</h4>
            <p class="font-medium text-red-700">Cancellations are allowed; however, all payments are non-refundable. Once payment has been made, the consultation fee will not be returned regardless of the reason for cancellation.</p>
          </div>
          <div>
            <h4 class="font-semibold text-gray-900 mb-1">4. Confidentiality</h4>
            <p>All photos, medical information, and personal data you provide during the consultation are kept confidential and handled in accordance with our Privacy Policy.</p>
          </div>
          <div>
            <h4 class="font-semibold text-gray-900 mb-1">5. Limitation of Liability</h4>
            <p>The platform is not liable for medical outcomes resulting from the consultation. The dermatologist provides professional medical advice, but final treatment decisions rest with you and your healthcare provider.</p>
          </div>
          <div>
            <h4 class="font-semibold text-gray-900 mb-1">6. Patient Responsibilities</h4>
            <p>You agree to provide accurate and complete information about your medical condition, history, and any current medications. Providing inaccurate information may affect the quality of your consultation.</p>
          </div>
        </div>
        <div class="p-6 border-t border-gray-200">
          <button
            @click="showTermsModal = false"
            class="w-full px-6 py-3 bg-blue-600 text-white font-semibold rounded-xl hover:bg-blue-700"
          >
            Close
          </button>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import { dermatologistService } from '@/services/dermatologist'
import api from '@/services/api'
import { useToast } from '@/composables/useToast'

const route = useRoute()
const router = useRouter()
const toast = useToast()

const dermatologist = ref(null)
const loadingDermatologist = ref(true)
const submitting = ref(false)
const error = ref(null)
const photos = ref([])
const termsAccepted = ref(false)
const showTermsModal = ref(false)

const form = ref({
  type: 'online_chat',
  chief_complaint: '',
  duration: '',
  allergies: '',
  medications: '',
  previous_treatments: ''
})

const availableDates = ref([])
const availableSlots = ref([])
const loadingDates = ref(false)
const loadingSlots = ref(false)
const selectedDate = ref(null)
const selectedTime = ref(null)

const allergyOptions = [
  'Penicillin', 'Sulfa Drugs', 'Latex', 'Iodine',
  'Retinoids', 'Salicylic Acid', 'Benzoyl Peroxide',
  'Hydroquinone', 'Fragrances', 'Nickel', 'None', 'Other'
]
const selectedAllergies = ref([])
const otherAllergy = ref('')
const medicationTags = ref([])
const newMedication = ref('')

function toggleAllergy(allergy) {
  // Prevent toggling other allergies when "None" is selected
  if (selectedAllergies.value.includes('None') && allergy !== 'None') return

  const has = selectedAllergies.value.includes(allergy)

  if (allergy === 'None') {
    // "None" clears everything else
    selectedAllergies.value = has ? [] : ['None']
    otherAllergy.value = ''
    return
  }

  // Selecting any allergy deselects "None"
  let updated = selectedAllergies.value.filter(a => a !== 'None')

  if (has) {
    updated = updated.filter(a => a !== allergy)
    if (allergy === 'Other') otherAllergy.value = ''
  } else {
    updated.push(allergy)
  }

  selectedAllergies.value = updated
}

function addMedication() {
  const med = newMedication.value.trim()
  if (med && !medicationTags.value.includes(med)) {
    medicationTags.value.push(med)
    newMedication.value = ''
  }
}

function getInitials(name) {
  return name?.split(' ').map(n => n[0]).join('').toUpperCase().slice(0, 2) || 'DR'
}

function formatSpecialties(specialties) {
  if (!specialties) return 'Dermatologist'
  if (Array.isArray(specialties)) return specialties.join(', ')
  try { return JSON.parse(specialties).join(', ') } catch { return specialties }
}

function formatPrice(price) {
  return Number(price || 0).toLocaleString('en-PH', { minimumFractionDigits: 2 })
}

function handlePhotoUpload(event) {
  const files = Array.from(event.target.files)
  
  files.forEach(file => {
    if (photos.value.length >= 5) return
    if (file.size > 5 * 1024 * 1024) {
      toast.warning('File size must be less than 5MB')
      return
    }

    const reader = new FileReader()
    reader.onload = (e) => {
      photos.value.push({
        file,
        preview: e.target.result
      })
    }
    reader.readAsDataURL(file)
  })
  
  // Clear the input
  event.target.value = ''
}

function removePhoto(index) {
  photos.value.splice(index, 1)
}

async function loadDermatologist() {
  try {
    loadingDermatologist.value = true
    const response = await dermatologistService.getDermatologist(route.params.dermatologistId)
    if (response.success) {
      dermatologist.value = response.data
    } else {
      error.value = 'Failed to load dermatologist'
    }
  } catch (err) {
    error.value = err.message || 'Failed to load dermatologist'
  } finally {
    loadingDermatologist.value = false
  }
}

async function loadAvailableDates() {
  try {
    loadingDates.value = true
    const response = await api.get(`/dermatologists/${route.params.dermatologistId}/available-dates`)
    if (response.data.success) {
      availableDates.value = response.data.data || []
    }
  } catch (err) {
    console.error('Failed to load available dates:', err)
  } finally {
    loadingDates.value = false
  }
}

async function selectDate(date) {
  selectedDate.value = date
  selectedTime.value = null
  try {
    loadingSlots.value = true
    const response = await api.get(`/dermatologists/${route.params.dermatologistId}/available-slots`, {
      params: { date }
    })
    if (response.data.success) {
      const data = response.data.data
      availableSlots.value = (data?.slots || data || []).filter(s => s.available !== false)
    }
  } catch (err) {
    console.error('Failed to load slots:', err)
  } finally {
    loadingSlots.value = false
  }
}

function formatDayOfWeek(dateStr) {
  return new Date(dateStr).toLocaleDateString('en-PH', { weekday: 'short' })
}

function formatDayNumber(dateStr) {
  return new Date(dateStr).getDate()
}

function formatMonth(dateStr) {
  return new Date(dateStr).toLocaleDateString('en-PH', { month: 'short' })
}

function formatSlotTime(time) {
  const [h, m] = time.split(':')
  const hour = parseInt(h)
  const ampm = hour >= 12 ? 'PM' : 'AM'
  const h12 = hour % 12 || 12
  return `${h12}:${m} ${ampm}`
}

async function submitBooking() {
  if (!form.value.chief_complaint || !termsAccepted.value || !selectedDate.value || !selectedTime.value) return
  
  try {
    submitting.value = true
    error.value = null

    // Create FormData for file upload
    const formData = new FormData()
    formData.append('dermatologist_id', route.params.dermatologistId)
    formData.append('chief_complaint', form.value.chief_complaint)
    formData.append('type', form.value.type)

    // Add scheduled_at if date and time selected
    if (selectedDate.value && selectedTime.value) {
      formData.append('scheduled_at', `${selectedDate.value} ${selectedTime.value}`)
    }

    if (form.value.duration) {
      formData.append('duration_of_symptoms', form.value.duration)
    }
    // Compose allergies from checkboxes (exclude 'None' and 'Other' meta-options)
    if (selectedAllergies.value.includes('None')) {
      formData.append('allergies', 'None')
    } else {
      const allergies = selectedAllergies.value.filter(a => a !== 'Other' && a !== 'None')
      if (selectedAllergies.value.includes('Other') && otherAllergy.value.trim()) {
        allergies.push(otherAllergy.value.trim())
      }
      if (allergies.length > 0) {
        formData.append('allergies', allergies.join(', '))
      }
    }
    // Compose medications from tags
    if (medicationTags.value.length > 0) {
      formData.append('medications', medicationTags.value.join(', '))
    }
    if (form.value.previous_treatments) {
      formData.append('previous_treatments', form.value.previous_treatments)
    }

    // Add photos as 'images' (backend expects 'images' field name)
    photos.value.forEach((photo, index) => {
      formData.append(`images[${index}]`, photo.file)
    })

    const response = await api.post('/patient/consultations', formData, {
      headers: {
        'Content-Type': 'multipart/form-data'
      }
    })

    if (response.data.success) {
      // Navigate to payment or consultation detail
      router.push(`/my-consultations/${response.data.data.id}`)
    } else {
      error.value = response.data.message || 'Failed to book consultation'
    }
  } catch (err) {
    error.value = err.response?.data?.message || err.message || 'Failed to book consultation'
  } finally {
    submitting.value = false
  }
}

onMounted(() => {
  loadDermatologist()
  loadAvailableDates()
})
</script>
