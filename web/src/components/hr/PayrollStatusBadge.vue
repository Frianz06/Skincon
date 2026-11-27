<template>
  <span :class="classes" class="px-2 py-1 text-xs font-medium rounded-full inline-flex items-center">
    <span v-if="dot" class="w-1.5 h-1.5 rounded-full mr-1.5" :class="dotClass"></span>
    {{ label }}
  </span>
</template>

<script setup>
import { computed } from 'vue'

const props = defineProps({
  status: { type: String, required: true },
  dot: { type: Boolean, default: false },
})

const statusConfig = {
  draft: { bg: 'bg-gray-100 text-gray-700', dot: 'bg-gray-400', label: 'Draft' },
  pending_approval: { bg: 'bg-yellow-100 text-yellow-800', dot: 'bg-yellow-500', label: 'Pending Approval' },
  approved: { bg: 'bg-blue-100 text-blue-800', dot: 'bg-blue-500', label: 'Approved' },
  rejected: { bg: 'bg-red-100 text-red-800', dot: 'bg-red-500', label: 'Rejected' },
  released: { bg: 'bg-green-100 text-green-800', dot: 'bg-green-500', label: 'Released' },
}

const config = computed(() => statusConfig[props.status] || { bg: 'bg-gray-100 text-gray-700', dot: 'bg-gray-400', label: props.status?.replace(/_/g, ' ').replace(/\b\w/g, l => l.toUpperCase()) || '—' })
const classes = computed(() => config.value.bg)
const dotClass = computed(() => config.value.dot)
const label = computed(() => config.value.label)
</script>
