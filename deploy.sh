#!/bin/bash
set -e

echo "=== DermaApp Deployment Script ==="

APP_DIR="/opt/derma"

# 1. Clone or pull latest code
if [ -d "$APP_DIR" ]; then
    echo ">> Pulling latest code..."
    cd "$APP_DIR"
    git pull origin main
else
    echo ">> Cloning repository..."
    git clone https://github.com/Arcris1/derma.git "$APP_DIR"
    cd "$APP_DIR"
fi

# 2. Create backend .env if not exists
if [ ! -f "$APP_DIR/backend/.env" ]; then
    echo ">> Creating backend .env..."
    cp "$APP_DIR/backend/.env.example" "$APP_DIR/backend/.env"
    echo ">> IMPORTANT: Edit $APP_DIR/backend/.env with production values!"
fi

# 3. Start with initial HTTP-only nginx config for certbot
echo ">> Using initial HTTP config for SSL provisioning..."
cp "$APP_DIR/docker/nginx/initial.conf" "$APP_DIR/docker/nginx/default.conf"

# 4. Build and start containers
echo ">> Building and starting containers..."
docker compose build --no-cache
docker compose up -d db redis
echo ">> Waiting for database to be ready..."
sleep 15

docker compose up -d

# 5. Obtain SSL certificate
echo ">> Obtaining SSL certificate..."
docker compose run --rm certbot certonly \
    --webroot \
    --webroot-path=/var/www/certbot \
    -d dermaapp.online \
    -d www.dermaapp.online \
    -d api.dermaapp.online \
    --email support@dermaapp.online \
    --agree-tos \
    --no-eff-email \
    --force-renewal || echo "SSL cert request failed - may need to retry"

# 6. Switch to SSL nginx config
if docker compose exec -T nginx test -f /etc/letsencrypt/live/dermaapp.online/fullchain.pem 2>/dev/null; then
    echo ">> Switching to SSL nginx config..."
    cp "$APP_DIR/docker/nginx/ssl.conf" "$APP_DIR/docker/nginx/default.conf" 2>/dev/null || true
    docker compose exec -T nginx nginx -s reload
    echo ">> SSL enabled!"
else
    echo ">> SSL cert not yet available. Running on HTTP only."
fi

echo ""
echo "=== Deployment Complete ==="
echo "Frontend: https://dermaapp.online"
echo "API:      https://api.dermaapp.online"
echo "Default login: admin@dermaapp.com / Admin@123"
