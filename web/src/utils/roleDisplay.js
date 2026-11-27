/**
 * Role Display Name Mapping
 *
 * Maps internal role slugs to user-facing display names.
 * DB slugs remain unchanged — this is UI-only.
 */

const ROLE_DISPLAY_NAMES = {
  platform_admin: 'Platform Owner / Admin',
  super_admin: 'Platform Owner / Admin', // backward compat
  owner: 'The Owner',
  branch_manager: 'Branch Manager',
  clinic_manager: 'Branch Manager', // backward compat
  clinic_admin: 'Branch Manager', // backward compat
  staff: 'Staff',
  dermatologist: 'Dermatologist',
  patient: 'Patient',
}

/**
 * Get the display name for a role slug.
 * Falls back to title-casing the slug if not mapped.
 *
 * @param {string} roleSlug - The internal role slug (e.g. 'super_admin')
 * @returns {string} The display name
 */
export function getRoleDisplayName(roleSlug) {
  if (!roleSlug) return 'User'
  return ROLE_DISPLAY_NAMES[roleSlug] || roleSlug.replace(/_/g, ' ').replace(/\b\w/g, l => l.toUpperCase())
}

/**
 * Get display names for multiple roles, joined with ' + '.
 *
 * @param {string[]} roles - Array of role slugs
 * @returns {string} Joined display names
 */
export function getRoleDisplayNames(roles) {
  if (!roles || roles.length === 0) return 'User'
  return roles.map(getRoleDisplayName).join(' + ')
}

export { ROLE_DISPLAY_NAMES }
