<template>
  <div class="bg-white rounded-lg shadow p-4">
    <div class="flex justify-between items-start">
      <p class="text-sm font-medium text-gray-700">{{ name }}</p>
      <span v-if="year" class="text-xs text-gray-400">{{ year }}</span>
    </div>
    <div class="mt-2">
      <div class="flex items-end space-x-1">
        <span class="text-3xl font-bold" :class="remainingColor">{{ remaining }}</span>
        <span class="text-sm text-gray-500 pb-1">/ {{ total }}</span>
      </div>
      <p class="text-xs text-gray-500 mt-1">remaining days</p>
    </div>
    <div class="mt-3 w-full bg-gray-200 rounded-full h-2">
      <div class="rounded-full h-2 transition-all" :class="barColor" :style="{ width: `${usedPercent}%` }"></div>
    </div>
    <div class="flex justify-between text-xs text-gray-500 mt-1">
      <span>{{ used }} used</span>
      <span>{{ pending }} pending</span>
    </div>
  </div>
</template>

<script setup>
import { computed } from 'vue'

const props = defineProps({
  name: { type: String, default: 'Leave' },
  total: { type: Number, default: 0 },
  used: { type: Number, default: 0 },
  pending: { type: Number, default: 0 },
  year: { type: [String, Number], default: '' },
})

const remaining = computed(() => props.total - props.used - props.pending)
const usedPercent = computed(() => props.total > 0 ? Math.min(100, ((props.used + props.pending) / props.total) * 100) : 0)

const remainingColor = computed(() => {
  const pct = remaining.value / props.total
  if (pct <= 0.1) return 'text-red-600'
  if (pct <= 0.3) return 'text-orange-600'
  return 'text-blue-600'
})

const barColor = computed(() => {
  const pct = usedPercent.value
  if (pct >= 90) return 'bg-red-500'
  if (pct >= 70) return 'bg-orange-500'
  return 'bg-blue-600'
})
</script>
