<template>
  <div class="auth-page">
    <!-- Left: Form Panel -->
    <div class="auth-form-panel">
      <div class="auth-form-wrap">
        <router-link to="/marketplace" class="auth-logo">
          <div class="auth-logo-icon">
            <svg fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="1.8" d="M9 12l2 2 4-4m5.618-4.016A11.955 11.955 0 0112 2.944a11.955 11.955 0 01-8.618 3.04A12.02 12.02 0 003 9c0 5.591 3.824 10.29 9 11.622 5.176-1.332 9-6.03 9-11.622 0-1.042-.133-2.052-.382-3.016z" />
            </svg>
          </div>
          <span class="auth-logo-text">DermaApp</span>
        </router-link>

        <div class="auth-form-body">
          <!-- Success state -->
          <template v-if="success">
            <div class="auth-success-icon">
              <svg fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="1.8" d="M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z" />
              </svg>
            </div>
            <h1 class="auth-title">Password Reset!</h1>
            <p class="auth-subtitle">Your password has been updated successfully. You can now log in with your new password.</p>
            <router-link to="/login" class="auth-submit" style="text-decoration: none; justify-content: center;">
              Go to Login
            </router-link>
          </template>

          <!-- Invalid / missing token state -->
          <template v-else-if="!token || !email">
            <div class="auth-warn-icon">
              <svg fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="1.8" d="M12 9v2m0 4h.01m-6.938 4h13.856c1.54 0 2.502-1.667 1.732-3L13.732 4c-.77-1.333-2.694-1.333-3.464 0L3.34 16c-.77 1.333.192 3 1.732 3z" />
              </svg>
            </div>
            <h1 class="auth-title">Invalid Link</h1>
            <p class="auth-subtitle">This password reset link is invalid or has expired. Please request a new one.</p>
            <router-link to="/forgot-password" class="auth-submit" style="text-decoration: none; justify-content: center;">
              Request New Link
            </router-link>
          </template>

          <!-- Form state -->
          <template v-else>
            <h1 class="auth-title">Set New Password</h1>
            <p class="auth-subtitle">Choose a strong password for your account. It must be at least 8 characters.</p>

            <form class="auth-form" @submit.prevent="handleSubmit">
              <div class="auth-field">
                <label for="password">New Password</label>
                <div class="auth-field-input-wrap">
                  <input
                    id="password"
                    v-model="password"
                    :type="showPassword ? 'text' : 'password'"
                    required
                    minlength="8"
                    placeholder="At least 8 characters"
                    autofocus
                  />
                  <button type="button" class="auth-field-toggle" @click="showPassword = !showPassword">
                    <svg v-if="!showPassword" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="1.8" d="M15 12a3 3 0 11-6 0 3 3 0 016 0z" /><path stroke-linecap="round" stroke-linejoin="round" stroke-width="1.8" d="M2.458 12C3.732 7.943 7.523 5 12 5c4.478 0 8.268 2.943 9.542 7-1.274 4.057-5.064 7-9.542 7-4.477 0-8.268-2.943-9.542-7z" /></svg>
                    <svg v-else fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="1.8" d="M13.875 18.825A10.05 10.05 0 0112 19c-4.478 0-8.268-2.943-9.543-7a9.97 9.97 0 011.563-3.029m5.858.908a3 3 0 114.243 4.243M9.878 9.878l4.242 4.242M9.88 9.88l-3.29-3.29m7.532 7.532l3.29 3.29M3 3l3.59 3.59m0 0A9.953 9.953 0 0112 5c4.478 0 8.268 2.943 9.543 7a10.025 10.025 0 01-4.132 5.411m0 0L21 21" /></svg>
                  </button>
                </div>
              </div>

              <div class="auth-field">
                <label for="password_confirmation">Confirm Password</label>
                <div class="auth-field-input-wrap">
                  <input
                    id="password_confirmation"
                    v-model="passwordConfirmation"
                    :type="showConfirm ? 'text' : 'password'"
                    required
                    placeholder="Re-enter your new password"
                  />
                  <button type="button" class="auth-field-toggle" @click="showConfirm = !showConfirm">
                    <svg v-if="!showConfirm" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="1.8" d="M15 12a3 3 0 11-6 0 3 3 0 016 0z" /><path stroke-linecap="round" stroke-linejoin="round" stroke-width="1.8" d="M2.458 12C3.732 7.943 7.523 5 12 5c4.478 0 8.268 2.943 9.542 7-1.274 4.057-5.064 7-9.542 7-4.477 0-8.268-2.943-9.542-7z" /></svg>
                    <svg v-else fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="1.8" d="M13.875 18.825A10.05 10.05 0 0112 19c-4.478 0-8.268-2.943-9.543-7a9.97 9.97 0 011.563-3.029m5.858.908a3 3 0 114.243 4.243M9.878 9.878l4.242 4.242M9.88 9.88l-3.29-3.29m7.532 7.532l3.29 3.29M3 3l3.59 3.59m0 0A9.953 9.953 0 0112 5c4.478 0 8.268 2.943 9.543 7a10.025 10.025 0 01-4.132 5.411m0 0L21 21" /></svg>
                  </button>
                </div>
              </div>

              <div v-if="passwordMismatch" class="auth-error">
                <svg fill="currentColor" viewBox="0 0 20 20"><path fill-rule="evenodd" d="M10 18a8 8 0 100-16 8 8 0 000 16zM8.707 7.293a1 1 0 00-1.414 1.414L8.586 10l-1.293 1.293a1 1 0 101.414 1.414L10 11.414l1.293 1.293a1 1 0 001.414-1.414L11.414 10l1.293-1.293a1 1 0 00-1.414-1.414L10 8.586 8.707 7.293z" clip-rule="evenodd" /></svg>
                <span>Passwords do not match.</span>
              </div>

              <div v-if="error" class="auth-error">
                <svg fill="currentColor" viewBox="0 0 20 20"><path fill-rule="evenodd" d="M10 18a8 8 0 100-16 8 8 0 000 16zM8.707 7.293a1 1 0 00-1.414 1.414L8.586 10l-1.293 1.293a1 1 0 101.414 1.414L10 11.414l1.293 1.293a1 1 0 001.414-1.414L11.414 10l1.293-1.293a1 1 0 00-1.414-1.414L10 8.586 8.707 7.293z" clip-rule="evenodd" /></svg>
                <span>{{ error }}</span>
              </div>

              <button type="submit" :disabled="loading" class="auth-submit">
                <svg v-if="loading" class="auth-spinner" fill="none" viewBox="0 0 24 24"><circle class="opacity-25" cx="12" cy="12" r="10" stroke="currentColor" stroke-width="4" /><path class="opacity-75" fill="currentColor" d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4zm2 5.291A7.962 7.962 0 014 12H0c0 3.042 1.135 5.824 3 7.938l3-2.647z" /></svg>
                {{ loading ? 'Resetting...' : 'Reset Password' }}
              </button>
            </form>
          </template>

          <p class="auth-switch">
            <router-link to="/login">Back to Login.</router-link>
          </p>
        </div>

        <p class="auth-footer">Copyright &copy; 2026 DermaApp.</p>
      </div>
    </div>

    <!-- Right: Brand Panel -->
    <div class="auth-brand">
      <div class="auth-brand-content">
        <h2 class="auth-brand-title">Create a strong new password for your account.</h2>
        <p class="auth-brand-desc">Use a mix of letters, numbers, and symbols to keep your account secure.</p>
        <div class="auth-brand-tips">
          <div class="brand-tip">
            <svg fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z" /></svg>
            <p>At least 8 characters long</p>
          </div>
          <div class="brand-tip">
            <svg fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z" /></svg>
            <p>Mix of uppercase and lowercase letters</p>
          </div>
          <div class="brand-tip">
            <svg fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z" /></svg>
            <p>Include numbers or special characters</p>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, computed, onMounted } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import apiClient from '@/services/api'

