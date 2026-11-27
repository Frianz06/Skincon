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
          <h1 class="auth-title">Create Account</h1>
          <p class="auth-subtitle">Fill in your details to get started with DermaApp.</p>

          <form class="auth-form" @submit.prevent="handleRegister">
            <!-- User Type -->
            <div class="auth-field">
              <label>I am a</label>
              <div class="auth-type-row">
                <button type="button" @click="form.userType = 'patient'" class="auth-type-btn" :class="{ active: form.userType === 'patient' }">
                  <svg fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="1.8" d="M16 7a4 4 0 11-8 0 4 4 0 018 0zM12 14a7 7 0 00-7 7h14a7 7 0 00-7-7z" /></svg>
                  Patient
                </button>
                <button type="button" @click="form.userType = 'owner'" class="auth-type-btn" :class="{ active: form.userType === 'owner' }">
                  <svg fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="1.8" d="M19 21V5a2 2 0 00-2-2H7a2 2 0 00-2 2v16m14 0h2m-2 0h-5m-9 0H3m2 0h5M9 7h1m-1 4h1m4-4h1m-1 4h1m-5 10v-5a1 1 0 011-1h2a1 1 0 011 1v5m-4 0h4" /></svg>
                  Clinic Owner
                </button>
              </div>
            </div>

            <div class="auth-field">
              <label for="name">Full Name</label>
              <input id="name" v-model="form.name" type="text" required placeholder="Enter your full name" />
              <p v-if="errors.name" class="field-error">{{ formatError(errors.name) }}</p>
            </div>

            <div class="auth-field">
              <label for="reg-email">Email</label>
              <input id="reg-email" v-model="form.email" type="email" required placeholder="you@example.com" />
              <p v-if="errors.email" class="field-error">{{ formatError(errors.email) }}</p>
            </div>

            <div class="auth-field">
              <label for="phone">Phone Number</label>
              <input id="phone" v-model="form.phoneNumber" type="tel" required placeholder="09XXXXXXXXX" maxlength="11" inputmode="numeric" @input="form.phoneNumber = form.phoneNumber.replace(/\D/g, '').slice(0, 11)" />
              <p v-if="errors.phone_number" class="field-error">{{ formatError(errors.phone_number) }}</p>
            </div>

            <label v-if="form.userType === 'owner'" class="auth-checkbox">
              <input type="checkbox" v-model="form.isAlsoDermatologist" />
              <span>I am also a licensed Dermatologist</span>
            </label>

            <div class="auth-field">
              <label for="reg-password">Password</label>
              <div class="auth-field-input-wrap">
                <input id="reg-password" v-model="form.password" :type="showPassword ? 'text' : 'password'" required placeholder="Min. 8 characters" />
                <button type="button" class="auth-field-toggle" @click="showPassword = !showPassword">
                  <svg v-if="!showPassword" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="1.8" d="M15 12a3 3 0 11-6 0 3 3 0 016 0z" /><path stroke-linecap="round" stroke-linejoin="round" stroke-width="1.8" d="M2.458 12C3.732 7.943 7.523 5 12 5c4.478 0 8.268 2.943 9.542 7-1.274 4.057-5.064 7-9.542 7-4.477 0-8.268-2.943-9.542-7z" /></svg>
                  <svg v-else fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="1.8" d="M13.875 18.825A10.05 10.05 0 0112 19c-4.478 0-8.268-2.943-9.543-7a9.97 9.97 0 011.563-3.029m5.858.908a3 3 0 114.243 4.243M9.878 9.878l4.242 4.242M9.88 9.88l-3.29-3.29m7.532 7.532l3.29 3.29M3 3l3.59 3.59m0 0A9.953 9.953 0 0112 5c4.478 0 8.268 2.943 9.543 7a10.025 10.025 0 01-4.132 5.411m0 0L21 21" /></svg>
                </button>
              </div>
              <p v-if="errors.password" class="field-error">{{ formatError(errors.password) }}</p>
              <ul class="password-requirements">
                <li :class="{ met: form.password.length >= 8 }">At least 8 characters</li>
                <li :class="{ met: /[A-Z]/.test(form.password) }">At least one uppercase letter</li>
                <li :class="{ met: /[a-z]/.test(form.password) }">At least one lowercase letter</li>
                <li :class="{ met: /[0-9]/.test(form.password) }">At least one number</li>
                <li :class="{ met: /[^A-Za-z0-9]/.test(form.password) }">At least one symbol (!@#$%&*)</li>
              </ul>
            </div>

            <div class="auth-field">
              <label for="reg-confirm">Confirm Password</label>
              <div class="auth-field-input-wrap">
                <input id="reg-confirm" v-model="form.passwordConfirmation" :type="showConfirmPassword ? 'text' : 'password'" required placeholder="Re-enter your password" />
                <button type="button" class="auth-field-toggle" @click="showConfirmPassword = !showConfirmPassword">
                  <svg v-if="!showConfirmPassword" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="1.8" d="M15 12a3 3 0 11-6 0 3 3 0 016 0z" /><path stroke-linecap="round" stroke-linejoin="round" stroke-width="1.8" d="M2.458 12C3.732 7.943 7.523 5 12 5c4.478 0 8.268 2.943 9.542 7-1.274 4.057-5.064 7-9.542 7-4.477 0-8.268-2.943-9.542-7z" /></svg>
                  <svg v-else fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="1.8" d="M13.875 18.825A10.05 10.05 0 0112 19c-4.478 0-8.268-2.943-9.543-7a9.97 9.97 0 011.563-3.029m5.858.908a3 3 0 114.243 4.243M9.878 9.878l4.242 4.242M9.88 9.88l-3.29-3.29m7.532 7.532l3.29 3.29M3 3l3.59 3.59m0 0A9.953 9.953 0 0112 5c4.478 0 8.268 2.943 9.543 7a10.025 10.025 0 01-4.132 5.411m0 0L21 21" /></svg>
                </button>
              </div>
              <p v-if="form.password && form.passwordConfirmation && form.password !== form.passwordConfirmation" class="field-error">Passwords do not match</p>
            </div>

            <div v-if="error" class="auth-error">
              <svg fill="currentColor" viewBox="0 0 20 20"><path fill-rule="evenodd" d="M10 18a8 8 0 100-16 8 8 0 000 16zM8.707 7.293a1 1 0 00-1.414 1.414L8.586 10l-1.293 1.293a1 1 0 101.414 1.414L10 11.414l1.293 1.293a1 1 0 001.414-1.414L11.414 10l1.293-1.293a1 1 0 00-1.414-1.414L10 8.586 8.707 7.293z" clip-rule="evenodd" /></svg>
              <span>{{ error }}</span>
            </div>

            <div v-if="form.userType === 'owner'" class="auth-info">
              <svg fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M13 16h-1v-4h-1m1-4h.01M21 12a9 9 0 11-18 0 9 9 0 0118 0z" /></svg>
              <span>After registration, you'll set up your clinic profile and submit documents for verification.</span>
            </div>

            <button type="submit" :disabled="loading || !isFormValid" class="auth-submit">
              <svg v-if="loading" class="auth-spinner" fill="none" viewBox="0 0 24 24"><circle class="opacity-25" cx="12" cy="12" r="10" stroke="currentColor" stroke-width="4" /><path class="opacity-75" fill="currentColor" d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4zm2 5.291A7.962 7.962 0 014 12H0c0 3.042 1.135 5.824 3 7.938l3-2.647z" /></svg>
              {{ loading ? 'Creating account...' : 'Create Account' }}
            </button>
          </form>

          <p class="auth-switch">
            Already Have An Account? <router-link to="/login">Log In.</router-link>
          </p>
        </div>

        <p class="auth-footer">Copyright &copy; 2026 DermaApp.</p>
      </div>
    </div>

    <!-- Right: Brand Panel -->
    <div class="auth-brand">
      <div class="auth-brand-content">
        <h2 class="auth-brand-title">Start managing your skin health today.</h2>
        <p class="auth-brand-desc">Create your account to book consultations, manage your clinic, or browse the marketplace.</p>

        <!-- Preview Mockup -->
        <div class="auth-preview">
          <div class="preview-card preview-card--main">
            <div class="preview-header">
              <div class="preview-dot preview-dot--red"></div>
              <div class="preview-dot preview-dot--yellow"></div>
              <div class="preview-dot preview-dot--green"></div>
              <span class="preview-header-text">Marketplace</span>
            </div>
            <div class="preview-body">
              <div class="preview-products">
                <div class="preview-product" v-for="n in 3" :key="n">
                  <div class="preview-product-img"></div>
                  <div class="preview-product-info">
                    <div class="preview-product-name"></div>
                    <div class="preview-product-price"></div>
                  </div>
                </div>
              </div>
              <div class="preview-stat-row" style="margin-top: 1rem;">
                <div class="preview-stat">
                  <span class="preview-stat-label">Products</span>
                  <span class="preview-stat-value">2,000+</span>
                  <div class="preview-bar"><div class="preview-bar-fill" style="width: 90%;"></div></div>
                </div>
                <div class="preview-stat">
                  <span class="preview-stat-label">Orders Today</span>
                  <span class="preview-stat-value">156</span>
                  <div class="preview-bar"><div class="preview-bar-fill preview-bar-fill--green" style="width: 65%;"></div></div>
                </div>
              </div>
            </div>
          </div>

          <div class="preview-card preview-card--float preview-card--top">
            <div class="preview-float-icon preview-float-icon--blue">
              <svg fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z" /></svg>
            </div>
            <div>
              <span class="preview-float-title">Account Created</span>
              <span class="preview-float-value">Welcome!</span>
            </div>
          </div>

          <div class="preview-card preview-card--float preview-card--bottom">
            <div class="preview-float-icon preview-float-icon--green">
              <svg fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M16 11V7a4 4 0 00-8 0v4M5 9h14l1 12H4L5 9z" /></svg>
            </div>
            <div>
              <span class="preview-float-title">Skincare Products</span>
              <span class="preview-float-value">Curated for you</span>
            </div>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, reactive, computed } from 'vue'
