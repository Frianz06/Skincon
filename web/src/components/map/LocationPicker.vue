<template>
  <div class="location-picker">
    <!-- Search + Actions Toolbar -->
    <div class="flex flex-col sm:flex-row gap-2 mb-3">
      <div class="relative flex-1">
        <input
          v-model="searchQuery"
          @input="onSearchInput"
          @focus="showResults = true"
          @blur="onSearchBlur"
          type="text"
          placeholder="Search for a place in Cavite..."
          class="w-full px-4 py-2.5 pl-10 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent text-sm"
        />
        <svg class="absolute left-3 top-3 h-5 w-5 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M21 21l-4.35-4.35M10 18a8 8 0 100-16 8 8 0 000 16z" />
        </svg>
        <div v-if="searching" class="absolute right-3 top-3 h-4 w-4 border-2 border-blue-500 border-t-transparent rounded-full animate-spin"></div>

        <!-- Search Results Dropdown -->
        <div
          v-if="showResults && searchResults.length > 0"
          class="absolute z-[1000] mt-1 w-full bg-white border border-gray-200 rounded-lg shadow-lg max-h-60 overflow-y-auto"
        >
          <button
            v-for="(result, idx) in searchResults"
            :key="idx"
            @mousedown.prevent="pickSearchResult(result)"
            type="button"
            class="w-full px-4 py-2.5 text-left hover:bg-blue-50 text-sm border-b border-gray-100 last:border-0"
          >
            <div class="font-medium text-gray-900 truncate">{{ result.display_name }}</div>
          </button>
        </div>
      </div>

      <button
        type="button"
        @click="useMyLocation"
        :disabled="locating"
        class="inline-flex items-center justify-center gap-2 px-4 py-2.5 bg-blue-50 text-blue-700 font-medium text-sm rounded-lg hover:bg-blue-100 disabled:opacity-50 disabled:cursor-not-allowed whitespace-nowrap"
      >
        <svg class="h-4 w-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17.657 16.657L13.414 20.9a1.998 1.998 0 01-2.827 0l-4.244-4.243a8 8 0 1111.314 0z" />
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 11a3 3 0 11-6 0 3 3 0 016 0z" />
        </svg>
        {{ locating ? 'Locating...' : 'Use my location' }}
      </button>
    </div>

    <!-- Map Container -->
    <div
      ref="mapContainerRef"
      class="w-full h-80 sm:h-96 rounded-xl border border-gray-300 overflow-hidden bg-gray-100 relative"
    >
      <div v-if="!hasCoords" class="absolute inset-0 pointer-events-none flex items-center justify-center z-[500]">
        <div class="bg-white/90 backdrop-blur-sm px-4 py-3 rounded-lg shadow-md text-sm text-gray-700 font-medium text-center max-w-xs">
          Click anywhere on the map to pin your clinic location
        </div>
      </div>
    </div>

    <!-- Coordinates Readout -->
    <div class="mt-3 flex flex-wrap items-center gap-x-4 gap-y-1 text-xs text-gray-500">
      <span v-if="hasCoords" class="inline-flex items-center gap-1.5 text-green-700 font-medium">
        <svg class="h-4 w-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7" />
        </svg>
        Location pinned
      </span>
      <span v-else class="inline-flex items-center gap-1.5 text-amber-700 font-medium">
        <svg class="h-4 w-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 9v2m0 4h.01M5 19h14a2 2 0 001.84-2.75L13.74 4a2 2 0 00-3.48 0l-7.1 12.25A2 2 0 005 19z" />
        </svg>
        No location selected yet
      </span>
      <span v-if="hasCoords" class="font-mono">
        {{ Number(lat).toFixed(6) }}, {{ Number(lng).toFixed(6) }}
      </span>
    </div>

    <!-- Outside-Cavite Rejection Dialog -->
    <div
      v-if="showOutsideCaviteDialog"
      class="fixed inset-0 z-[2000] flex items-center justify-center bg-black/40 backdrop-blur-sm p-4"
      @click.self="showOutsideCaviteDialog = false"
    >
      <div class="bg-white rounded-xl shadow-xl max-w-md w-full p-6">
        <div class="flex items-start gap-3">
          <div class="flex-shrink-0 h-10 w-10 rounded-full bg-red-100 flex items-center justify-center">
            <svg class="h-5 w-5 text-red-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 9v2m0 4h.01M5 19h14a2 2 0 001.84-2.75L13.74 4a2 2 0 00-3.48 0l-7.1 12.25A2 2 0 005 19z" />
            </svg>
          </div>
          <div class="flex-1">
            <h3 class="text-base font-semibold text-gray-900">Location outside Cavite</h3>
            <p class="mt-1 text-sm text-gray-600">
              Only clinics located inside or around Cavite province are allowed. Please select a location within Cavite.
            </p>
          </div>
        </div>
        <div class="mt-5 flex justify-end">
          <button
            type="button"
            @click="showOutsideCaviteDialog = false"
            class="px-4 py-2 bg-blue-600 text-white text-sm font-medium rounded-lg hover:bg-blue-700"
          >
            Got it
          </button>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, computed, onMounted, onBeforeUnmount, watch, nextTick } from 'vue'
