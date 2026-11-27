import { describe, it, expect } from 'vitest'
import { redactCredentials } from '../sanitizeError'

/**
 * An axios error carries the whole request config, including the
 * Authorization header and the request body. Anything that logs such an
 * error - console.error, or a monitoring service - exposes the caller's
 * session token and, on the login endpoint, their plaintext password.
 */
const axiosErrorLike = (overrides = {}) => ({
  message: 'Request failed with status code 401',
  config: {
    url: '/api/auth/login',
    method: 'post',
    headers: {
      Authorization: 'Bearer 42|SuPeRsEcReTtOkEnVaLuE',
      Accept: 'application/json',
    },
    data: JSON.stringify({ email: 'a@b.test', password: 'hunter2' }),
    ...overrides,
  },
  response: { status: 401, data: { message: 'Unauthenticated.' } },
})

describe('redactCredentials', () => {
  it('removes the Authorization header', () => {
    const error = redactCredentials(axiosErrorLike())

    expect(error.config.headers.Authorization).toBeUndefined()
  })

  it('leaves the token nowhere in the serialised error', () => {
    const error = redactCredentials(axiosErrorLike())

    expect(JSON.stringify(error)).not.toContain('SuPeRsEcReTtOkEnVaLuE')
  })

  it('redacts the request body so passwords are not exposed', () => {
    const error = redactCredentials(axiosErrorLike())

    expect(JSON.stringify(error)).not.toContain('hunter2')
    expect(error.config.data).toBe('[redacted]')
  })

  it('keeps the parts needed to diagnose the failure', () => {
    const error = redactCredentials(axiosErrorLike())

    expect(error.config.url).toBe('/api/auth/login')
    expect(error.config.method).toBe('post')
    expect(error.response.status).toBe(401)
    expect(error.config.headers.Accept).toBe('application/json')
  })

  it('survives an error with no config at all', () => {
    const networkError = { message: 'Network Error' }

    expect(() => redactCredentials(networkError)).not.toThrow()
    expect(redactCredentials(networkError)).toBe(networkError)
  })

  it('handles a lowercase authorization header', () => {
    const error = redactCredentials(
      axiosErrorLike({ headers: { authorization: 'Bearer 42|SuPeRsEcReTtOkEnVaLuE' } })
    )

    expect(JSON.stringify(error)).not.toContain('SuPeRsEcReTtOkEnVaLuE')
  })
})
