#!/bin/bash
# Kdenlive Installer for Fedora
# https://kdenlive.org - Free and open source video editor

set -e

echo "========================================="
echo "  Installing Kdenlive"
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

# Install Kdenlive via flatpak
echo "Installing Kdenlive..."
flatpak install flathub org.kde.kdenlive -y

echo ""
echo "========================================="
echo "  Kdenlive installed!"
echo "========================================="
echo ""
echo "You can launch Kdenlive by:"
echo "  flatpak run org.kde.kdenlive"
echo ""
echo "Or find it in your application menu."
