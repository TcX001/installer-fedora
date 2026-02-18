#!/bin/bash
# Thunderbird Installer for Fedora
# https://www.thunderbird.net

set -e

echo "========================================="
echo "  Installing Thunderbird"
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

# Install Thunderbird via flatpak
flatpak install flathub org.mozilla.Thunderbird -y

echo ""
echo "========================================="
echo "  Thunderbird installation completed!"
echo "========================================="
echo ""
echo "You can launch Thunderbird by:"
echo "  flatpak run org.mozilla.Thunderbird"
echo ""
echo "Or find it in your application menu."
