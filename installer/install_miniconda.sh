#!/bin/bash
# Miniconda Installer for Fedora
# https://docs.conda.io - Minimal installer for conda

set -e

echo "========================================="
echo "  Installing Miniconda"
echo "========================================="

# Download Miniconda
INSTALLER="Miniconda3-latest-Linux-x86_64.sh"
DOWNLOAD_URL="https://repo.anaconda.com/miniconda/${INSTALLER}"

echo "Step 1: Downloading Miniconda..."
if command -v wget &> /dev/null; then
    wget "$DOWNLOAD_URL" -O "$HOME/$INSTALLER"
elif command -v curl &> /dev/null; then
    curl -L -o "$HOME/$INSTALLER" "$DOWNLOAD_URL"
else
    echo "Error: wget or curl is required. Installing wget..."
    sudo dnf install -y wget
    wget "$DOWNLOAD_URL" -O "$HOME/$INSTALLER"
fi

# Install Miniconda
echo ""
echo "Step 2: Installing Miniconda..."
bash "$HOME/$INSTALLER" -b -p "$HOME/miniconda3"

# Initialize conda for bash
echo "Step 3: Initializing conda..."
"$HOME/miniconda3/bin/conda" init bash

# Source bashrc to apply changes
echo "Step 4: Applying changes..."
source ~/.bashrc

# Cleanup installer
echo "Step 5: Cleaning up..."
rm -f "$HOME/$INSTALLER"

echo ""
echo "========================================="
echo "  Miniconda installed successfully!"
echo "========================================="
echo ""
echo "Installation location: $HOME/miniconda3"
echo ""
echo "Conda commands:"
echo "  conda --version          # Check version"
echo "  conda update conda       # Update conda"
echo "  conda create -n <env>    # Create environment"
echo "  conda activate <env>     # Activate environment"
echo "  conda deactivate         # Deactivate environment"
echo "  conda env list           # List environments"
echo ""
echo "Please restart your terminal or run:"
echo "  source ~/.bashrc"
