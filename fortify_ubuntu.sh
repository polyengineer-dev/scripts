#!/usr/bin/env bash

set -e

echo "Updating system packages..."
apt update && apt upgrade -y

echo "Installing essential packages..."
apt install -y \
    curl \
    wget \
    git \
    unzip \
    zip \
    gnupg \
    ca-certificates \
    lsb-release \
    software-properties-common \
    ufw \
    fail2ban \
    build-essential \
    nginx

echo "Configuring firewall..."
ufw allow OpenSSH
ufw allow 'Nginx Full'
ufw --force enable

echo "Enabling fail2ban..."
systemctl enable fail2ban
systemctl start fail2ban

echo "Installing Node.js LTS..."
curl -fsSL https://deb.nodesource.com/setup_lts.x | bash -
apt install -y nodejs

echo "Installing PM2 globally..."
npm install -g pm2

echo "Enabling nginx..."
systemctl enable nginx
systemctl restart nginx

echo "Disabling password authentication..."
sed -i 's/^#PasswordAuthentication yes/PasswordAuthentication no/' /etc/ssh/sshd_config
sed -i 's/^PasswordAuthentication yes/PasswordAuthentication no/' /etc/ssh/sshd_config

echo "Restarting SSH service..."
systemctl restart ssh || systemctl restart sshd

echo ""
echo "========================================"
echo "Server setup complete."
echo "========================================"
echo ""
echo "Installed:"
echo "- Node.js"
echo "- npm"
echo "- PM2"
echo "- nginx"
echo "- fail2ban"
echo "- ufw"
echo ""
echo "Admin panel:"
echo "nginx status -> systemctl status nginx"
echo ""
echo "Next recommended steps:"
echo "1. Create nginx site config"
echo "2. Setup SSL with certbot"
echo "3. Deploy app with PM2"
echo ""