import L from 'leaflet'
import 'leaflet/dist/leaflet.css'

const props = defineProps({
  modelValue: {
    type: Object,
    default: () => ({ lat: null, lng: null }),
  },
})
const emit = defineEmits(['update:modelValue'])

const CAVITE_CENTER = [14.2456, 120.8786]
const DEFAULT_ZOOM = 10
const PINNED_ZOOM = 16

// Bounding box for Cavite province with a small buffer so users can still pin
// along the provincial borders (Metro Manila, Laguna, Batangas shoreline).
const CAVITE_BOUNDS = {
  minLat: 14.00,
  maxLat: 14.70,
  minLng: 120.50,
  maxLng: 121.20,
}

function isWithinCavite(latVal, lngVal) {
  return (
    latVal >= CAVITE_BOUNDS.minLat &&
    latVal <= CAVITE_BOUNDS.maxLat &&
    lngVal >= CAVITE_BOUNDS.minLng &&
    lngVal <= CAVITE_BOUNDS.maxLng
  )
}

const mapContainerRef = ref(null)
let map = null
let marker = null

const lat = computed(() => props.modelValue?.lat ?? null)
const lng = computed(() => props.modelValue?.lng ?? null)
const hasCoords = computed(() => lat.value != null && lng.value != null)

const searchQuery = ref('')
const searchResults = ref([])
const searching = ref(false)
const showResults = ref(false)
const locating = ref(false)
const showOutsideCaviteDialog = ref(false)
let searchDebounceHandle = null

const pinIcon = L.divIcon({
  className: 'derma-map-pin',
  html: `
    <div class="derma-map-pin-inner">
      <svg viewBox="0 0 24 24" width="32" height="42">
        <path d="M12 2C8.13 2 5 5.13 5 9c0 5.25 7 13 7 13s7-7.75 7-13c0-3.87-3.13-7-7-7zm0 9.5a2.5 2.5 0 1 1 0-5 2.5 2.5 0 0 1 0 5z" fill="#2563eb" stroke="#ffffff" stroke-width="1.5" />
      </svg>
    </div>
  `,
  iconSize: [32, 42],
  iconAnchor: [16, 42],
  popupAnchor: [0, -42],
})

function setCoords(newLat, newLng) {
  emit('update:modelValue', { lat: newLat, lng: newLng })
}

function placeOrMoveMarker(latlng) {
  if (!map) return
  if (marker) {
    marker.setLatLng(latlng)
  } else {
    marker = L.marker(latlng, { icon: pinIcon, draggable: true }).addTo(map)
    marker.on('dragend', () => {
      const p = marker.getLatLng()
      setCoords(p.lat, p.lng)
    })
  }
}

function onMapClick(e) {
  const { lat: clickLat, lng: clickLng } = e.latlng
  if (!isWithinCavite(clickLat, clickLng)) {
    showOutsideCaviteDialog.value = true
    return
  }
  placeOrMoveMarker(e.latlng)
  setCoords(clickLat, clickLng)
}

