#!/bin/bash
# Podman Desktop Installer for Fedora
# https://podman-desktop.io

set -e

echo "========================================="
echo "  Installing Podman Desktop"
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

# Install Podman Desktop via flatpak
echo "Installing Podman Desktop..."
flatpak install flathub io.podman_desktop.PodmanDesktop -y

echo ""
echo "========================================="
echo "  Podman Desktop installed!"
echo "========================================="
echo ""
echo "You can launch Podman Desktop by:"
echo "  flatpak run io.podman_desktop.PodmanDesktop"
echo ""
echo "Or find it in your application menu."
echo ""
echo "For GPU support with Podman, also run:"
echo "  ./install_nvidia_container_toolkit.sh"
