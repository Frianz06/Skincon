FROM php:8.2-fpm

RUN apt-get update && apt-get install -y \
    git curl zip unzip libpng-dev libjpeg-dev libfreetype6-dev \
    libonig-dev libxml2-dev libzip-dev default-mysql-client \
    && docker-php-ext-configure gd --with-freetype --with-jpeg \
    && docker-php-ext-install pdo pdo_mysql mbstring exif pcntl bcmath gd zip \
    && pecl install redis && docker-php-ext-enable redis \
    && apt-get clean && rm -rf /var/lib/apt/lists/*

COPY --from=composer:latest /usr/bin/composer /usr/bin/composer

WORKDIR /var/www/html

COPY backend/composer.json backend/composer.lock ./
RUN composer install --optimize-autoloader --no-scripts

COPY backend/ .

RUN composer dump-autoload --optimize \
    && php artisan package:discover --ansi || true

# Create all storage directories
RUN mkdir -p /var/www/html/storage/app/public/logos \
    && mkdir -p /var/www/html/storage/app/public/clinic-logos \
    && mkdir -p /var/www/html/storage/app/public/products \
    && mkdir -p /var/www/html/storage/app/public/services \
    && mkdir -p /var/www/html/storage/app/public/credentials \
    && mkdir -p /var/www/html/storage/app/public/consultations \
    && mkdir -p /var/www/html/storage/app/public/profiles \
    && mkdir -p /var/www/html/storage/framework/sessions \
    && mkdir -p /var/www/html/storage/framework/views \
    && mkdir -p /var/www/html/storage/framework/cache/data \
    && mkdir -p /var/www/html/storage/logs

# Set permissions
RUN chown -R www-data:www-data /var/www/html/storage /var/www/html/bootstrap/cache \
    && chmod -R 775 /var/www/html/storage /var/www/html/bootstrap/cache

COPY docker/entrypoint.sh /usr/local/bin/entrypoint.sh
RUN chmod +x /usr/local/bin/entrypoint.sh

EXPOSE 9000

ENTRYPOINT ["entrypoint.sh"]
CMD ["php-fpm"]
