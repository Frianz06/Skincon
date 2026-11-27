<template>
  <div>
    <RouterView />
    <ToastContainer />
    <ActiveCallIndicator />
  </div>
</template>

<script setup>
import { RouterView } from 'vue-router'
import ToastContainer from '@/components/ToastContainer.vue'
import ActiveCallIndicator from '@/components/ActiveCallIndicator.vue'
</script>
