import { ref } from 'vue'

const toasts = ref([])
let toastId = 0

export function useToast() {
  const show = (message, options = {}) => {
    const id = toastId++
    const toast = {
      id,
      message,
      title: options.title || '',
      type: options.type || 'info',
      duration: options.duration ?? 5000,
      visible: true
    }

    toasts.value.push(toast)

    if (toast.duration > 0) {
      setTimeout(() => {
        remove(id)
      }, toast.duration)
    }

    return id
  }

  const remove = (id) => {
    const index = toasts.value.findIndex(toast => toast.id === id)
    if (index > -1) {
      toasts.value.splice(index, 1)
    }
  }

  const success = (message, options = {}) => {
    return show(message, { ...options, type: 'success' })
  }

  const error = (message, options = {}) => {
    return show(message, { ...options, type: 'error' })
  }

  const warning = (message, options = {}) => {
    return show(message, { ...options, type: 'warning' })
  }

  const info = (message, options = {}) => {
    return show(message, { ...options, type: 'info' })
  }

  return {
    toasts,
    show,
    remove,
    success,
    error,
    warning,
    info
  }
}
