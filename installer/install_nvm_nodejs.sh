#!/bin/bash
# NVM and Node.js Installer for Fedora
# https://github.com/nvm-sh/nvm - Node Version Manager

set -e

echo "========================================="
echo "  Installing NVM and Node.js"
echo "========================================="

# Step 1: Download and install NVM
echo "Step 1: Installing NVM..."
curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.40.3/install.sh | bash

# Load NVM
echo "Step 2: Loading NVM..."
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"

# Step 3: Ask for Node.js version
echo ""
echo "========================================="
echo "  Select Node.js version to install"
echo "========================================="
echo "  [1] Node.js 24 (Latest - Current)"
echo "  [2] Node.js 22 (LTS - Recommended)"
echo "  [3] Node.js 20 (LTS - Maintenance)"
echo ""

while true; do
    read -p "Enter your choice (1, 2, or 3): " choice
    case $choice in
        1)
            NODE_VERSION="24"
            break
            ;;
        2)
            NODE_VERSION="22"
            break
            ;;
        3)
            NODE_VERSION="20"
            break
            ;;
        *)
            echo "Invalid choice. Please enter 1, 2, or 3."
            ;;
    esac
done

echo ""
echo "Installing Node.js version $NODE_VERSION..."
nvm install $NODE_VERSION

# Set as default
nvm alias default $NODE_VERSION

echo ""
echo "========================================="
echo "  NVM and Node.js installed!"
echo "========================================="
echo ""
echo "Installed versions:"
echo "  Node.js: $(node -v)"
echo "  npm: $(npm -v)"
echo ""
echo "NVM commands:"
echo "  nvm ls              # List installed versions"
echo "  nvm ls-remote       # List available versions"
echo "  nvm install <ver>   # Install a version"
echo "  nvm use <ver>       # Switch to version"
echo "  nvm alias default   # Set default version"
echo ""
echo "Please restart your terminal or run:"
echo "  source ~/.bashrc"
