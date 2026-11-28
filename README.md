# Skincon

> Formerly known as **DermaApp**. The project has since been renamed to **Skincon**.

**Skincon** is a dermatology clinic management and patient service platform. It was developed as an undergraduate capstone project for the Bachelor of Science in Information Technology program at the **National College of Science and Technology (NCST)**, Dasmariñas, Cavite.

This repository contains the latest version of Skincon, with its updated system design and functionalities.

---

## Project Overview

Skincon is a **Web-Based Integrated Management Platform for Dermatological Products and Services in Cavite**. It helps small-to-medium, independently owned dermatology clinics manage their operations and makes dermatological services easier for patients to access.

It is a **multi-tenant SaaS platform** with tiered subscription levels, so many clinics can use one system. It supports clinic owners, dermatologists, clinic staff, and patients on the web and on mobile.

---

## Core Features

- **Product and Service Catalog** – patients can browse and buy dermatological products and book clinic services online.
- **Decision Support System (DSS)** – gives clinic owners analytics and performance statistics, gives dermatologists consultation trends, and gives patients a skin assessment that points them to a suitable dermatologist.
- **Online Consultation** – secure real-time or asynchronous chat between patient and dermatologist, with digital prescriptions, medical advice, and progress monitoring.
- **Appointments and Patient Records** – schedules procedures and keeps a central clinical history.
- **Referrals** – a dermatologist can refer a patient to another dermatologist in the system, with the patient's consent.
- **Customer Relationship Management (CRM)** – clinic staff manage customer profiles, tasks, and conversations.
- **Supply Chain Management** – manual purchase orders, low-stock monitoring, and supplier order tracking.
- **Mobile Application** – patients can browse products, book appointments, and view their consultation history.

---

## Scope and Limitations

- For **small-to-medium independently owned dermatology clinics in Cavite** only. Hospital clinics and dermatologists without a clinic are not covered.
- For **dermatologists only**. General practitioners and other specialties are not supported, and referrals go to other dermatologists only.
- The **skin assessment is not a diagnosis**. The DSS does not give diagnoses or recommend products, medicines, or services. Only the dermatologist does this during the online consultation.
- **Prescribed medicines cannot be bought on the platform.** The system only records and shows the prescription.
- **Patient data is protected.** Clinical records are visible only to the patient and their dermatologist. A clinic owner who is also a dermatologist can access patient data, but other owners, admins, CRM staff, and other staff cannot.
- Patient data can be shared with another dermatologist **only through an in-system referral with the patient's consent**.
- Online consultation is for **preliminary assessments and follow-ups** only. The system supports healthcare professionals and does not replace them.
- Supply chain has **no automatic reordering**. Staff start each purchase order manually.
- Requires a **stable internet connection** for syncing between web and mobile.

---

## Tech Stack

**Backend**
- Laravel 12 (PHP)
- Laravel Sanctum (authentication)
- Spatie Laravel Permission (roles and permissions)
- MySQL / SQLite

**Web**
- Vue 3 (Composition API)
- Vite 7
- Tailwind CSS 4
- Pinia
- Vue Router 4
- Axios

**Mobile**
- [Add your mobile framework here]

**Tools:** XAMPP, Visual Studio Code, Node.js, Composer

---

## Project Structure

```
Skincon/
├── backend/          # Laravel 12 API
└── web/              # Vue 3 + Vite web dashboard
```

---

## Prerequisites

| Software | Version | Check Command |
|----------|---------|---------------|
| PHP | >= 8.2 | `php -v` |
| Composer | Latest | `composer -V` |
| Node.js | >= 20.19.0 or >= 22.12.0 | `node -v` |
| npm | Latest | `npm -v` |
| MySQL (XAMPP) | >= 8.0 (or use SQLite) | `mysql --version` |

---

## Backend Setup (Laravel)

**1. Go to the backend folder and install dependencies**

```bash
cd backend
composer install
```

**2. Create the environment file**

```bash
cp .env.example .env
```

**3. Edit the `.env` file**

```dotenv
# Application
APP_NAME=Skincon
APP_ENV=local
APP_DEBUG=true
APP_URL=http://127.0.0.1:8000

# Database (Option A: MySQL via XAMPP)
DB_CONNECTION=mysql
DB_HOST=127.0.0.1
DB_PORT=3306
DB_DATABASE=skincon
DB_USERNAME=root
DB_PASSWORD=

# Database (Option B: SQLite - simpler for development)
# DB_CONNECTION=sqlite

# Sanctum (API authentication)
SANCTUM_STATEFUL_DOMAINS=localhost,127.0.0.1,localhost:5173

# Session
SESSION_DRIVER=database
SESSION_DOMAIN=localhost

# Queue (background jobs)
QUEUE_CONNECTION=database

# Mail (notifications)
MAIL_MAILER=log
```

