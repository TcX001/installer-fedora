#!/bin/bash
# Visual Studio Code Installer for Fedora/RHEL/CentOS
# https://code.visualstudio.com

set -e

echo "========================================="
echo "  Installing Visual Studio Code"
echo "========================================="

# Step 1: Import Microsoft GPG key and add repository
echo "Step 1: Adding Microsoft repository..."
sudo rpm --import https://packages.microsoft.com/keys/microsoft.asc

echo -e "[code]\nname=Visual Studio Code\nbaseurl=https://packages.microsoft.com/yumrepos/vscode\nenabled=1\nautorefresh=1\ntype=rpm-md\ngpgcheck=1\ngpgkey=https://packages.microsoft.com/keys/microsoft.asc" | \
    sudo tee /etc/yum.repos.d/vscode.repo > /dev/null

# Step 2: Update package cache
echo "Step 2: Updating package cache..."
sudo dnf check-update || true

# Step 3: Install VS Code
echo "Step 3: Installing Visual Studio Code..."
sudo dnf install -y code

echo ""
echo "========================================="
echo "  Visual Studio Code installed!"
echo "========================================="
echo ""
echo "Launch VS Code:"
echo "  code"
echo ""
echo "Or find it in your application menu."
echo ""
echo "To install VS Code Insiders instead, run:"
echo "  sudo dnf install code-insiders"
