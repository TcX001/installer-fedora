#!/bin/bash
# Discord Installer for Fedora
# https://discord.com - Chat for communities and friends

set -e

echo "========================================="
echo "  Installing Discord"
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

# Install Discord via flatpak
echo "Installing Discord..."
flatpak install flathub com.discordapp.Discord -y

echo ""
echo "========================================="
echo "  Discord installed!"
echo "========================================="
echo ""
echo "You can launch Discord by:"
echo "  flatpak run com.discordapp.Discord"
echo ""
echo "Or find it in your application menu."
