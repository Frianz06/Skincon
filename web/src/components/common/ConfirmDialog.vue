<script setup>
defineProps({
  show: { type: Boolean, default: false },
  title: { type: String, default: 'Are you sure?' },
  message: { type: String, default: '' },
  confirmText: { type: String, default: 'Confirm' },
  cancelText: { type: String, default: 'Cancel' },
  variant: { type: String, default: 'danger' }, // danger | primary
})

const emit = defineEmits(['confirm', 'cancel'])
</script>

<template>
  <Teleport to="body">
    <Transition name="fade">
      <div v-if="show" class="fixed inset-0 z-[100] flex items-center justify-center p-4">
        <div class="absolute inset-0 bg-black/50" @click="emit('cancel')"></div>
        <div class="relative bg-white rounded-xl shadow-xl w-full max-w-sm p-6" role="dialog" aria-modal="true">
          <div class="flex items-start gap-3">
            <div
              class="flex-shrink-0 h-10 w-10 rounded-full flex items-center justify-center"
              :class="variant === 'danger' ? 'bg-red-100' : 'bg-blue-100'"
            >
              <svg class="h-5 w-5" :class="variant === 'danger' ? 'text-red-600' : 'text-blue-600'" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 9v2m0 4h.01M21 12a9 9 0 11-18 0 9 9 0 0118 0z" />
              </svg>
            </div>
            <div class="flex-1">
              <h3 class="text-base font-semibold text-gray-900">{{ title }}</h3>
              <p v-if="message" class="mt-1 text-sm text-gray-600">{{ message }}</p>
            </div>
          </div>
          <div class="mt-5 flex justify-end gap-3">
            <button
              @click="emit('cancel')"
              class="px-4 py-2 text-sm font-medium text-gray-700 bg-gray-100 rounded-lg hover:bg-gray-200 transition-colors"
            >
              {{ cancelText }}
            </button>
            <button
              @click="emit('confirm')"
              class="px-4 py-2 text-sm font-medium text-white rounded-lg transition-colors"
              :class="variant === 'danger' ? 'bg-red-600 hover:bg-red-700' : 'bg-blue-600 hover:bg-blue-700'"
            >
              {{ confirmText }}
            </button>
          </div>
        </div>
      </div>
    </Transition>
  </Teleport>
</template>

<style scoped>
.fade-enter-active,
.fade-leave-active {
  transition: opacity 0.15s ease;
}
.fade-enter-from,
.fade-leave-to {
  opacity: 0;
}
</style>
