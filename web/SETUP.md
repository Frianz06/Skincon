# DermaApp Web Admin Dashboard - Setup Guide

## Quick Start

### 1. Install Dependencies
```bash
cd web
npm install
```

### 2. Create Super Admin User

In Laravel backend directory:
```bash
php artisan tinker
```

Run this code:
```php
$admin = \App\Models\User::create([
    'name' => 'Super Admin',
    'email' => 'admin@dermaapp.com',
    'password' => bcrypt('Admin@123'),
    'user_type' => 'super_admin',
    'phone' => '+639123456789',
    'email_verified_at' => now(),
    'is_approved' => true,
    'approval_status' => 'approved'
]);

$admin->assignRole('super_admin');
```

### 3. Start Development Server
```bash
npm run dev
```

Navigate to `http://localhost:5173`

## Login Credentials

- **Email**: admin@dermaapp.com
- **Password**: Admin@123

## Testing Complete Workflow

### Step 1: Submit Credentials
1. Register as dermatologist in the web app
2. Submit credentials with:
   - Medical license (PDF/Image)
   - Government ID (PDF/Image)
   - Selfie photo (Image)

### Step 2: Review & Approve (Web Dashboard)
1. Login as super admin
2. Navigate to "Credential Reviews"
3. Click "Review" on pending submission
4. View all uploaded documents
5. **Approve** with admin notes OR **Reject** with reason

### Step 3: Verify
- Check database: `users.is_approved` should be `true`
- Check email notifications sent
- Mobile app shows approved status

## Project Structure

```
web/src/
├── views/
│   ├── LoginView.vue              # Login page
│   ├── DashboardView.vue          # Stats overview
│   ├── CredentialsListView.vue    # List with filtering
│   └── CredentialDetailView.vue   # Detail + approve/reject
├── layouts/
│   └── DashboardLayout.vue        # Sidebar layout
├── services/
│   ├── api.js                     # Axios setup
│   └── index.js                   # API methods
├── stores/
│   └── auth.js                    # Pinia auth state
└── router/
    └── index.js                   # Routes + guards
```

## API Endpoints

- `POST /api/auth/login` - Super admin login
- `GET /api/admin/credentials` - List submissions
- `GET /api/admin/credentials/{id}` - Get submission details
- `POST /api/admin/credentials/{id}/approve` - Approve
- `POST /api/admin/credentials/{id}/reject` - Reject

## Troubleshooting

**401 Unauthorized**
- Clear browser localStorage
- Re-login with super admin credentials

**Documents not loading**
```bash
php artisan storage:link
```

**Cannot login**
- Ensure Laravel backend running on port 8000
- Check super admin user exists with role

## What's Complete

✅ Authentication with Sanctum
✅ Dashboard with stats overview
✅ Credentials list with filtering/pagination
✅ Credential detail view with document previews
✅ Approve/reject functionality
✅ RBAC enforcement (super_admin only)
✅ Real-time pending count badge
✅ Responsive TailwindCSS UI

## Phase 1 Week 2: COMPLETE ✅

Next: **Phase 2 Week 3** - Patient Profile & Consultation Module
