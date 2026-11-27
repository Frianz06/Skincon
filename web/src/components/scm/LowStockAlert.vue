<template>
  <div class="flex items-center justify-between p-3 border border-gray-200 rounded-lg">
    <div class="flex-1 min-w-0">
      <p class="text-sm font-medium text-gray-900 truncate">{{ product.name }}</p>
      <p class="text-xs text-gray-500">SKU: {{ product.sku || '-' }}</p>
    </div>
    <div class="flex items-center space-x-3 ml-4">
      <div class="w-24">
        <div class="bg-gray-200 rounded-full h-2">
          <div :class="barColor" class="h-2 rounded-full transition-all" :style="{ width: barWidth + '%' }"></div>
        </div>
        <p class="text-xs text-gray-500 mt-0.5 text-center">{{ product.stock_quantity }} / {{ product.low_stock_threshold || 0 }}</p>
      </div>
      <router-link v-if="showCreatePO" to="/scm/purchase-orders/new" class="text-xs text-blue-600 hover:text-blue-800 font-medium whitespace-nowrap">Create PO</router-link>
    </div>
  </div>
</template>

<script setup>
import { computed } from 'vue'

const props = defineProps({
  product: { type: Object, required: true },
  showCreatePO: { type: Boolean, default: true }
})

const stockRatio = computed(() => {
  const threshold = props.product.low_stock_threshold || 1
  return Math.min(100, ((props.product.stock_quantity || 0) / threshold) * 100)
})

const barWidth = computed(() => Math.max(5, stockRatio.value))
const barColor = computed(() => stockRatio.value <= 25 ? 'bg-red-500' : stockRatio.value <= 75 ? 'bg-yellow-500' : 'bg-green-500')
</script>
