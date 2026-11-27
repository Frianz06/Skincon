import { defineStore } from 'pinia'
import { ref, computed } from 'vue'
import api from '@/services/api'

export const useCartStore = defineStore('cart', () => {
  const items = ref([])
  const loading = ref(false)
  const error = ref(null)
  const _initialized = ref(false)

  const itemCount = computed(() => {
    return items.value.reduce((sum, item) => sum + item.quantity, 0)
  })

  const subtotal = computed(() => {
    return items.value.reduce((sum, item) => {
      // Use unit_price (captures effective/discounted price at add time),
      // fall back to product's effective_price or discounted_price, then price
      const price = item.unit_price
        || item.product?.effective_price
        || item.product?.discounted_price
        || item.product?.price
        || 0
      return sum + price * item.quantity
    }, 0)
  })

  const isEmpty = computed(() => items.value.length === 0)

  // ── Checkout selection ──────────────────────────────────────
  // Patients pick which cart items to order; everything is selected by default.
  const selectedIds = ref([])

  const selectedItems = computed(() =>
    items.value.filter(item => selectedIds.value.includes(item.id))
  )

  const selectedCount = computed(() =>
    selectedItems.value.reduce((sum, item) => sum + item.quantity, 0)
  )

  const selectedSubtotal = computed(() => {
    return selectedItems.value.reduce((sum, item) => {
      const price = item.unit_price
        || item.product?.effective_price
        || item.product?.discounted_price
        || item.product?.price
        || 0
      return sum + price * item.quantity
    }, 0)
  })

  const allSelected = computed(() =>
    items.value.length > 0 && selectedIds.value.length === items.value.length
  )

  function isSelected(itemId) {
    return selectedIds.value.includes(itemId)
  }

  function toggleItem(itemId) {
    const index = selectedIds.value.indexOf(itemId)
    if (index > -1) {
      selectedIds.value.splice(index, 1)
    } else {
      selectedIds.value.push(itemId)
    }
  }

  function toggleAll() {
    selectedIds.value = allSelected.value ? [] : items.value.map(item => item.id)
  }

  function selectAll() {
    selectedIds.value = items.value.map(item => item.id)
  }

  // Drop ids that no longer exist; auto-select newly added items
  function syncSelection(previousIds = null) {
    const existingIds = items.value.map(item => item.id)
    if (previousIds === null) {
      selectedIds.value = existingIds
      return
    }
    const added = existingIds.filter(id => !previousIds.includes(id))
    selectedIds.value = selectedIds.value.filter(id => existingIds.includes(id)).concat(added)
  }

  async function fetchCart() {
    try {
      loading.value = true
      error.value = null
      const response = await api.get('/cart')
      if (response.data.success) {
        const previousIds = _initialized.value ? items.value.map(item => item.id) : null
        items.value = response.data.data.items || []
        syncSelection(previousIds)
      }
      _initialized.value = true
    } catch (err) {
      error.value = err.response?.data?.message || 'Failed to fetch cart'
      console.error('Failed to fetch cart:', err)
    } finally {
      loading.value = false
    }
  }

  async function fetchCartCount() {
    try {
      const response = await api.get('/cart/count')
      if (response.data.success) {
        const count = response.data.data?.count ?? 0
        // If we haven't fetched the full cart yet, create placeholder items
        if (!_initialized.value && count > 0) {
          // We only need the count for the badge; full fetch happens when cart page opens
        }
        return count
      }
      return 0
    } catch {
      return 0
    }
  }

  async function initializeIfNeeded() {
    if (!_initialized.value) {
      await fetchCart()
    }
  }

  async function addItem(data) {
    try {
      loading.value = true
      error.value = null
      const response = await api.post('/cart/items', data)
      if (response.data.success) {
        await fetchCart()
        return { success: true }
      }
      return { success: false, message: response.data.message }
    } catch (err) {
      error.value = err.response?.data?.message || 'Failed to add item'
      throw err
    } finally {
      loading.value = false
    }
  }

  async function updateItemQuantity(itemId, quantity) {
    try {
      loading.value = true
      error.value = null
      const response = await api.patch(`/cart/items/${itemId}`, { quantity })
      if (response.data.success) {
        await fetchCart()
        return { success: true }
      }
      return { success: false, message: response.data.message }
    } catch (err) {
      error.value = err.response?.data?.message || 'Failed to update item'
      throw err
    } finally {
      loading.value = false
    }
  }

  async function removeItem(itemId) {
    try {
      loading.value = true
      error.value = null
      const response = await api.delete(`/cart/items/${itemId}`)
      if (response.data.success) {
        await fetchCart()
        return { success: true }
      }
      return { success: false, message: response.data.message }
    } catch (err) {
      error.value = err.response?.data?.message || 'Failed to remove item'
      throw err
    } finally {
      loading.value = false
    }
  }

  async function clearCart() {
    try {
      loading.value = true
      error.value = null
      const response = await api.delete('/cart')
      if (response.data.success) {
        items.value = []
        selectedIds.value = []
        return { success: true }
      }
      return { success: false, message: response.data.message }
    } catch (err) {
      error.value = err.response?.data?.message || 'Failed to clear cart'
      throw err
    } finally {
      loading.value = false
    }
  }

  function $reset() {
    items.value = []
    selectedIds.value = []
    loading.value = false
    error.value = null
  }

  return {
    items,
    loading,
    error,
    itemCount,
    subtotal,
    isEmpty,
    selectedIds,
    selectedItems,
    selectedCount,
    selectedSubtotal,
    allSelected,
    isSelected,
    toggleItem,
    toggleAll,
    selectAll,
    fetchCart,
    fetchCartCount,
    initializeIfNeeded,
    addItem,
    updateItemQuantity,
    removeItem,
    clearCart,
    $reset
  }
})
