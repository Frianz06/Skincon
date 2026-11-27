/**
 * Format a Date as YYYY-MM-DD using its LOCAL calendar fields.
 *
 * `toISOString()` converts to UTC first, so a Date built from local midnight
 * (e.g. `new Date(2026, 8, 13)` in Manila, UTC+8) serialises as the previous
 * day - "2026-09-12". Every date the user picks would be sent to the API one
 * day early.
 */
export function toLocalDateString(date) {
  const pad = (n) => String(n).padStart(2, '0')

  return `${date.getFullYear()}-${pad(date.getMonth() + 1)}-${pad(date.getDate())}`
}
