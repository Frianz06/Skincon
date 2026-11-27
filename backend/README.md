# DermaApp Backend API

Laravel 12 RESTful API for dermatology management platform.

## 🚀 Setup Instructions

### Prerequisites
- PHP 8.2+
- Composer
- MySQL 8.0+
- Redis (optional, uses database cache for development)

### Installation

> Setting up a brand-new machine? The full walkthrough — including the frontend,
> prerequisites and troubleshooting — is in the
> [root README](../README.md#setting-up-on-a-new-machine).

1. **Install Dependencies**
```bash
composer install
```

2. **Environment Configuration**
```bash
cp .env.example .env      # Windows CMD: copy .env.example .env
php artisan key:generate
```
Then set `DB_DATABASE`, `DB_USERNAME`, `DB_PASSWORD` and decide on `SEED_DEMO_DATA`
(see [Database Seeding](#-database-seeding) below).

3. **Create Database** (if not exists)
```bash
mysql -u root -p -e "CREATE DATABASE dermaapp CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;"
```

4. **Run Migrations**
```bash
php artisan migrate
```

5. **Seed the Database** — required, not optional
```bash
php artisan db:seed
```
Migrations create tables only. Without seeding there are no roles, and the first
registration fails with `There is no role named 'owner' for guard 'web'`. A *clean*
install means `SEED_DEMO_DATA=false`, not skipping this step — see
[Database Seeding](#-database-seeding) below.

6. **Link Storage** (required, or uploaded images return 404)
```bash
php artisan storage:link
```

7. **Start Development Server**
```bash
php artisan serve
```

API will be available at: `http://localhost:8000/api`

8. **Start the Queue Worker** (separate terminal)
```bash
php artisan queue:work
```
`QUEUE_CONNECTION=database`, so notifications such as low-stock alerts stay queued
in the `jobs` table until a worker runs.

---

## 🌱 Database Seeding

Mock data is controlled by a single `.env` flag so a production deployment never
receives fabricated tenants, clinics or patients.

```env
SEED_DEMO_DATA=true    # local development / demo machine
SEED_DEMO_DATA=false   # production (default in .env.example)
```

> Migrations only build schema — they never insert mock records — so this flag
> governs **seeders**. After changing it run `php artisan config:clear` if your
> config is cached.

### Resulting database

Verified on a scratch database built from scratch with each setting:

| | `SEED_DEMO_DATA=false` | `SEED_DEMO_DATA=true` |
|---|---|---|
| Roles / permissions | 6 / 133 | 11 / 133 |
| Users | 1 (platform admin) | 83 |
| Tenants | 0 | 5 |
| Clinics | 0 | 8 |
| Products / services | 0 / 0 | 52 / 41 |
| Appointments / consultations | 0 / 0 | 26 / 51 |

With the flag off you get a working, empty system: sign in as the platform admin,
register the first owner through the UI, and approve them.

### What runs at each setting

| Seeder | `false` | `true` | Purpose |
|---|:--:|:--:|---|
| `RolePermissionSeeder` | ✅ | ✅ | Roles and permissions |
| `SuperAdminSeeder` | ✅ | ✅ | Platform administrator account |
| `PlatformSettingsSeeder` | ✅ | ✅ | Platform configuration |
| `DssSkinConditionsSeeder` | ✅ | ✅ | DSS skin-condition catalogue |
| `PhGovernmentDeductionsSeeder` | ✅ | ✅ | SSS / PhilHealth / Pag-IBIG tables |
| `HrLeaveType` · `HrDepartment` · `HrSalaryComponent` | ✅ | ✅ | Standard per-tenant reference data |
| `ComprehensiveDataSeeder` | ⊘ | ✅ | Demo tenants, clinics, staff, patients, catalogue, transactions |
| `ProcurementDemoSeeder` | ⊘ | ✅ | Suppliers, Finance Officer, PO approval chain, low stock |
| `ClinicalDemoSeeder` | ⊘ | ✅ | Diagnoses, prescriptions, appointment downpayments |
| `RealisticSampleData` · `AttendanceTest` · `TenantAttendanceDemo` · `MultiRoleUser` · `DermatologistProfile` · `HrPayroll` | ⊘ | ✅ | Additional mock datasets |

Everything in the “always” group is genuine reference data the application cannot
run without — no invented business records.

### Guarded in two places

1. `DatabaseSeeder` only calls the demo group when the flag is enabled.
2. Every demo seeder uses the `SkipsWhenDemoDataDisabled` trait, so calling one
   directly is still refused:

```bash
$ php artisan db:seed --class=ComprehensiveDataSeeder
⊘ ComprehensiveDataSeeder skipped — SEED_DEMO_DATA is disabled
```

### Rebuilding demo data

`ComprehensiveDataSeeder` builds a complete dataset with unique emails, so it cannot
be layered on top of itself. Re-running skips it with a hint rather than crashing.
For a clean rebuild:

```bash
php artisan migrate:fresh --seed
```

### Demo accounts (only when `SEED_DEMO_DATA=true`)

| Role | Email | Password |
|---|---|---|
| Platform admin | `admin@dermaapp.com` | `Admin@123` |
| Clinic owner | `owner@dermacare-group.ph` | `Password@123` |
| Finance officer | `finance@dermacare-group.ph` | `Password@123` |
| Branch manager | `admin@dermacare-bacoor.ph` | `Password@123` |
| Patient | *(see seeded patients)* | `Patient@123` |

---

## 📚 API Endpoints

### Authentication
- `POST /api/auth/register` - Register new user
- `POST /api/auth/login` - Login user
- `POST /api/auth/logout` - Logout (revoke token)
- `GET /api/auth/me` - Get current user
- `POST /api/auth/email/resend` - Resend verification email
- `GET /api/auth/email/verify/{id}/{hash}` - Verify email

### Example Registration Request
```json
POST /api/auth/register
{
  "name": "Juan Dela Cruz",
  "email": "juan@example.com",
  "password": "Password123!",
  "password_confirmation": "Password123!",
  "user_type": "patient",
  "phone_number": "09123456789"
}
```

**Phone numbers** must be 11 digits in `09XXXXXXXXX` form. `+63`, `0063`, `63` and
bare `9XXXXXXXXX` inputs are normalised automatically, so users never have to delete
the `+63` prefix themselves.

**User Types:**
- `patient` - Regular patient
- `dermatologist` - Medical professional (needs approval)
- `owner` - Clinic owner (needs approval; may also be a dermatologist)
- `branch_manager` - Clinic operations manager

---

## 👥 Roles & Permissions

### 6 Roles Seeded
| Role | Scope |
|---|---|
| `platform_admin` | Platform-wide (`access_level = 0` bypasses RBAC) |
| `owner` | Clinic owner — business operations |
| `branch_manager` | Clinic operations manager |
| `dermatologist` | Medical consultations |
| `staff` | Clinic staff (e.g. the Finance Officer who releases purchase orders) |
| `patient` | End user |

Run `php artisan db:seed --class=RolePermissionSeeder` to (re)apply roles and
permissions — this is safe on production and prints the per-role permission counts.

> **Medical data access:** only verified medical staff can open patient
> consultations. A non-dermatologist owner or branch manager sees clinic
> statistics on the dashboard but cannot read consultation records.

---

## 🗄️ Database Tables

✅ `users` - User accounts with approval workflow  
✅ `roles` & `permissions` - Spatie Permission RBAC  
✅ `patients` - Extended patient profiles  
✅ `clinics` - Clinic information  
✅ `clinic_users` - User-clinic relationships  
✅ `credential_submissions` - Dermatologist verification

---

## 🧪 Quick Test

```bash
curl -X POST http://localhost:8000/api/auth/register \
  -H "Content-Type: application/json" \
  -H "Accept: application/json" \
  -d '{
    "name": "Test Patient",
    "email": "test@example.com",
    "password": "Password123!",
    "password_confirmation": "Password123!",
    "user_type": "patient"
  }'
```

---

## 📦 Tech Stack

- **Laravel 12.46** - Backend framework
- **MySQL 8.0+** - Database
- **Sanctum** - API authentication
- **Spatie Permission** - RBAC
- **Pusher** - Real-time (Phase 2)

---

## ✅ Phase 1 Complete

- [x] Laravel 12 project setup
- [x] Database migrations (users, roles, clinics, patients)
- [x] User model with RBAC
- [x] Authentication API (register, login, logout)
- [x] Email verification
- [x] Multi-role support
- [x] Role & permission seeder
