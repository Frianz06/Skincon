<template>
  <div class="min-h-screen bg-gray-100 print:bg-white">
    <!-- Toolbar (hidden when printing) -->
    <div class="print:hidden bg-white border-b border-gray-200 px-6 py-4 flex items-center justify-between sticky top-0 z-10">
      <button @click="$router.back()" class="flex items-center text-gray-600 hover:text-gray-900">
        <svg class="h-5 w-5 mr-1" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 19l-7-7 7-7" />
        </svg>
        Back
      </button>
      <button
        @click="printPage"
        class="px-5 py-2 bg-blue-600 text-white font-medium rounded-lg hover:bg-blue-700 flex items-center gap-2"
      >
        <svg class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17 17h2a2 2 0 002-2v-4a2 2 0 00-2-2H5a2 2 0 00-2 2v4a2 2 0 002 2h2m2 4h6a2 2 0 002-2v-4H7v4a2 2 0 002 2zm8-12V5a2 2 0 00-2-2H9a2 2 0 00-2 2v4h10z" />
        </svg>
        Print / Save as PDF
      </button>
    </div>

    <!-- Loading -->
    <div v-if="loading" class="flex justify-center py-24">
      <div class="animate-spin rounded-full h-10 w-10 border-b-2 border-blue-600"></div>
    </div>

    <!-- No prescription -->
    <div v-else-if="!prescription" class="max-w-2xl mx-auto py-24 text-center">
      <p class="text-gray-500">No prescription found for this consultation.</p>
    </div>

    <!-- Prescription Document -->
    <div v-else class="max-w-3xl mx-auto my-8 print:my-0 bg-white shadow print:shadow-none rx-page">
      <div class="p-10">
        <!-- Letterhead -->
        <div class="text-center border-b-2 border-gray-800 pb-4 mb-6">
          <h1 class="text-2xl font-bold text-gray-900">{{ clinic?.name || 'DermaApp Clinic' }}</h1>
          <p class="text-sm text-gray-600" v-if="clinicAddress">{{ clinicAddress }}</p>
          <p class="text-sm text-gray-600" v-if="clinic?.phone_number || clinic?.landline_number">
            <span v-if="clinic.landline_number">Tel: {{ clinic.landline_number }}</span>
            <span v-if="clinic.landline_number && clinic.phone_number"> · </span>
            <span v-if="clinic.phone_number">Mobile: {{ clinic.phone_number }}</span>
          </p>
        </div>

        <!-- Doctor / Patient info -->
        <div class="flex justify-between mb-6 text-sm">
          <div>
            <p><span class="font-semibold">Patient:</span> {{ patientName }}</p>
            <p v-if="patientAge"><span class="font-semibold">Age:</span> {{ patientAge }}</p>
            <p v-if="patientGender"><span class="font-semibold">Sex:</span> {{ patientGender }}</p>
          </div>
          <div class="text-right">
            <p><span class="font-semibold">Date:</span> {{ formatDate(prescription.created_at) }}</p>
            <p v-if="prescription.valid_until"><span class="font-semibold">Valid until:</span> {{ formatDate(prescription.valid_until) }}</p>
          </div>
        </div>

        <!-- Diagnosis -->
        <div v-if="diagnosis?.condition_name || diagnosis?.description" class="mb-6 text-sm">
          <p class="font-semibold text-gray-900">Diagnosis:</p>
          <p class="text-gray-700">{{ diagnosis.condition_name || diagnosis.description }}</p>
        </div>

        <!-- Rx symbol + items -->
        <div class="mb-8">
          <p class="text-4xl font-serif font-bold text-gray-800 mb-4">℞</p>
          <ol class="space-y-4 pl-2">
            <li v-for="(item, index) in prescription.items" :key="item.id" class="text-gray-900">
              <div class="flex items-baseline gap-2">
                <span class="font-semibold">{{ index + 1 }}.</span>
                <div class="flex-1">
                  <p class="font-semibold">
                    {{ item.medication_name || item.product?.name }}
                    <span v-if="item.dosage" class="font-normal">— {{ item.dosage }}</span>
                    <span v-if="item.quantity" class="font-normal text-gray-600"> (Qty: {{ item.quantity }})</span>
                  </p>
                  <p class="text-sm text-gray-700">
                    <span v-if="item.frequency">{{ item.frequency }}</span>
                    <span v-if="item.duration"> for {{ item.duration }}</span>
                  </p>
                  <p v-if="item.instructions" class="text-sm text-gray-600 italic">{{ item.instructions }}</p>
                </div>
              </div>
            </li>
          </ol>
        </div>

        <!-- Notes -->
        <div v-if="prescription.notes" class="mb-10 text-sm">
          <p class="font-semibold text-gray-900">Notes:</p>
          <p class="text-gray-700 whitespace-pre-line">{{ prescription.notes }}</p>
        </div>

        <!-- Signature block -->
        <div class="flex justify-end mt-16">
          <div class="text-center w-72">
            <img
              v-if="signatureUrl"
              :src="signatureUrl"
              alt="Prescriber's signature"
              class="signature-image"
            />
            <p v-else class="signature-mark">{{ dermatologistName }}</p>
            <div class="border-b border-gray-800 mb-1"></div>
            <p class="font-semibold text-gray-900">{{ dermatologistName }}</p>
            <p class="text-xs text-gray-600">Dermatologist</p>
            <p class="text-xs text-gray-600 mt-1">
              PRC License No.:
              <span v-if="licenseNumber" class="font-medium text-gray-900">{{ licenseNumber }}</span>
              <span v-else class="tracking-widest">____________</span>
            </p>
          </div>
        </div>

        <!-- Electronic signature attestation -->
        <div class="mt-8 border-t border-dashed border-gray-300 pt-3 text-[10px] leading-relaxed text-gray-500">
          <p>
            <span class="font-semibold text-gray-700">Electronically signed</span>
            by {{ dermatologistName }}<span v-if="licenseNumber"> (PRC No. {{ licenseNumber }})</span>
            on {{ signedAt }}.
          </p>
          <p v-if="documentId">
            Document ID: <span class="font-mono text-gray-700">{{ documentId }}</span> ·
            Issued through DermaApp. This copy is valid without a wet signature; its authenticity
            can be confirmed against the issuing clinic's records using the Document ID above.
          </p>
          <p v-if="!licenseNumber" class="text-amber-600">
            Note: no approved PRC license is on file for this prescriber, so the license number
            has been left blank for manual entry.
          </p>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, computed, onMounted } from 'vue'