const route = useRoute()
const router = useRouter()

// The reset link has to carry these in the URL, but they must not linger
// there: the address bar, browser history and any outbound Referer header
// would otherwise expose a working password-reset credential. Capture them
// once, then clear the query string.
const token = route.query.token || ''
const email = route.query.email || ''

onMounted(() => {
  if (route.query.token || route.query.email) {
    router.replace({ path: route.path })
  }
})

const password = ref('')
const passwordConfirmation = ref('')
const showPassword = ref(false)
const showConfirm = ref(false)
const loading = ref(false)
const error = ref('')
const success = ref(false)

const passwordMismatch = computed(
  () => passwordConfirmation.value.length > 0 && password.value !== passwordConfirmation.value
)

const handleSubmit = async () => {
  if (password.value !== passwordConfirmation.value) return

  try {
    loading.value = true
    error.value = ''
    await apiClient.post('/auth/reset-password', {
      token,
      email,
      password: password.value,
      password_confirmation: passwordConfirmation.value,
    })
    success.value = true
  } catch (err) {
    error.value = err.response?.data?.message || 'Something went wrong. Please try again.'
  } finally {
    loading.value = false
  }
}
</script>

<style scoped>
@import url('https://fonts.googleapis.com/css2?family=Outfit:wght@400;500;600;700;800&family=DM+Sans:opsz,wght@9..40,400;9..40,500;9..40,600&display=swap');

