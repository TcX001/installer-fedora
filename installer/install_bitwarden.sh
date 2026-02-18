#!/bin/bash
# Bitwarden Installer for Fedora
# https://bitwarden.com

set -e

echo "========================================="
echo "  Installing Bitwarden"
echo "========================================="

# Check if flatpak is installed
if ! command -v flatpak &> /dev/null; then
    echo "Flatpak is not installed. Installing flatpak..."
    sudo dnf install -y flatpak
fi

# Add flathub repository if not exists
if ! flatpak remotes | grep -q flathub; then
    echo "Adding Flathub repository..."
    sudo flatpak remote-add --if-not-exists flathub https://flathub.org/repo/flathub.flatpakrepo
fi

# Install Bitwarden via flatpak
flatpak install flathub com.bitwarden.desktop -y

echo ""
echo "========================================="
echo "  Bitwarden installation completed!"
echo "========================================="
echo ""
echo "You can launch Bitwarden by:"
echo "  flatpak run com.bitwarden.desktop"
echo ""
echo "Or find it in your application menu."