function initMap() {
  if (!mapContainerRef.value) return

  const startLatLng = hasCoords.value ? [lat.value, lng.value] : CAVITE_CENTER
  const startZoom = hasCoords.value ? PINNED_ZOOM : DEFAULT_ZOOM

  map = L.map(mapContainerRef.value, {
    center: startLatLng,
    zoom: startZoom,
    zoomControl: true,
    scrollWheelZoom: true,
  })

  L.tileLayer('https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png', {
    maxZoom: 19,
    attribution: '&copy; <a href="https://www.openstreetmap.org/copyright">OpenStreetMap</a>',
  }).addTo(map)

  if (hasCoords.value) {
    placeOrMoveMarker([lat.value, lng.value])
  }

  map.on('click', onMapClick)

  // Fix: Leaflet sometimes miscalculates container size if map is created while hidden/animating
  setTimeout(() => map && map.invalidateSize(), 150)
}

watch(
  () => [props.modelValue?.lat, props.modelValue?.lng],
  ([newLat, newLng]) => {
    if (!map) return
    if (newLat != null && newLng != null) {
      const isFirstMarker = !marker
      placeOrMoveMarker([newLat, newLng])
      // When coords arrive async (e.g., edit-mode prefill after fetch), recenter so the
      // owner sees their pin instead of a province-wide view with the marker offscreen.
      if (isFirstMarker) {
        map.setView([newLat, newLng], PINNED_ZOOM)
      }
    } else if (marker) {
      map.removeLayer(marker)
      marker = null
    }
  }
)

function onSearchInput() {
  clearTimeout(searchDebounceHandle)
  const q = searchQuery.value.trim()
  if (q.length < 3) {
    searchResults.value = []
    return
  }
  searching.value = true
  searchDebounceHandle = setTimeout(runSearch, 500)
}

async function runSearch() {
  const q = searchQuery.value.trim()
  if (!q) {
    searching.value = false
    return
  }
  try {
    // Bias results to Cavite by including "Cavite, Philippines" in query
    const qualified = /cavite/i.test(q) ? q : `${q}, Cavite, Philippines`
    const url = `https://nominatim.openstreetmap.org/search?format=json&limit=5&countrycodes=ph&q=${encodeURIComponent(qualified)}`
    const res = await fetch(url, {
      headers: { 'Accept-Language': 'en' },
    })
    const data = await res.json()
    searchResults.value = Array.isArray(data) ? data : []
    showResults.value = true
  } catch (err) {
    searchResults.value = []
  } finally {
    searching.value = false
  }
}

function pickSearchResult(result) {
  const newLat = parseFloat(result.lat)
  const newLng = parseFloat(result.lon)
  if (Number.isNaN(newLat) || Number.isNaN(newLng)) return
  if (!isWithinCavite(newLat, newLng)) {
    showResults.value = false
    showOutsideCaviteDialog.value = true
    return
  }
  searchQuery.value = result.display_name
  showResults.value = false
  searchResults.value = []
  placeOrMoveMarker([newLat, newLng])
  setCoords(newLat, newLng)
  if (map) map.setView([newLat, newLng], PINNED_ZOOM)
}

function onSearchBlur() {
  // Delay hide so mousedown on result can fire
  setTimeout(() => {
    showResults.value = false
  }, 180)
}

function useMyLocation() {
  if (!navigator.geolocation) {
    alert('Geolocation is not supported by your browser.')
    return
  }
  locating.value = true
  navigator.geolocation.getCurrentPosition(
    (pos) => {
      const newLat = pos.coords.latitude
      const newLng = pos.coords.longitude
      locating.value = false
      if (!isWithinCavite(newLat, newLng)) {
        showOutsideCaviteDialog.value = true
        return
      }
      placeOrMoveMarker([newLat, newLng])
      setCoords(newLat, newLng)
      if (map) map.setView([newLat, newLng], PINNED_ZOOM)
    },
    () => {
      alert('Unable to retrieve your location.')
      locating.value = false
    },
    { enableHighAccuracy: true, timeout: 10000 }
  )
}

onMounted(async () => {
  await nextTick()
  initMap()
})

onBeforeUnmount(() => {
  if (map) {
    map.off()
    map.remove()
    map = null
    marker = null
  }
})
</script>

<style>
.derma-map-pin {
  background: transparent;
  border: none;
}
.derma-map-pin-inner {
  filter: drop-shadow(0 3px 4px rgba(0, 0, 0, 0.25));
}
</style>
