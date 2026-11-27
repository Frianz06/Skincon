<template>
  <div class="bg-white border border-gray-200 rounded-xl shadow-sm p-5">
    <!-- Loading skeleton -->
    <div v-if="loading" class="animate-pulse">
      <div class="flex items-center justify-between mb-3">
        <div class="h-4 bg-gray-200 rounded w-24"></div>
        <div class="h-8 w-8 bg-gray-200 rounded-full"></div>
      </div>
      <div class="h-8 bg-gray-200 rounded w-20 mb-2"></div>
      <div class="h-4 bg-gray-200 rounded w-16"></div>
    </div>

    <!-- Content -->
    <div v-else>
      <div class="flex items-center justify-between mb-3">
        <h4 class="text-sm font-medium text-gray-600">{{ title }}</h4>
        <div :class="iconContainerClass" class="p-2 rounded-full">
          <svg class="h-5 w-5" :class="iconClass" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" :d="icon" />
          </svg>
        </div>
      </div>

      <p class="text-2xl font-bold text-gray-900 mb-1">
        <span v-if="format === 'currency'">₱</span>{{ formattedValue }}
      </p>

      <div v-if="change !== null" class="flex items-center gap-1 text-sm">
        <span :class="changeClass" class="flex items-center gap-1">
          <svg v-if="change > 0" class="h-4 w-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 10l7-7m0 0l7 7m-7-7v18" />
          </svg>
          <svg v-else-if="change < 0" class="h-4 w-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 14l-7 7m0 0l-7-7m7 7V3" />
          </svg>
          <svg v-else class="h-4 w-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M20 12H4" />
          </svg>
          {{ Math.abs(change) }}%
        </span>
        <span class="text-gray-500">vs previous period</span>
      </div>
    </div>
  </div>
</template>

<script setup>
import { computed } from 'vue'

const props = defineProps({
  title: {
    type: String,
    required: true,
  },
  value: {
    type: [Number, String],
    default: 0,
  },
  change: {
    type: Number,
    default: null,
  },
  icon: {
    type: String,
    default: 'M13 16h-1v-4h-1m1-4h.01M21 12a9 9 0 11-18 0 9 9 0 0118 0z',
  },
  color: {
    type: String,
    default: 'blue',
  },
  format: {
    type: String,
    default: 'number',
    validator: (value) => ['number', 'currency', 'percentage'].includes(value),
  },
  loading: {
    type: Boolean,
    default: false,
  },
})

const formattedValue = computed(() => {
  const num = typeof props.value === 'string' ? parseFloat(props.value) : props.value
  if (isNaN(num)) return '0'

  if (props.format === 'currency') {
    return num.toLocaleString('en-PH', {
      minimumFractionDigits: 2,
      maximumFractionDigits: 2,
    })
  }

  if (props.format === 'percentage') {
    return num.toFixed(1) + '%'
  }

  return num.toLocaleString()
})

const iconContainerClass = computed(() => {
  const colors = {
    blue: 'bg-blue-100',
    green: 'bg-green-100',
    purple: 'bg-purple-100',
    orange: 'bg-orange-100',
    red: 'bg-red-100',
    gray: 'bg-gray-100',
  }
  return colors[props.color] || colors.blue
})

const iconClass = computed(() => {
  const colors = {
    blue: 'text-blue-600',
    green: 'text-green-600',
    purple: 'text-purple-600',
    orange: 'text-orange-600',
    red: 'text-red-600',
    gray: 'text-gray-600',
  }
  return colors[props.color] || colors.blue
})

const changeClass = computed(() => {
  if (props.change > 0) return 'text-green-600'
  if (props.change < 0) return 'text-red-600'
  return 'text-gray-500'
})
</script>
