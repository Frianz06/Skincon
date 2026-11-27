<template>
  <div>
    <div
      v-if="hasCoords"
      ref="mapContainerRef"
      class="w-full h-64 sm:h-72 rounded-xl border border-gray-200 overflow-hidden bg-gray-100"
    ></div>
    <div
      v-else
      class="w-full h-48 rounded-xl border border-gray-200 bg-gray-50 flex flex-col items-center justify-center text-center px-6"
    >
      <svg class="h-10 w-10 text-gray-300 mb-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="1.5" d="M17.657 16.657L13.414 20.9a1.998 1.998 0 01-2.827 0l-4.244-4.243a8 8 0 1111.314 0z" />
        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="1.5" d="M15 11a3 3 0 11-6 0 3 3 0 016 0z" />
      </svg>
      <p class="text-sm text-gray-500">Location not yet mapped</p>
    </div>

    <div v-if="hasCoords" class="mt-3 flex flex-wrap gap-2">
      <a
        :href="`https://www.openstreetmap.org/?mlat=${lat}&mlon=${lng}#map=17/${lat}/${lng}`"
        target="_blank"
        rel="noopener noreferrer"
        class="inline-flex items-center gap-1.5 px-3 py-1.5 bg-blue-50 text-blue-700 text-xs font-medium rounded-lg hover:bg-blue-100"
      >
        <svg class="h-4 w-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M10 6H6a2 2 0 00-2 2v10a2 2 0 002 2h10a2 2 0 002-2v-4M14 4h6m0 0v6m0-6L10 14" />
        </svg>
        Open in OpenStreetMap
      </a>
      <a
        :href="`https://www.google.com/maps/dir/?api=1&destination=${lat},${lng}`"
        target="_blank"
        rel="noopener noreferrer"
        class="inline-flex items-center gap-1.5 px-3 py-1.5 bg-gray-100 text-gray-700 text-xs font-medium rounded-lg hover:bg-gray-200"
      >
        <svg class="h-4 w-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M13 5l7 7-7 7M5 5l7 7-7 7" />
        </svg>
        Get Directions
      </a>
    </div>
  </div>
</template>

<script setup>
import { ref, computed, onMounted, onBeforeUnmount, watch, nextTick } from 'vue'
import L from 'leaflet'
import 'leaflet/dist/leaflet.css'

const props = defineProps({
  latitude: { type: [Number, String], default: null },
  longitude: { type: [Number, String], default: null },
  zoom: { type: Number, default: 16 },
})

const mapContainerRef = ref(null)
let map = null
let marker = null

const lat = computed(() => {
  const v = parseFloat(props.latitude)
  return Number.isNaN(v) ? null : v
})
const lng = computed(() => {
  const v = parseFloat(props.longitude)
  return Number.isNaN(v) ? null : v
})
const hasCoords = computed(() => lat.value != null && lng.value != null)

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
})

function initMap() {
  if (!mapContainerRef.value || !hasCoords.value) return
  map = L.map(mapContainerRef.value, {
    center: [lat.value, lng.value],
    zoom: props.zoom,
    zoomControl: true,
    scrollWheelZoom: false,
    dragging: true,
  })
  L.tileLayer('https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png', {
    maxZoom: 19,
    attribution: '&copy; <a href="https://www.openstreetmap.org/copyright">OpenStreetMap</a>',
  }).addTo(map)
  marker = L.marker([lat.value, lng.value], { icon: pinIcon }).addTo(map)
  setTimeout(() => map && map.invalidateSize(), 150)
}

function teardownMap() {
  if (map) {
    map.off()
    map.remove()
    map = null
    marker = null
  }
}

watch(
  () => [hasCoords.value, lat.value, lng.value],
  async ([newHas, newLat, newLng]) => {
    await nextTick()
    if (newHas && !map) {
      initMap()
    } else if (newHas && map && marker) {
      marker.setLatLng([newLat, newLng])
      map.setView([newLat, newLng], props.zoom)
    } else if (!newHas && map) {
      teardownMap()
    }
  }
)

onMounted(async () => {
  await nextTick()
  initMap()
})

onBeforeUnmount(teardownMap)
</script>
