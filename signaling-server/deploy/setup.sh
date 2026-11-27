#!/bin/bash
# DermaApp Signaling Server - Production Setup Script
# Run on VPS: bash /var/www/DermaApp/signaling-server/deploy/setup.sh

set -e

echo "=== DermaApp Signaling Server Setup ==="

# 1. Install Node.js if not present
if ! command -v node &> /dev/null; then
    echo "Installing Node.js 20..."
    curl -fsSL https://deb.nodesource.com/setup_20.x | sudo -E bash -
    sudo apt-get install -y nodejs
fi

echo "Node.js version: $(node -v)"

# 2. Install dependencies
cd /var/www/DermaApp/signaling-server
npm ci --only=production

# 3. Setup systemd service
echo "Setting up systemd service..."
sudo cp deploy/signaling-server.service /etc/systemd/system/dermaapp-signaling.service
sudo systemctl daemon-reload
sudo systemctl enable dermaapp-signaling
sudo systemctl restart dermaapp-signaling

echo "Service status:"
sudo systemctl status dermaapp-signaling --no-pager

# 4. Setup Nginx
echo "Setting up Nginx reverse proxy..."
sudo cp deploy/nginx-signaling.conf /etc/nginx/sites-available/signaling.dermaapp.online
sudo ln -sf /etc/nginx/sites-available/signaling.dermaapp.online /etc/nginx/sites-enabled/
sudo nginx -t && sudo systemctl reload nginx

# 5. Setup SSL with Certbot
echo ""
echo "=== MANUAL STEP REQUIRED ==="
echo "Run this to get SSL certificate:"
echo "  sudo certbot --nginx -d signaling.dermaapp.online"
echo ""
echo "Make sure DNS A record for signaling.dermaapp.online points to $(curl -s ifconfig.me)"
echo ""

# 6. Verify
echo "=== Verification ==="
echo "Health check: curl http://localhost:3001/health"
curl -s http://localhost:3001/health || echo "Server not responding yet, check logs: journalctl -u dermaapp-signaling -f"

echo ""
echo "=== Setup Complete ==="
echo "Next steps:"
echo "1. Add DNS A record: signaling.dermaapp.online -> $(curl -s ifconfig.me)"
echo "2. Run: sudo certbot --nginx -d signaling.dermaapp.online"
echo "3. Update .env LARAVEL_API_URL to your production Laravel API URL"
echo "4. Rebuild web frontend with VITE_SIGNALING_URL=https://signaling.dermaapp.online"
