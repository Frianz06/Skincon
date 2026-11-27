/**
 * Shared date/time formatting utilities for DermaApp frontend.
 */

/**
 * Format a date string to a human-friendly format.
 * Examples: "Jan 15, 2026", "Feb 8, 2026"
 *
 * @param {string|null} dateString - ISO date or datetime string
 * @returns {string}
 */
export const formatDate = (dateString) => {
  if (!dateString) return '—'
  try {
    const date = new Date(dateString)
    return date.toLocaleDateString('en-US', { month: 'short', day: 'numeric', year: 'numeric' })
  } catch {
    return dateString
  }
}

/**
 * Format a date string as a relative or absolute date.
 * Examples: "Today", "Yesterday", "3 days ago", "Jan 15, 2026"
 *
 * @param {string|null} dateString - ISO date or datetime string
 * @returns {string}
 */
export const formatRelativeDate = (dateString) => {
  if (!dateString) return '—'
  try {
    const date = new Date(dateString)
    const now = new Date()
    const diffDays = Math.floor((now - date) / (1000 * 60 * 60 * 24))

    if (diffDays === 0) return 'Today'
    if (diffDays === 1) return 'Yesterday'
    if (diffDays < 7) return `${diffDays} days ago`

    return date.toLocaleDateString('en-US', { month: 'short', day: 'numeric', year: 'numeric' })
  } catch {
    return dateString
  }
}

/**
 * Format a datetime string to a human-friendly time.
 * Examples: "08:30 AM", "05:15 PM"
 *
 * @param {string|null} datetime - ISO datetime string
 * @returns {string}
 */
export const formatTime = (datetime) => {
  if (!datetime) return ''
  try {
    return new Date(datetime).toLocaleTimeString('en-US', { hour: '2-digit', minute: '2-digit' })
  } catch {
    return datetime
  }
}

/**
 * Format a datetime string to full date and time.
 * Examples: "Jan 15, 2026 08:30 AM"
 *
 * @param {string|null} datetime - ISO datetime string
 * @returns {string}
 */
export const formatDateTime = (datetime) => {
  if (!datetime) return '—'
  try {
    return new Date(datetime).toLocaleDateString('en-US', {
      month: 'short',
      day: 'numeric',
      year: 'numeric',
      hour: '2-digit',
      minute: '2-digit',
    })
  } catch {
    return datetime
  }
}

/**
 * Format a date range as "Jan 1 – 15, 2026" or "Jan 15 – Feb 1, 2026"
 *
 * @param {string|null} startDate
 * @param {string|null} endDate
 * @returns {string}
 */
export const formatDateRange = (startDate, endDate) => {
  if (!startDate || !endDate) return '—'
  try {
    const start = new Date(startDate)
    const end = new Date(endDate)

    const sameMonth = start.getMonth() === end.getMonth() && start.getFullYear() === end.getFullYear()

    if (sameMonth) {
      // "Jan 1 – 15, 2026"
      const month = start.toLocaleDateString('en-US', { month: 'short' })
      return `${month} ${start.getDate()} – ${end.getDate()}, ${start.getFullYear()}`
    }

    // "Jan 16 – Feb 1, 2026" or cross-year
    const sameYear = start.getFullYear() === end.getFullYear()
    const startStr = start.toLocaleDateString('en-US', { month: 'short', day: 'numeric', ...(sameYear ? {} : { year: 'numeric' }) })
    const endStr = end.toLocaleDateString('en-US', { month: 'short', day: 'numeric', year: 'numeric' })
    return `${startStr} – ${endStr}`
  } catch {
    return `${startDate} to ${endDate}`
  }
}
