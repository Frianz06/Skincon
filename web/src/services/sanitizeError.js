/**
 * Strip credentials out of an axios error before it escapes the API layer.
 *
 * An axios error carries the full request config. Logging one - console.error,
 * or forwarding it to a monitoring service - would expose the caller's bearer
 * token and, on auth endpoints, their plaintext password. The URL, method and
 * response are left intact so failures are still diagnosable.
 */
export function redactCredentials(error) {
  const config = error?.config

  if (!config) {
    return error
  }

  if (config.headers) {
    for (const name of Object.keys(config.headers)) {
      if (name.toLowerCase() === 'authorization') {
        delete config.headers[name]
      }
    }
  }

  if (config.data !== undefined && config.data !== null) {
    config.data = '[redacted]'
  }

  return error
}
