<template>
  <div class="grid grid-cols-2 md:grid-cols-4 gap-4">
    <div class="bg-green-50 rounded-lg p-3 text-center">
      <p class="text-xs text-green-600 uppercase font-medium">Lifetime Value</p>
      <p class="text-lg font-bold text-green-800">{{ formatCurrency(customer.lifetime_value) }}</p>
    </div>
    <div class="bg-blue-50 rounded-lg p-3 text-center">
      <p class="text-xs text-blue-600 uppercase font-medium">Orders</p>
      <p class="text-lg font-bold text-blue-800">{{ customer.total_orders || 0 }}</p>
    </div>
    <div class="bg-purple-50 rounded-lg p-3 text-center">
      <p class="text-xs text-purple-600 uppercase font-medium">Consultations</p>
      <p class="text-lg font-bold text-purple-800">{{ customer.total_consultations || 0 }}</p>
    </div>
    <div class="bg-orange-50 rounded-lg p-3 text-center">
      <p class="text-xs text-orange-600 uppercase font-medium">Appointments</p>
      <p class="text-lg font-bold text-orange-800">{{ customer.total_appointments || 0 }}</p>
    </div>
  </div>
</template>

<script setup>
defineProps({
  customer: { type: Object, required: true }
})

const formatCurrency = (value) => {
  const num = parseFloat(value) || 0
  return new Intl.NumberFormat('en-PH', { style: 'currency', currency: 'PHP' }).format(num)
}
</script>
