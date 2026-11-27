<template>
  <div class="chart-container" :style="{ height: height }">
    <Doughnut :data="chartData" :options="chartOptions" />
  </div>
</template>

<script setup>
import { computed } from 'vue'
import { Doughnut } from 'vue-chartjs'
import { Chart as ChartJS, ArcElement, Title, Tooltip, Legend } from 'chart.js'

ChartJS.register(ArcElement, Title, Tooltip, Legend)

const props = defineProps({
  data: {
    type: Object,
    required: true,
    default: () => ({ labels: [], datasets: [] }),
  },
  title: {
    type: String,
    default: '',
  },
  height: {
    type: String,
    default: '300px',
  },
  showLegend: {
    type: Boolean,
    default: true,
  },
  cutout: {
    type: String,
    default: '60%',
  },
})

const chartData = computed(() => ({
  labels: props.data.labels || [],
  datasets: props.data.datasets || [],
}))

const chartOptions = computed(() => ({
  responsive: true,
  maintainAspectRatio: false,
  cutout: props.cutout,
  plugins: {
    legend: {
      display: props.showLegend,
      position: 'bottom',
      labels: {
        usePointStyle: true,
        padding: 15,
      },
    },
    title: {
      display: !!props.title,
      text: props.title,
      font: {
        size: 16,
        weight: 'bold',
      },
    },
    tooltip: {
      callbacks: {
        label: (context) => {
          const total = context.dataset.data.reduce((a, b) => a + b, 0)
          const value = context.parsed
          const percentage = ((value / total) * 100).toFixed(1)
          return `${context.label}: ${value} (${percentage}%)`
        },
      },
    },
  },
}))
</script>

<style scoped>
.chart-container {
  position: relative;
  width: 100%;
}
</style>
