#!/bin/bash
# Bruno Installer for Fedora
# https://www.usebruno.com

set -e

echo "========================================="
echo "  Installing Bruno"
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

# Install Bruno via flatpak
flatpak install flathub com.usebruno.Bruno -y

echo ""
echo "========================================="
echo "  Bruno installation completed!"
echo "========================================="
echo ""
echo "You can launch Bruno by:"
echo "  flatpak run com.usebruno.Bruno"
echo ""
echo "Or find it in your application menu."
