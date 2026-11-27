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
          <template v-if="sent">
            <div class="auth-success-icon">
              <svg fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="1.8" d="M3 19v-8.93a2 2 0 01.89-1.664l7-4.666a2 2 0 012.22 0l7 4.666A2 2 0 0121 10.07V19M3 19a2 2 0 002 2h14a2 2 0 002-2M3 19l6.75-4.5M21 19l-6.75-4.5M3 10l6.75 4.5M21 10l-6.75 4.5m0 0l-1.14.76a2 2 0 01-2.22 0l-1.14-.76" />
              </svg>
            </div>
            <h1 class="auth-title">Check Your Email</h1>
            <p class="auth-subtitle">We sent a password reset link to <strong>{{ submittedEmail }}</strong>. Check your inbox and follow the instructions.</p>
            <button class="auth-submit" @click="resend" :disabled="resending">
              <svg v-if="resending" class="auth-spinner" fill="none" viewBox="0 0 24 24"><circle class="opacity-25" cx="12" cy="12" r="10" stroke="currentColor" stroke-width="4" /><path class="opacity-75" fill="currentColor" d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4zm2 5.291A7.962 7.962 0 014 12H0c0 3.042 1.135 5.824 3 7.938l3-2.647z" /></svg>
              {{ resending ? 'Resending...' : 'Resend Email' }}
            </button>
          </template>

          <!-- Form state -->
          <template v-else>
            <h1 class="auth-title">Forgot Password?</h1>
            <p class="auth-subtitle">Enter your email address and we'll send you a link to reset your password.</p>

            <form class="auth-form" @submit.prevent="handleSubmit">
              <div class="auth-field">
                <label for="email">Email</label>
                <input id="email" v-model="email" type="email" required placeholder="you@example.com" autofocus />
              </div>

              <div v-if="error" class="auth-error">
                <svg fill="currentColor" viewBox="0 0 20 20"><path fill-rule="evenodd" d="M10 18a8 8 0 100-16 8 8 0 000 16zM8.707 7.293a1 1 0 00-1.414 1.414L8.586 10l-1.293 1.293a1 1 0 101.414 1.414L10 11.414l1.293 1.293a1 1 0 001.414-1.414L11.414 10l1.293-1.293a1 1 0 00-1.414-1.414L10 8.586 8.707 7.293z" clip-rule="evenodd" /></svg>
                <span>{{ error }}</span>
              </div>

              <button type="submit" :disabled="loading" class="auth-submit">
                <svg v-if="loading" class="auth-spinner" fill="none" viewBox="0 0 24 24"><circle class="opacity-25" cx="12" cy="12" r="10" stroke="currentColor" stroke-width="4" /><path class="opacity-75" fill="currentColor" d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4zm2 5.291A7.962 7.962 0 014 12H0c0 3.042 1.135 5.824 3 7.938l3-2.647z" /></svg>
                {{ loading ? 'Sending...' : 'Send Reset Link' }}
              </button>
            </form>
          </template>

          <p class="auth-switch">
            Remembered your password? <router-link to="/login">Back to Login.</router-link>
          </p>
        </div>

        <p class="auth-footer">Copyright &copy; 2026 DermaApp.</p>
      </div>
    </div>

    <!-- Right: Brand Panel -->
    <div class="auth-brand">
      <div class="auth-brand-content">
        <h2 class="auth-brand-title">Secure account recovery for your clinic platform.</h2>
        <p class="auth-brand-desc">Reset your password quickly and securely. We'll send a one-time link directly to your email.</p>
        <div class="auth-brand-steps">
          <div class="brand-step">
            <div class="brand-step-num">1</div>
            <p>Enter your registered email address</p>
          </div>
          <div class="brand-step">
            <div class="brand-step-num">2</div>
            <p>Check your inbox for the reset link</p>
          </div>
          <div class="brand-step">
            <div class="brand-step-num">3</div>
            <p>Set a new password and log in</p>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref } from 'vue'
import apiClient from '@/services/api'

const email = ref('')
const loading = ref(false)
const resending = ref(false)
const error = ref('')
const sent = ref(false)
const submittedEmail = ref('')

const sendResetLink = async (addr) => {
  const response = await apiClient.post('/auth/forgot-password', { email: addr })
  return response.data
}

const handleSubmit = async () => {
  try {
    loading.value = true
    error.value = ''
    await sendResetLink(email.value)
    submittedEmail.value = email.value
    sent.value = true
  } catch (err) {
    error.value = err.response?.data?.message || 'Something went wrong. Please try again.'
  } finally {
    loading.value = false
  }
}

const resend = async () => {
  try {
    resending.value = true
    error.value = ''
    await sendResetLink(submittedEmail.value)
  } catch (err) {
    error.value = err.response?.data?.message || 'Something went wrong. Please try again.'
  } finally {
    resending.value = false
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

/* ─── Left: Form ─── */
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
.auth-logo-icon svg {
  width: 20px;
  height: 20px;
  color: white;
}
.auth-logo-text {
  font-family: 'Outfit', sans-serif;
  font-weight: 700;
  font-size: 1.2rem;
  color: #0f172a;
  letter-spacing: -0.02em;
}

.auth-form-body {
  margin-top: 2.5rem;
}

.auth-success-icon {
  width: 56px;
  height: 56px;
  border-radius: 14px;
  background: #eff6ff;
  display: flex;
  align-items: center;
  justify-content: center;
  margin-bottom: 1.5rem;
}
.auth-success-icon svg {
  width: 28px;
  height: 28px;
  color: #2563eb;
}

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
.auth-subtitle strong {
  color: #334155;
  font-weight: 600;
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
.auth-error svg {
  width: 16px;
  height: 16px;
  flex-shrink: 0;
}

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
.auth-submit:disabled {
  opacity: 0.5;
  cursor: not-allowed;
}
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
.auth-switch a {
  color: #2563eb;
  font-weight: 600;
  text-decoration: none;
}
.auth-switch a:hover { color: #1d4ed8; }

.auth-footer {
  font-size: 0.75rem;
  color: #cbd5e1;
  margin-top: 3rem;
}

/* ─── Right: Brand ─── */
.auth-brand {
  display: none;
  flex: 1;
  background: #2563eb;
  border-radius: 24px;
  margin: 1rem;
  position: relative;
  overflow: hidden;
}
@media (min-width: 1024px) {
  .auth-brand { display: flex; }
}

.auth-brand-content {
  position: relative;
  z-index: 1;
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

.auth-brand-steps {
  display: flex;
  flex-direction: column;
  gap: 1.5rem;
}
.brand-step {
  display: flex;
  align-items: center;
  gap: 1rem;
}
.brand-step-num {
  width: 36px;
  height: 36px;
  border-radius: 50%;
  background: rgba(255, 255, 255, 0.15);
  color: white;
  font-family: 'Outfit', sans-serif;
  font-weight: 700;
  font-size: 1rem;
  display: flex;
  align-items: center;
  justify-content: center;
  flex-shrink: 0;
}
.brand-step p {
  font-size: 0.925rem;
  color: rgba(255, 255, 255, 0.85);
  margin: 0;
}
</style>
