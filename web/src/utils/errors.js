/**
 * Turn an axios error into a message worth showing a user.
 *
 * Laravel returns 422 as `{ message, errors: { field: [msg, ...] } }`, where
 * `message` is only the FIRST failure plus "(and N more errors)". Showing the
 * generic "check your inputs" string instead throws away the one thing that
 * tells the user what to fix, so we expand every field message here.
 */
export function extractErrorMessage(error, fallback = 'Something went wrong. Please try again.') {
  const data = error?.response?.data

  const fieldErrors = data?.errors
  if (fieldErrors && typeof fieldErrors === 'object') {
    const messages = Object.values(fieldErrors)
      .flat()
      .filter(Boolean)
    if (messages.length === 1) return messages[0]
    if (messages.length > 1) return messages.join(' ')
  }

  return data?.message || error?.friendlyMessage || fallback
}
