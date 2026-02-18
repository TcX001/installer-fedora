#!/bin/bash
# uv Installer for Fedora
# https://docs.astral.sh/uv - Extremely fast Python package and project manager

set -e

echo "========================================="
echo "  Installing uv"
echo "========================================="

# Install uv using official install script
curl -LsSf https://astral.sh/uv/install.sh | sh

echo ""
echo "========================================="
echo "  uv installation completed!"
echo "========================================="
echo ""
echo "Please restart your terminal or run:"
echo "  source ~/.bashrc"
echo ""
echo "Or add uv to your PATH manually:"
echo '  export PATH="$HOME/.local/bin:$PATH"'
echo ""
echo "Usage:"
echo "  uv --help           # Show help"
echo "  uv python install   # Install Python versions"
echo "  uv pip install      # Install packages"
echo "  uv init             # Create new project"
echo "  uv run              # Run commands"
echo "  uv sync             # Sync dependencies"
