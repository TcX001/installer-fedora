#!/bin/bash
# Antigravity Installer for Fedora
# https://antigravity.ai - IDE from Google

set -e

echo "========================================="
echo "  Installing Antigravity"
echo "========================================="

# Step 1: Add the repository
echo "Step 1: Adding Antigravity repository..."
sudo tee /etc/yum.repos.d/antigravity.repo << EOL
[antigravity-rpm]
name=Antigravity RPM Repository
baseurl=https://us-central1-yum.pkg.dev/projects/antigravity-auto-updater-dev/antigravity-rpm
enabled=1
gpgcheck=0
EOL

# Step 2: Update package cache
echo "Step 2: Updating package cache..."
sudo dnf makecache

# Step 3: Install the package
echo "Step 3: Installing Antigravity..."
sudo dnf install -y antigravity

echo ""
echo "========================================="
echo "  Antigravity installation completed!"
echo "========================================="
