#!/bin/bash
# OBS Studio Installer for Fedora
# https://obsproject.com - Free and open source software for video recording and live streaming

set -e

echo "========================================="
echo "  Installing OBS Studio"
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

# Install OBS Studio via flatpak
echo "Installing OBS Studio..."
flatpak install flathub com.obsproject.Studio -y

echo ""
echo "========================================="
echo "  OBS Studio installed!"
echo "========================================="
echo ""
echo "You can launch OBS Studio by:"
echo "  flatpak run com.obsproject.Studio"
echo ""
echo "Or find it in your application menu."