> For XAMPP, the default MySQL username is `root` with an empty password.

**4. Generate the app key and storage link**

```bash
php artisan key:generate
php artisan storage:link
```

**5. Create the database**

Start **Apache** and **MySQL** in the XAMPP Control Panel, then create the database:

```bash
mysql -u root -e "CREATE DATABASE skincon;"
```

(Or create a database named `skincon` in phpMyAdmin.)

If you use SQLite instead:

```bash
touch database/database.sqlite
```

**6. Run migrations and seeders**

```bash
php artisan migrate --seed
```

This creates the roles and permissions (Spatie) and the Super Admin account.

**7. Start the backend server**

```bash
php artisan serve
```

The API runs at `http://127.0.0.1:8000`.

**8. (Optional) Start the queue worker** for background jobs like notifications

```bash
php artisan queue:work
```

---

## Web Setup (Vue.js)

**1. Go to the web folder and install dependencies**

```bash
cd web
npm install
```

**2. Create the environment file**

```bash
cp .env.example .env
```

**3. Edit the `.env` file**

```dotenv
VITE_API_BASE_URL=http://127.0.0.1:8000/api
VITE_STORAGE_BASE_URL=http://127.0.0.1:8000/storage
```

> Make sure the port matches your Laravel server (default: 8000).

**4. Start the development server**

```bash
npm run dev
```

The web app runs at `http://localhost:5173`.

---

## Running Both Together

Open **two terminals** in Visual Studio Code:

**Terminal 1 – Backend**
```bash
cd backend
php artisan serve
```

**Terminal 2 – Web**
```bash
cd web
npm run dev
```

---

## Quick Start

```bash
# Backend
cd backend
composer install
cp .env.example .env
php artisan key:generate
php artisan storage:link
php artisan migrate --seed
php artisan serve

# Web (in a new terminal)
cd web
npm install
cp .env.example .env
npm run dev
```

---

## Default Account

After running the seeders:

| Role | Email | Password |
|------|-------|----------|
| Super Admin | admin@dermaapp.com | Admin@123 |

> ⚠️ For development only. Change this password before using the system in production.

---

## Useful Commands

**Backend (Laravel)**

| Command | Description |
|---------|-------------|
| `php artisan serve` | Start development server |
| `php artisan migrate` | Run database migrations |
| `php artisan migrate:fresh --seed` | Reset database and re-seed |
| `php artisan db:seed` | Run seeders |
| `php artisan queue:work` | Process queue jobs |
| `php artisan route:list` | List all routes |
| `php artisan config:clear` | Clear config cache |
| `php artisan cache:clear` | Clear application cache |

**Web (Vue)**

| Command | Description |
|---------|-------------|
| `npm run dev` | Start development server |
| `npm run build` | Build for production |
| `npm run preview` | Preview production build |
| `npm run format` | Format code with Prettier |

---

## Common Issues

**CORS errors**
Check that your backend `.env` has:
```dotenv
SANCTUM_STATEFUL_DOMAINS=localhost,127.0.0.1,localhost:5173
SESSION_DOMAIN=localhost
```
Also check that `config/cors.php` allows `http://localhost:5173`.

**401 Unauthorized**
- Clear browser cookies and local storage.
- Check the API base URL in the web `.env`.
- Make sure the user exists and is approved.

**Images not loading**
```bash
cd backend
php artisan storage:link
```
Then check that `VITE_STORAGE_BASE_URL` is correct.

**Database connection refused**
- Make sure MySQL is running in XAMPP.
- Check the database name and credentials in `.env`.
- For SQLite, make sure `database/database.sqlite` exists and `DB_CONNECTION=sqlite`.

**"Class not found" errors**
```bash
cd backend
composer dump-autoload
php artisan config:clear
php artisan cache:clear
```

**Vite or Node problems**
```bash
cd web
rm -rf node_modules package-lock.json
npm install
```

---

## Project Team

- **Ychicko Frian T. Legaspi** – Group Leader / Programmer
- **Cristal Villanueva** – Designer
- **Aleyah Laureles** – Project Manager
- **Karen Angela Carullo** – System Analyst
- **Kim Ashley Bautista** – System Analyst
 
**Adviser/s:** Gavin Josh Daguino / Kyle Orbase

**School:** National College of Science and Technology (NCST), Dasmariñas, Cavite

---

## License

This project was developed for academic purposes.
