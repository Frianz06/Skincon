#!/bin/bash

# Load DB credentials from .env file
if [ -f /var/www/html/.env ]; then
    export DB_HOST="${DB_HOST:-$(grep '^DB_HOST=' /var/www/html/.env | cut -d'=' -f2)}"
    export DB_PORT="${DB_PORT:-$(grep '^DB_PORT=' /var/www/html/.env | cut -d'=' -f2)}"
    export DB_USERNAME="${DB_USERNAME:-$(grep '^DB_USERNAME=' /var/www/html/.env | cut -d'=' -f2)}"
    export DB_PASSWORD="${DB_PASSWORD:-$(grep '^DB_PASSWORD=' /var/www/html/.env | cut -d'=' -f2)}"
fi

DB_PORT="${DB_PORT:-3306}"

# Wait for database to be ready
echo "Waiting for database at $DB_HOST:$DB_PORT..."
until php -r "try { new PDO('mysql:host='.getenv('DB_HOST').';port='.getenv('DB_PORT'), getenv('DB_USERNAME'), getenv('DB_PASSWORD')); echo 'ok'; } catch(Exception \$e) { echo \$e->getMessage().PHP_EOL; exit(1); }" 2>&1; do
    sleep 2
done
echo "Database is ready!"

# Ensure storage directories exist with correct permissions
mkdir -p /var/www/html/storage/app/public/{logos,clinic-logos,products,services,credentials,consultations,profiles}
mkdir -p /var/www/html/storage/framework/{sessions,views,cache/data}
mkdir -p /var/www/html/storage/logs
chown -R www-data:www-data /var/www/html/storage /var/www/html/bootstrap/cache
chmod -R 775 /var/www/html/storage /var/www/html/bootstrap/cache

# Create storage symlink
php artisan storage:link 2>/dev/null || true

# Only run migrations/seeding on first boot or if FORCE_SEED is set
if [ ! -f /var/www/html/storage/.seeded ] || [ "$FORCE_SEED" = "true" ]; then
    echo "Running fresh migrations..."
    php artisan migrate:fresh --force

    echo "Running all seeders..."
    SEEDERS=(
        RolePermissionSeeder
        SuperAdminSeeder
        ComprehensiveDataSeeder
        HrLeaveTypeSeeder
        HrDepartmentSeeder
        HrSalaryComponentSeeder
        PlatformSettingsSeeder
        PhGovernmentDeductionsSeeder
        DssSkinConditionsSeeder
        DermatologistProfileSeeder
        HrPayrollSeeder
        MultiRoleUserSeeder
        RealisticSampleDataSeeder
    )

    FAILED=0
    for SEEDER in "${SEEDERS[@]}"; do
        echo "  Seeding: $SEEDER..."
        if php artisan db:seed --class="$SEEDER" --force; then
            echo "  OK: $SEEDER"
        else
            echo "  FAILED: $SEEDER (continuing...)"
            FAILED=$((FAILED + 1))
        fi
    done

    touch /var/www/html/storage/.seeded

    if [ $FAILED -gt 0 ]; then
        echo "WARNING: $FAILED seeder(s) failed. Check logs above."
    else
        echo "All seeders completed successfully!"
    fi
else
    echo "Already seeded. Running migrations only..."
    php artisan migrate --force
fi

# Cache config for production
php artisan config:cache
php artisan route:cache
php artisan view:cache

echo "Laravel setup complete. Starting $@"
exec "$@"
