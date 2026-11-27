# DermaApp

Web-based integrated management platform for dermatological products and services in
Cavite, with a decision support system, online consultations, and clinic operations
(HR, CRM, procurement and inventory).

| Component | Stack | Directory |
|---|---|---|
| Backend API | Laravel 12 · PHP 8.2+ · MySQL 8 · Sanctum · Spatie Permission | [`backend/`](backend/README.md) |
| Web frontend | Vue 3 (Composition API) · Vite 7 · Tailwind CSS 4 · Pinia | [`web/`](web/README.md) |

---

## Setting up on a new machine

### Prerequisites

| Tool | Version | Check |
|---|---|---|
| PHP | 8.2 or newer | `php -v` |
| Composer | 2.x | `composer -V` |
| MySQL | 8.0 or newer | `mysql --version` |
| Node.js | 20.19+ or 22.12+ | `node -v` |
| Git | any | `git --version` |

PHP needs these extensions enabled in `php.ini` (uncomment by removing the leading `;`):
`pdo_mysql`, `mbstring`, `openssl`, `fileinfo`, `gd`, `zip`, `curl`.

### 1. Clone and install

```bash
git clone <repository-url> DermaApp
cd DermaApp

cd backend && composer install
cd ../web && npm install
```

### 2. Create the database

```bash
mysql -u root -p -e "CREATE DATABASE dermaapp CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;"
```

### 3. Configure the backend

```bash
cd backend
cp .env.example .env       # Windows CMD: copy .env.example .env
php artisan key:generate
```

Open `.env` and set your MySQL credentials plus **the one decision that matters**:

```env
DB_DATABASE=dermaapp
DB_USERNAME=root
DB_PASSWORD=your_mysql_password

SEED_DEMO_DATA=false   # clean install  — real data only
SEED_DEMO_DATA=true    # demo machine   — sample clinics, patients, transactions
```

### 4. Build the database — pick one

> **Do not skip seeding.** Migrations create tables only. On a database with no
> seed data there are no roles, so the very first registration fails with
> `500 · There is no role named 'owner' for guard 'web'`. `SEED_DEMO_DATA=false`
> is how you get a *clean* install — not skipping `db:seed`.

**A · Clean install (no mock data)** — `SEED_DEMO_DATA=false`

```bash
php artisan migrate
php artisan db:seed
```

Produces exactly this, and nothing invented:

| | Count |
|---|---|
| Roles / permissions | 6 / 133 |
| Users | 1 — the platform administrator |
| Tenants · clinics · products · services | 0 · 0 · 0 · 0 |

Sign in as `admin@dermaapp.com` / `Admin@123`, **change that password**, then
register the first clinic owner through the UI and approve them from
**Credentials**. Owners register at `/register`; the platform admin approves the
clinic and the dermatologist credentials.

**B · Demo machine (sample data for a walkthrough)** — `SEED_DEMO_DATA=true`

```bash
php artisan migrate:fresh --seed
```

Produces roughly: 5 tenants, 8 clinics, 83 users, 52 products, 41 services,
26 appointments and 51 consultations, with diagnoses, prescriptions, purchase
orders and payroll history. Demo logins are listed in
[backend/README.md](backend/README.md#demo-accounts-only-when-seed_demo_datatrue).

### 5. Link storage (required)

```bash
php artisan storage:link
```

Skip it and every uploaded image — clinic logos, product photos, credential
documents — returns 404. On Windows, run the terminal **as Administrator** if the
symlink fails.

### 6. Configure the frontend

```bash
cd ../web
cp .env.example .env       # Windows CMD: copy .env.example .env
```

The defaults point at `http://127.0.0.1:8000`, which matches `php artisan serve`.
Change both URLs only if you run the API on another port.

### 7. Run it

Three terminals, all from the repository root:

```bash
cd backend && php artisan serve      # http://localhost:8000
cd web     && npm run dev            # http://localhost:5173
cd backend && php artisan queue:work # background jobs
```

The queue worker is not optional in practice — low-stock alerts and other
notifications sit in the `jobs` table until something processes them.

### Verifying the setup

```bash
curl http://localhost:8000/api/public/services   # expect HTTP 200
```

Then open `http://localhost:5173` and log in. If the frontend loads but every
request fails, `VITE_API_BASE_URL` does not match the port the API is on.

### Common problems

| Symptom | Cause |
|---|---|
| `500 · There is no role named 'owner'` on register | `db:seed` was never run — see step 4 |
| Images and documents 404 | `php artisan storage:link` not run |
| `SQLSTATE[HY000] [1049] Unknown database` | Database not created (step 2) |
| Frontend loads, all API calls fail | `VITE_API_BASE_URL` port mismatch, or API not running |
| Port 8000 already in use | Another project holds it — `php artisan serve --port=8080` and update `web/.env` |
| Changed `.env` but nothing happened | `php artisan config:clear` |
| Notifications never arrive | `php artisan queue:work` not running |

---

## Demo data

Mock data is controlled by one flag in `backend/.env`:

```env
SEED_DEMO_DATA=true    # local development / demo machine
SEED_DEMO_DATA=false   # production (default in .env.example)
```

When disabled, `php artisan db:seed` installs only reference data — roles and
permissions, the platform administrator, platform settings, the DSS skin-condition
catalogue and the Philippine statutory deduction tables. No fabricated tenants,
clinics or patients are created, and the demo seeders refuse to run even if invoked
directly.

Full breakdown: [backend/README.md → Database Seeding](backend/README.md#-database-seeding).

## Testing

```bash
cd backend && php artisan test
```

## Documentation

| Document | Contents |
|---|---|
| [`backend/README.md`](backend/README.md) | Setup, API endpoints, roles & permissions, seeding |