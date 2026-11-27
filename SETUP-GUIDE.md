# DermaApp - Setup & Configuration Guide

This guide will help you set up and run the DermaApp backend (Laravel) and web (Vue.js) applications.

---

## Prerequisites

Before you begin, ensure you have the following installed:

| Software | Version | Check Command |
|----------|---------|---------------|
| PHP | >= 8.2 | `php -v` |
| Composer | Latest | `composer -V` |
| Node.js | >= 20.19.0 or >= 22.12.0 | `node -v` |
| npm | Latest | `npm -v` |
| MySQL | >= 8.0 (optional, can use SQLite) | `mysql --version` |

---

## Project Structure

```
DermaApp/
├── backend/          # Laravel 12 API
└── web/              # Vue 3 + Vite Admin Dashboard
```

---

## Backend Setup (Laravel)

### 1. Navigate to Backend Directory

```bash
cd backend
```

### 2. Install PHP Dependencies

```bash
composer install
```

### 3. Create Environment File

```bash
cp .env.test .env
```

### 4. Configure Environment Variables

Edit the `.env` file with your settings:

```dotenv
# Application
APP_NAME=DermaApp
APP_ENV=local
APP_DEBUG=true
APP_URL=http://127.0.0.1:8000

# Database (Option A: MySQL)
DB_CONNECTION=mysql
DB_HOST=127.0.0.1
DB_PORT=3306
DB_DATABASE=dermaapp
DB_USERNAME=root
DB_PASSWORD=your_password

# Database (Option B: SQLite - simpler for development)
# DB_CONNECTION=sqlite
# (Create database/database.sqlite file)

# Sanctum (for API authentication)
SANCTUM_STATEFUL_DOMAINS=localhost,127.0.0.1,localhost:5173

# Session
SESSION_DRIVER=database
SESSION_DOMAIN=localhost

# Queue (for background jobs)
QUEUE_CONNECTION=database

# Mail (for notifications)
MAIL_MAILER=log
# For production, configure SMTP:
# MAIL_MAILER=smtp
# MAIL_HOST=smtp.mailtrap.io
# MAIL_PORT=587
# MAIL_USERNAME=your_username
# MAIL_PASSWORD=your_password
# MAIL_FROM_ADDRESS=noreply@dermaapp.com
# MAIL_FROM_NAME="${APP_NAME}"
```

### 5. Generate Application Key

```bash
php artisan key:generate
```

### 6. Create Storage Link

```bash
php artisan storage:link
```

### 7. Run Database Migrations

```bash
# For MySQL - create the database first
mysql -u root -p -e "CREATE DATABASE dermaapp;"

# For SQLite
touch database/database.sqlite

# Run migrations
php artisan migrate
```

### 8. Seed the Database

```bash
php artisan db:seed
```

This will create:
- Roles & Permissions (via Spatie)
- Super Admin user

**Default Super Admin Credentials:**
- Email: `admin@dermaapp.com`
- Password: `Admin@123`

### 9. Start the Backend Server

```bash
php artisan serve
```

The API will be available at: `http://127.0.0.1:8000`

### 10. (Optional) Start Queue Worker

For background jobs (notifications, etc.):

```bash
php artisan queue:work
```

---

## Web Setup (Vue.js)

### 1. Navigate to Web Directory

```bash
cd web
```

### 2. Install Node Dependencies

```bash
npm install
```

### 3. Create Environment File

```bash
cp .env.example .env
```

### 4. Configure Environment Variables

Edit the `.env` file:

```dotenv
# API Configuration
VITE_API_BASE_URL=http://127.0.0.1:8000/api
VITE_STORAGE_BASE_URL=http://127.0.0.1:8000/storage
```

> **Note:** Make sure the port matches your Laravel server (default: 8000)

### 5. Start Development Server

```bash
npm run dev
```

The web app will be available at: `http://localhost:5173`

---

## Running Both Simultaneously

You'll need **two terminal windows**:

**Terminal 1 - Backend:**
```bash
cd backend
php artisan serve
```

**Terminal 2 - Web:**
```bash
cd web
npm run dev
```

---

## Quick Start (TL;DR)

### Backend
```bash
cd backend
composer install
cp .env.example .env
php artisan key:generate
php artisan storage:link
touch database/database.sqlite  # If using SQLite
php artisan migrate --seed
php artisan serve
```

### Web
```bash
cd web
npm install
cp .env.example .env
npm run dev
```

---

## Common Issues & Solutions

### 1. CORS Errors

If you see CORS errors in the browser console, ensure your Laravel `.env` has:

```dotenv
SANCTUM_STATEFUL_DOMAINS=localhost,127.0.0.1,localhost:5173
SESSION_DOMAIN=localhost
```

Also check `config/cors.php` allows the frontend origin.

### 2. 401 Unauthorized

- Clear browser cookies/local storage
- Ensure you're using the correct API base URL
- Check that the user exists and is approved

### 3. Storage/Images Not Loading

```bash
cd backend
php artisan storage:link
```

Ensure `VITE_STORAGE_BASE_URL` in web `.env` points to the correct URL.

### 4. Database Connection Refused

For MySQL:
- Ensure MySQL is running
- Check credentials in `.env`
- Create the database if it doesn't exist

For SQLite:
- Ensure `database/database.sqlite` file exists
- Set `DB_CONNECTION=sqlite` in `.env`

### 5. "Class not found" Errors

```bash
cd backend
composer dump-autoload
php artisan config:clear
php artisan cache:clear
```

### 6. Vite/Node Issues

```bash
cd web
rm -rf node_modules
rm package-lock.json
npm install
```

---

## Useful Commands

### Backend (Laravel)

| Command | Description |
|---------|-------------|
| `php artisan serve` | Start development server |
| `php artisan migrate` | Run database migrations |
| `php artisan migrate:fresh --seed` | Reset database and re-seed |
| `php artisan db:seed` | Run seeders |
| `php artisan queue:work` | Process queue jobs |
| `php artisan tinker` | Interactive PHP shell |
| `php artisan route:list` | List all routes |
| `php artisan config:clear` | Clear config cache |
| `php artisan cache:clear` | Clear application cache |

### Web (Vue)

| Command | Description |
|---------|-------------|
| `npm run dev` | Start development server |
| `npm run build` | Build for production |
| `npm run preview` | Preview production build |
| `npm run format` | Format code with Prettier |

---

## Default User Accounts

After running seeders:

| Role | Email | Password |
|------|-------|----------|
| Super Admin | admin@dermaapp.com | Admin@123 |

---

## API Endpoints Base URL

- **Development:** `http://127.0.0.1:8000/api`
- **Storage:** `http://127.0.0.1:8000/storage`

---

## Tech Stack

### Backend
- **Framework:** Laravel 12
- **Authentication:** Laravel Sanctum
- **Permissions:** Spatie Laravel Permission
- **Database:** MySQL / SQLite

### Web
- **Framework:** Vue 3 (Composition API)
- **Build Tool:** Vite 7
- **Styling:** Tailwind CSS 4
- **State Management:** Pinia
- **Router:** Vue Router 4
- **HTTP Client:** Axios

---

## Need Help?