#!/bin/bash
# Bun Installer for Fedora
# https://bun.sh - Fast JavaScript runtime, bundler, test runner

set -e

echo "========================================="
echo "  Installing Bun"
echo "========================================="

# Install Bun using official install script
curl -fsSL https://bun.sh/install | bash

echo ""
echo "========================================="
echo "  Bun installation completed!"
echo "========================================="
echo ""
echo "Please restart your terminal or run:"
echo "  source ~/.bashrc"
echo ""
echo "Or add Bun to your PATH manually:"
echo '  export PATH="$HOME/.bun/bin:$PATH"'
echo ""
echo "Usage:"
echo "  bun --help        # Show help"
echo "  bun run <file>    # Run a file"
echo "  bun install       # Install dependencies"
echo "  bun dev           # Start dev server"