import { useRouter, useRoute } from 'vue-router'
import { useAuthStore } from '@/stores/auth'

const router = useRouter()
const route = useRoute()
const authStore = useAuthStore()

const form = reactive({
  name: '',
  email: '',
  phoneNumber: '',
  password: '',
  passwordConfirmation: '',
  userType: 'patient',
  isAlsoDermatologist: false
})

const errors = reactive({})
const showPassword = ref(false)
const showConfirmPassword = ref(false)
const loading = ref(false)
const error = ref('')

const formatError = (err) => {
  if (Array.isArray(err)) return err.join('. ')
  return err
}

const isFormValid = computed(() => {
  return (
    form.name &&
    form.email &&
    /^09\d{9}$/.test(form.phoneNumber) &&
    form.password &&
    form.passwordConfirmation &&
    form.password === form.passwordConfirmation &&
    form.password.length >= 8
  )
})

const handleRegister = async () => {
  if (!isFormValid.value) return

  try {
    loading.value = true
    error.value = ''
    Object.keys(errors).forEach(key => delete errors[key])

    const registrationData = {
      name: form.name,
      email: form.email,
      phone_number: form.phoneNumber,
      password: form.password,
      password_confirmation: form.passwordConfirmation,
      user_type: form.userType
    }

    if (form.userType === 'owner' && form.isAlsoDermatologist) {
      registrationData.is_also_dermatologist = true
    }

    const success = await authStore.register(registrationData)

    if (success) {
      if (authStore.user?.email_verified_at === null) {
        router.push('/email-verification')
      } else if (form.userType === 'owner') {
        router.push('/clinic-setup')
      } else {
        // Redirect to intended destination or default
        const redirect = route.query.redirect
        router.push(redirect || '/')
      }
    }
  } catch (err) {
    const responseErrors = err.response?.data?.errors
    if (responseErrors) {
      Object.assign(errors, responseErrors)
    }
    error.value = err.response?.data?.message || 'Registration failed. Please try again.'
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

/* ─── Left: Form ─── */
.auth-form-panel {
  width: 45%;
  flex-shrink: 0;
  display: flex;
  align-items: flex-start;
  justify-content: center;
  padding: 2.5rem 3rem;
  overflow-y: auto;
  max-height: 100vh;
}
@media (max-width: 1023px) {
  .auth-form-panel { width: 100%; padding: 2rem 1.5rem; }
}
.auth-form-wrap {
  width: 100%;
  max-width: 400px;
  padding: 0.5rem 0 2rem;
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
  margin-top: 1.5rem;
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
  font-size: 0.9rem;
  color: #94a3b8;
  margin-bottom: 1.75rem;
  line-height: 1.5;
}

.auth-form {
  display: flex;
  flex-direction: column;
  gap: 1rem;
}

.auth-field label {
  display: block;
  font-size: 0.8rem;
  font-weight: 500;
  color: #334155;
  margin-bottom: 0.35rem;
}
.auth-field input {
  width: 100%;
  padding: 0.75rem 0.875rem;
  border: 1.5px solid #e2e8f0;
  border-radius: 10px;
  background: white;
  font-family: 'DM Sans', sans-serif;
  font-size: 0.9rem;
  color: #0f172a;
  outline: none;
  transition: border-color 0.2s, box-shadow 0.2s;
}
.auth-field input::placeholder {
  color: #cbd5e1;
}
.auth-field input:focus {
  border-color: #2563eb;
  box-shadow: 0 0 0 3px rgba(37, 99, 235, 0.08);
}
.auth-field-input-wrap {
  position: relative;
}
.auth-field-input-wrap input {
  padding-right: 2.75rem;
}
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
.auth-field-toggle svg {
  width: 20px;
  height: 20px;
}
.auth-field-toggle:hover {
  color: #64748b;
}

.field-error {
  font-size: 0.775rem;
  color: #dc2626;
  margin: 0.2rem 0 0;
}

.password-requirements {
  list-style: none;
  padding: 0;
  margin: 0.5rem 0 0;
  display: flex;
  flex-direction: column;
  gap: 0.25rem;
}
.password-requirements li {
  font-size: 0.75rem;
  color: #94a3b8;
  display: flex;
  align-items: center;
  gap: 0.375rem;
}
.password-requirements li::before {
  content: '○';
  font-size: 0.5rem;
  color: #cbd5e1;
}
.password-requirements li.met {
  color: #16a34a;
}
.password-requirements li.met::before {
  content: '✓';
  font-size: 0.7rem;
  color: #16a34a;
}

/* Type selector */
.auth-type-row {
  display: grid;
  grid-template-columns: 1fr 1fr;
  gap: 0.625rem;
}
.auth-type-btn {
  display: flex;
  align-items: center;
  gap: 0.5rem;
  padding: 0.625rem 0.875rem;
  border: 1.5px solid #e2e8f0;
  border-radius: 10px;
  background: white;
  font-family: 'DM Sans', sans-serif;
  font-size: 0.85rem;
  font-weight: 500;
  color: #64748b;
  cursor: pointer;
  transition: all 0.2s;
}
.auth-type-btn svg {
  width: 20px;
  height: 20px;
  flex-shrink: 0;
}
.auth-type-btn:hover {
  border-color: #cbd5e1;
}
.auth-type-btn.active {
  border-color: #2563eb;
  background: #eff6ff;
  color: #2563eb;
}

.auth-checkbox {
  display: flex;
  align-items: center;
  gap: 0.5rem;
  cursor: pointer;
  font-size: 0.825rem;
  color: #475569;
}
.auth-checkbox input {
  width: 1rem;
  height: 1rem;
  accent-color: #2563eb;
}

.auth-error {
  display: flex;
  align-items: center;
  gap: 0.5rem;
  padding: 0.625rem 0.875rem;
  background: #fef2f2;
  border: 1px solid #fecaca;
  border-radius: 10px;
  color: #dc2626;
  font-size: 0.8rem;
  font-weight: 500;
}
.auth-error svg {
  width: 16px;
  height: 16px;
  flex-shrink: 0;
}
.auth-info {
  display: flex;
  align-items: flex-start;
  gap: 0.5rem;
  padding: 0.625rem 0.875rem;
  background: #eff6ff;
  border: 1px solid #bfdbfe;
  border-radius: 10px;
  color: #1d4ed8;
  font-size: 0.8rem;
  line-height: 1.5;
}
.auth-info svg {
  width: 16px;
  height: 16px;
  flex-shrink: 0;
  margin-top: 2px;
}

.auth-submit {
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 0.5rem;
  width: 100%;
  padding: 0.75rem;
  margin-top: 0.25rem;
  border: none;
  border-radius: 10px;
  background: #2563eb;
  color: white;
  font-family: 'DM Sans', sans-serif;
  font-size: 0.9rem;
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
@keyframes spin {
  to { transform: rotate(360deg); }
}

.auth-switch {
  text-align: center;
  margin-top: 1.5rem;
  font-size: 0.875rem;
  color: #64748b;
}
.auth-switch a {
  color: #2563eb;
  font-weight: 600;
  text-decoration: none;
}
.auth-switch a:hover {
  color: #1d4ed8;
}

.auth-footer {
  font-size: 0.75rem;
  color: #cbd5e1;
  margin-top: 2rem;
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
  margin-bottom: 2.5rem;
}

/* ─── Preview ─── */
.auth-preview {
  flex: 1;
  position: relative;
  display: flex;
  align-items: center;
  justify-content: center;
  min-height: 300px;
}

.preview-card {
  background: white;
  border-radius: 16px;
  box-shadow: 0 8px 32px rgba(0,0,0,0.12);
}
.preview-card--main {
  width: 100%;
  max-width: 420px;
  overflow: hidden;
}
.preview-header {
  display: flex;
  align-items: center;
  gap: 6px;
  padding: 0.75rem 1rem;
  border-bottom: 1px solid #f1f5f9;
}
.preview-dot {
  width: 8px;
  height: 8px;
  border-radius: 50%;
}
.preview-dot--red { background: #f87171; }
.preview-dot--yellow { background: #fbbf24; }
.preview-dot--green { background: #34d399; }
.preview-header-text {
  font-size: 0.7rem;
  font-weight: 600;
  color: #94a3b8;
  margin-left: 6px;
  text-transform: uppercase;
  letter-spacing: 0.05em;
}

.preview-body {
  padding: 1.25rem;
}

.preview-products {
  display: flex;
  gap: 0.75rem;
  margin-bottom: 0.5rem;
}
.preview-product {
  flex: 1;
  border-radius: 10px;
  overflow: hidden;
  border: 1px solid #f1f5f9;
}
.preview-product-img {
  height: 60px;
  background: linear-gradient(135deg, #dbeafe, #ede9fe);
}
.preview-product-info {
  padding: 0.5rem;
}
.preview-product-name {
  height: 8px;
  width: 70%;
  background: #e2e8f0;
  border-radius: 4px;
  margin-bottom: 0.375rem;
}
.preview-product-price {
  height: 8px;
  width: 40%;
  background: #2563eb;
  border-radius: 4px;
  opacity: 0.3;
}

.preview-stat-row {
  display: grid;
  grid-template-columns: 1fr 1fr;
  gap: 1rem;
}
.preview-stat-label {
  display: block;
  font-size: 0.65rem;
  color: #94a3b8;
  font-weight: 500;
  text-transform: uppercase;
  letter-spacing: 0.04em;
  margin-bottom: 0.25rem;
}
.preview-stat-value {
  display: block;
  font-family: 'Outfit', sans-serif;
  font-size: 1.25rem;
  font-weight: 700;
  color: #0f172a;
  letter-spacing: -0.02em;
  margin-bottom: 0.5rem;
}
.preview-bar {
  height: 5px;
  border-radius: 3px;
  background: #f1f5f9;
  overflow: hidden;
}
.preview-bar-fill {
  height: 100%;
  border-radius: 3px;
  background: #2563eb;
}
.preview-bar-fill--green {
  background: #10b981;
}

.preview-card--float {
  position: absolute;
  display: flex;
  align-items: center;
  gap: 0.75rem;
  padding: 0.75rem 1rem;
  animation: floatCard 5s ease-in-out infinite;
}
.preview-card--top {
  top: 0;
  right: 0;
  animation-delay: 0s;
}
.preview-card--bottom {
  bottom: 0;
  left: 0;
  animation-delay: -2.5s;
}
@keyframes floatCard {
  0%, 100% { transform: translateY(0); }
  50% { transform: translateY(-8px); }
}

.preview-float-icon {
  width: 36px;
  height: 36px;
  border-radius: 10px;
  display: flex;
  align-items: center;
  justify-content: center;
  flex-shrink: 0;
}
.preview-float-icon svg {
  width: 18px;
  height: 18px;
}
.preview-float-icon--blue {
  background: #eff6ff;
  color: #2563eb;
}
.preview-float-icon--green {
  background: #ecfdf5;
  color: #059669;
}
.preview-float-title {
  display: block;
  font-size: 0.7rem;
  color: #94a3b8;
  font-weight: 500;
}
.preview-float-value {
  display: block;
  font-family: 'Outfit', sans-serif;
  font-size: 0.95rem;
  font-weight: 700;
  color: #0f172a;
  letter-spacing: -0.01em;
}
</style>
