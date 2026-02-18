#!/bin/bash
# DBeaver Community Installer for Fedora
# https://dbeaver.io

set -e

echo "========================================="
echo "  Installing DBeaver Community"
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

# Install DBeaver Community via flatpak
flatpak install flathub io.dbeaver.DBeaverCommunity -y

echo ""
echo "========================================="
echo "  DBeaver Community installation completed!"
echo "========================================="
echo ""
echo "You can launch DBeaver by:"
echo "  flatpak run io.dbeaver.DBeaverCommunity"
echo ""
echo "Or find it in your application menu."