.auth-page {
  display: flex;
  min-height: 100vh;
  font-family: 'DM Sans', sans-serif;
  background: white;
}

.auth-form-panel {
  width: 45%;
  flex-shrink: 0;
  display: flex;
  align-items: center;
  justify-content: center;
  padding: 2.5rem 3rem;
}
@media (max-width: 1023px) {
  .auth-form-panel { width: 100%; padding: 2rem 1.5rem; }
}
.auth-form-wrap {
  width: 100%;
  max-width: 380px;
}

.auth-logo {
  display: flex;
  align-items: center;
  gap: 0.625rem;
  text-decoration: none;
  margin-bottom: 1rem;
}
.auth-logo-icon {
  width: 38px;
  height: 38px;
  border-radius: 11px;
  background: #2563eb;
  display: flex;
  align-items: center;
  justify-content: center;
  box-shadow: 0 2px 8px rgba(37, 99, 235, 0.3);
}
.auth-logo-icon svg { width: 20px; height: 20px; color: white; }
.auth-logo-text {
  font-family: 'Outfit', sans-serif;
  font-weight: 700;
  font-size: 1.2rem;
  color: #0f172a;
  letter-spacing: -0.02em;
}

.auth-form-body { margin-top: 2.5rem; }

.auth-success-icon,
.auth-warn-icon {
  width: 56px;
  height: 56px;
  border-radius: 14px;
  display: flex;
  align-items: center;
  justify-content: center;
  margin-bottom: 1.5rem;
}
.auth-success-icon { background: #ecfdf5; }
.auth-success-icon svg { width: 28px; height: 28px; color: #059669; }
.auth-warn-icon { background: #fffbeb; }
.auth-warn-icon svg { width: 28px; height: 28px; color: #d97706; }

.auth-title {
  font-family: 'Outfit', sans-serif;
  font-size: 2.25rem;
  font-weight: 700;
  color: #0f172a;
  letter-spacing: -0.03em;
  margin-bottom: 0.5rem;
}
.auth-subtitle {
  font-size: 0.925rem;
  color: #94a3b8;
  margin-bottom: 2.25rem;
  line-height: 1.6;
}

.auth-form {
  display: flex;
  flex-direction: column;
  gap: 1.375rem;
}

.auth-field label {
  display: block;
  font-size: 0.85rem;
  font-weight: 500;
  color: #334155;
  margin-bottom: 0.5rem;
}
.auth-field input {
  width: 100%;
  padding: 0.85rem 1rem;
  border: 1.5px solid #e2e8f0;
  border-radius: 10px;
  background: white;
  font-family: 'DM Sans', sans-serif;
  font-size: 0.925rem;
  color: #0f172a;
  outline: none;
  transition: border-color 0.2s, box-shadow 0.2s;
}
.auth-field input::placeholder { color: #cbd5e1; }
.auth-field input:focus {
  border-color: #2563eb;
  box-shadow: 0 0 0 3px rgba(37, 99, 235, 0.08);
}
.auth-field-input-wrap { position: relative; }
.auth-field-input-wrap input { padding-right: 2.75rem; }
.auth-field-toggle {
  position: absolute;
  right: 0.75rem;
  top: 50%;
  transform: translateY(-50%);
  background: none;
  border: none;
  color: #94a3b8;
  cursor: pointer;
  display: flex;
  padding: 2px;
}
.auth-field-toggle svg { width: 20px; height: 20px; }
.auth-field-toggle:hover { color: #64748b; }

.auth-error {
  display: flex;
  align-items: center;
  gap: 0.5rem;
  padding: 0.7rem 0.875rem;
  background: #fef2f2;
  border: 1px solid #fecaca;
  border-radius: 10px;
  color: #dc2626;
  font-size: 0.825rem;
  font-weight: 500;
}
.auth-error svg { width: 16px; height: 16px; flex-shrink: 0; }

.auth-submit {
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 0.5rem;
  width: 100%;
  padding: 0.9rem;
  margin-top: 0.375rem;
  border: none;
  border-radius: 10px;
  background: #2563eb;
  color: white;
  font-family: 'DM Sans', sans-serif;
  font-size: 0.95rem;
  font-weight: 600;
  cursor: pointer;
  transition: background 0.2s, box-shadow 0.2s, transform 0.15s;
  box-shadow: 0 2px 8px rgba(37, 99, 235, 0.25);
}
.auth-submit:hover:not(:disabled) {
  background: #1d4ed8;
  box-shadow: 0 4px 16px rgba(37, 99, 235, 0.3);
  transform: translateY(-1px);
}
.auth-submit:disabled { opacity: 0.5; cursor: not-allowed; }
.auth-spinner {
  width: 1.25rem;
  height: 1.25rem;
  animation: spin 1s linear infinite;
}
@keyframes spin { to { transform: rotate(360deg); } }

.auth-switch {
  text-align: center;
  margin-top: 1.75rem;
  font-size: 0.875rem;
  color: #64748b;
}
.auth-switch a { color: #2563eb; font-weight: 600; text-decoration: none; }
.auth-switch a:hover { color: #1d4ed8; }

.auth-footer { font-size: 0.75rem; color: #cbd5e1; margin-top: 3rem; }

/* ─── Right: Brand ─── */
.auth-brand {
  display: none;
  flex: 1;
  background: #2563eb;
  border-radius: 24px;
  margin: 1rem;
  overflow: hidden;
}
@media (min-width: 1024px) { .auth-brand { display: flex; } }

.auth-brand-content {
  padding: 3rem;
  display: flex;
  flex-direction: column;
  height: 100%;
}
.auth-brand-title {
  font-family: 'Outfit', sans-serif;
  font-size: 2.25rem;
  font-weight: 700;
  color: white;
  letter-spacing: -0.03em;
  line-height: 1.2;
  max-width: 420px;
  margin-bottom: 0.75rem;
}
.auth-brand-desc {
  font-size: 0.925rem;
  color: rgba(255, 255, 255, 0.7);
  line-height: 1.6;
  max-width: 400px;
  margin-bottom: 3rem;
}

.auth-brand-tips { display: flex; flex-direction: column; gap: 1.25rem; }
.brand-tip { display: flex; align-items: center; gap: 0.875rem; }
.brand-tip svg { width: 22px; height: 22px; color: rgba(255,255,255,0.7); flex-shrink: 0; }
.brand-tip p { font-size: 0.925rem; color: rgba(255,255,255,0.85); margin: 0; }
</style>