import { useRoute } from 'vue-router'
import { useAuthStore } from '@/stores/auth'
import { consultationService } from '@/services'
import api from '@/services/api'

const route = useRoute()
const auth = useAuthStore()

const loading = ref(true)
const consultation = ref(null)
const diagnosis = ref(null)

const prescription = computed(() => diagnosis.value?.prescription || null)
const clinic = computed(() => consultation.value?.clinic || null)

// Addresses often already end with the city — don't print it twice
const clinicAddress = computed(() => {
  const address = clinic.value?.address
  if (!address) return ''
  const city = clinic.value?.city
  if (city && !address.toLowerCase().includes(city.toLowerCase())) {
    return `${address}, ${city}`
  }
  return address
})
const patientName = computed(() => consultation.value?.patient?.name || consultation.value?.patient_name || '—')
const dermatologistName = computed(() => diagnosis.value?.dermatologist?.name || consultation.value?.dermatologist?.name || '—')

const patientAge = computed(() => {
  const dob = consultation.value?.patient?.date_of_birth
  if (!dob) return null
  const diff = Date.now() - new Date(dob).getTime()
  return Math.floor(diff / (365.25 * 24 * 3600 * 1000))
})
const patientGender = computed(() => {
  const g = consultation.value?.patient?.gender
  return g ? g.charAt(0).toUpperCase() + g.slice(1) : null
})

// Only present when the prescriber uploaded a signature AND their credential
// was approved — the backend will not expose an unreviewed one.
const signatureUrl = computed(
  () => diagnosis.value?.dermatologist?.signature_url || consultation.value?.dermatologist?.signature_url || null
)

const licenseNumber = computed(
  () => diagnosis.value?.dermatologist?.prc_license_number || consultation.value?.dermatologist?.prc_license_number || null
)

// The signature attests to when the prescription was issued, not when it was printed.
const signedAt = computed(() => {
  const issued = prescription.value?.created_at || diagnosis.value?.created_at
  return issued ? formatDateTime(issued) : formatDateTime(new Date())
})

const documentId = computed(() => {
  const id = prescription.value?.id
  if (!id) return null
  return `RX-${String(id).padStart(6, '0')}`
})

function formatDate(d) {
  if (!d) return ''
  return new Date(d).toLocaleDateString('en-PH', { year: 'numeric', month: 'long', day: 'numeric' })
}

function formatDateTime(d) {
  if (!d) return ''
  return new Date(d).toLocaleString('en-PH', {
    year: 'numeric', month: 'long', day: 'numeric', hour: 'numeric', minute: '2-digit',
  })
}

function printPage() {
  window.print()
}

async function load() {
  loading.value = true
  const id = route.params.id
  try {
    // Diagnosis (with prescription + items); endpoint differs for patients
    if (auth.user?.user_type === 'patient') {
      const [dRes, cRes] = await Promise.all([
        api.get(`/patient/consultations/${id}/diagnosis`),
        api.get(`/patient/consultations/${id}`),
      ])
      diagnosis.value = dRes.data.data
      consultation.value = cRes.data.data
    } else {
      const [dRes, cRes] = await Promise.all([
        consultationService.getDiagnosis(id),
        consultationService.getConsultation(id),
      ])
      diagnosis.value = dRes.data || dRes
      consultation.value = cRes.data || cRes
    }
  } catch (err) {
    console.error('Failed to load prescription:', err)
  } finally {
    loading.value = false
  }
}

onMounted(load)
</script>

<style scoped>
/* Rendered signature. Uses locally installed script faces only — a webfont
   would not be available when the page is printed offline. */
.signature-mark {
  font-family: 'Segoe Script', 'Brush Script MT', 'Lucida Handwriting', cursive;
  font-size: 1.6rem;
  line-height: 1.1;
  color: #1e3a8a;
  margin-bottom: 0.25rem;
  white-space: nowrap;
  overflow: hidden;
  text-overflow: ellipsis;
}

/* Uploaded signature. Sized to sit on the ruled line like a real one, and
   never stretched — a distorted signature reads as a forgery. */
.signature-image {
  display: block;
  max-height: 5rem;
  max-width: 100%;
  width: auto;
  margin: 0 auto 0.25rem;
  object-fit: contain;
  /* Photographed signatures usually carry a grey-white paper background;
     multiply drops it onto the page cleanly. */
  mix-blend-mode: multiply;
}

@media print {
  .rx-page {
    max-width: 100%;
    margin: 0;
  }
  /* Browsers drop background/ink colours in print by default. */
  .signature-mark {
    color: #1e3a8a;
    -webkit-print-color-adjust: exact;
    print-color-adjust: exact;
  }
  .signature-image {
    -webkit-print-color-adjust: exact;
    print-color-adjust: exact;
  }
}
</style>
