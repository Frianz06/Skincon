import { defineStore } from 'pinia'
import { authService } from '@/services'
import { useTenantStore } from '@/stores/tenant'

export const useAuthStore = defineStore('auth', {
  state: () => ({
    user: JSON.parse(localStorage.getItem('user') || 'null'),
    token: localStorage.getItem('auth_token') || null,
    loading: false,
    error: null,
    registrationSuccess: false
  }),

  getters: {
    isAuthenticated: (state) => !!state.token,
    
    // Check if user bypasses RBAC (access_level = 0)
    bypassesRbac: (state) => state.user?.access_level === 0,
    
    isPlatformAdmin: (state) => state.user?.access_level === 0 || state.user?.roles?.includes('platform_admin') || state.user?.user_type === 'platform_admin' || state.user?.roles?.includes('super_admin') || state.user?.user_type === 'super_admin',
    isSuperAdmin: (state) => state.user?.access_level === 0 || state.user?.roles?.includes('platform_admin') || state.user?.user_type === 'platform_admin' || state.user?.roles?.includes('super_admin') || state.user?.user_type === 'super_admin',
    isBranchManager: (state) => state.user?.roles?.includes('branch_manager') || state.user?.user_type === 'branch_manager' || state.user?.roles?.includes('clinic_admin') || state.user?.user_type === 'clinic_admin',
    // Backward compat alias
    isClinicManager: (state) => state.user?.roles?.includes('branch_manager') || state.user?.user_type === 'branch_manager' || state.user?.roles?.includes('clinic_admin') || state.user?.user_type === 'clinic_admin',
    isClinicAdmin: (state) => state.user?.roles?.includes('branch_manager') || state.user?.user_type === 'branch_manager' || state.user?.roles?.includes('clinic_admin') || state.user?.user_type === 'clinic_admin',
    isDermatologist: (state) => state.user?.roles?.includes('dermatologist') || state.user?.user_type === 'dermatologist',
    isPatient: (state) => state.user?.roles?.includes('patient') || state.user?.user_type === 'patient',
    isOwner: (state) => state.user?.roles?.includes('owner') || state.user?.user_type === 'owner',
    
    // Tenant-related getters
    tenantId: (state) => state.user?.tenant_id || null,
    tenant: (state) => state.user?.tenant || null,
    hasTenant: (state) => !!state.user?.tenant_id,
    
    // Check if owner needs to complete clinic setup
    ownerNeedsClinicSetup: (state) => {
      const isOwner = state.user?.roles?.includes('owner') || state.user?.user_type === 'owner'
      if (!isOwner) return false
      
      const ownedClinic = state.user?.owned_clinic
      // Owner needs setup if: no clinic exists, or clinic is draft/rejected
      if (!ownedClinic) return true
      const status = ownedClinic.setup_status
      if (!status || status === 'draft' || status === 'rejected') return true
      
      return false
    },
    
    // Check if owner clinic is pending review
    ownerClinicPendingReview: (state) => {
      const isOwner = state.user?.roles?.includes('owner') || state.user?.user_type === 'owner'
      if (!isOwner) return false
      
      const ownedClinic = state.user?.owned_clinic
      return ownedClinic?.setup_status === 'pending_review'
    },
    
    // Get owned clinic info
    ownedClinic: (state) => state.user?.owned_clinic || null,
    
    // Get all roles
    roles: (state) => state.user?.roles || [],
    
    // Get all permissions
    permissions: (state) => state.user?.permissions || [],
    
    // Check if user has a specific role
    hasRole: (state) => (role) => {
      if (!state.user?.roles) return false
      if (Array.isArray(role)) {
        return role.some(r => state.user.roles.includes(r))
      }
      return state.user.roles.includes(role)
    },
    
    // Check if user has a specific permission
    hasPermission: (state) => (permission) => {
      // Users with access_level = 0 bypass all permission checks
      if (state.user?.access_level === 0) return true
      // Platform admin role has all permissions
      if (state.user?.roles?.includes('platform_admin') || state.user?.roles?.includes('super_admin')) return true
      if (!state.user?.permissions) return false
      if (Array.isArray(permission)) {
        return permission.some(p => state.user.permissions.includes(p))
      }
      return state.user.permissions.includes(permission)
    },

    // Check if user can access admin features
    canAccessAdmin: (state) => {
      const adminRoles = ['platform_admin', 'super_admin', 'branch_manager', 'clinic_admin', 'dermatologist']
      return state.user?.roles?.some(r => adminRoles.includes(r)) || 
             adminRoles.includes(state.user?.user_type)
    },

    // Check if dermatologist needs to submit credentials
    needsCredentialSubmission: (state) => {
      const isDermatologist = state.user?.roles?.includes('dermatologist') || state.user?.user_type === 'dermatologist'
      if (!isDermatologist) return false
      // Check if not approved
      return !state.user?.is_approved || state.user?.approval_status !== 'approved'
    },

    // Get approval/credential status for dermatologists
    credentialStatus: (state) => {
      return state.user?.approval_status || 'pending'
    },

    // Check if dermatologist is fully verified
    isDermatologistVerified: (state) => {
      const isDermatologist = state.user?.roles?.includes('dermatologist') || state.user?.user_type === 'dermatologist'
      if (!isDermatologist) return true // Non-dermatologists don't need verification
      return state.user?.is_approved && state.user?.approval_status === 'approved'
    },

    // Owner-Dermatologist getters
    // Only medical staff may open patient consultations (records, chat, diagnosis).
    // Non-medical owners/branch managers get oversight through Dashboard & Analytics instead.
    canAccessConsultations: (state) => {
      if (state.user?.access_level === 0) return true // platform admin
      const isDermatologist = state.user?.roles?.includes('dermatologist') || state.user?.user_type === 'dermatologist'
      if (isDermatologist) {
        return state.user?.is_approved === true && state.user?.approval_status === 'approved'
      }
      // Owners who are also licensed dermatologists need their credentials approved
      if (state.user?.is_also_dermatologist === true) {
        return state.user?.dermatologist_status === 'approved'
      }
      return false
    },

    isOwnerDermatologist: (state) => state.user?.is_also_dermatologist === true,
    ownerDermatologistStatus: (state) => state.user?.dermatologist_status || 'none',
    isOwnerDermatologistVerified: (state) => state.user?.is_also_dermatologist === true && state.user?.dermatologist_status === 'approved',
    ownerDermatologistNeedsAction: (state) => state.user?.is_also_dermatologist === true && state.user?.dermatologist_status === 'rejected'
  },

  actions: {
    async login(email, password) {
      this.loading = true
      this.error = null
      
      try {
        const response = await authService.login(email, password)
        
        if (response.success && response.data) {
          this.token = response.data.token
          this.user = response.data.user
          
          // Save to localStorage
          localStorage.setItem('auth_token', response.data.token)
          localStorage.setItem('user', JSON.stringify(response.data.user))
          
          // Sync tenant data with tenant store
          const tenantStore = useTenantStore()
          tenantStore.setUserTenant(response.data.user.tenant || null)
          
          return true
        }
        
        throw new Error(response.message || 'Login failed')
      } catch (error) {
        this.error = error.response?.data?.message || error.message
        throw error
      } finally {
        this.loading = false
      }
    },

    async logout() {
      try {
        await authService.logout()
      } catch (error) {
        console.error('Logout error:', error)
      } finally {
        this.token = null
        this.user = null
        localStorage.removeItem('auth_token')
        localStorage.removeItem('user')
        
        // Clear tenant store
        const tenantStore = useTenantStore()
        tenantStore.clearAll()
      }
    },

    async fetchUser() {
      try {
        const response = await authService.getCurrentUser()
        
        if (response.success && response.data) {
          this.user = response.data.user
          localStorage.setItem('user', JSON.stringify(response.data.user))
          
          // Sync tenant data with tenant store
          const tenantStore = useTenantStore()
          tenantStore.setUserTenant(response.data.user.tenant || null)
        }
      } catch (error) {
        console.error('Fetch user error:', error)
        this.logout()
      }
    },

    async register(registrationData) {
      this.loading = true
      this.error = null
      this.registrationSuccess = false
      
      try {
        const response = await authService.register(registrationData)
        
        if (response.success && response.data) {
          this.token = response.data.token
          this.user = response.data.user
          this.registrationSuccess = true
          
          // Save to localStorage
          localStorage.setItem('auth_token', response.data.token)
          localStorage.setItem('user', JSON.stringify(response.data.user))
          
          // Sync tenant data with tenant store
          const tenantStore = useTenantStore()
          tenantStore.setUserTenant(response.data.user.tenant || null)
          
          return true
        }
        
        throw new Error(response.message || 'Registration failed')
      } catch (error) {
        this.error = error.response?.data?.message || error.message
        throw error
      } finally {
        this.loading = false
      }
    }
  }
})
