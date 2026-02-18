#!/bin/bash
# Master Installer Script for Fedora
# Install all or selected programs

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

clear
echo "========================================="
echo "  Fedora Master Installer"
echo "========================================="
echo ""
echo "Available programs to install:"
echo ""
echo "=== Development Tools ==="
echo "  1. Visual Studio Code        - Code editor (dnf)"
echo "  2. NVM + Node.js             - Node.js version manager (curl)"
echo "  3. Bun                       - JavaScript runtime (curl)"
echo "  4. uv                        - Python package manager (curl)"
echo "  5. Miniconda                 - Python distribution (wget)"
echo "  6. Ollama                    - AI model runner + qwen3-embedding (curl)"
echo ""
echo "=== Database & API Tools ==="
echo "  7. DBeaver                   - Database tool (flatpak)"
echo "  8. Bruno                     - API Client (flatpak)"
echo ""
echo "=== Container Tools ==="
echo "  9. Podman Desktop            - Container management (flatpak)"
echo " 10. NVIDIA Container Toolkit  - GPU support for containers (dnf)"
echo ""
echo "=== Media & Communication ==="
echo " 11. OBS Studio                - Streaming/recording (flatpak)"
echo " 12. Kdenlive                  - Video editor (flatpak)"
echo " 13. Discord                   - Chat app (flatpak)"
echo " 14. Thunderbird               - Email client (flatpak)"
echo ""
echo "=== Utilities ==="
echo " 15. Bitwarden                 - Password manager (flatpak)"
echo ""
echo "=== IDE ==="
echo " 16. Antigravity               - IDE from Google (dnf)"
echo ""
echo "=== Options ==="
echo "  A. Install ALL programs"
echo "  Q. Quit"
echo ""
echo "========================================="

# Function to run installer
run_installer() {
    local script="$1"
    local name="$2"
    echo ""
    echo "========================================="
    echo "  Installing: $name"
    echo "========================================="
    if [ -f "$SCRIPT_DIR/$script" ]; then
        bash "$SCRIPT_DIR/$script"
    else
        echo "Error: $script not found!"
        return 1
    fi
}

# Read user choice
read -p "Enter your choice (1-16, A for All, Q to Quit): " choice

case $choice in
    1)
        run_installer "install_vscode.sh" "Visual Studio Code"
        ;;
    2)
        run_installer "install_nvm_nodejs.sh" "NVM + Node.js"
        ;;
    3)
        run_installer "install_bun.sh" "Bun"
        ;;
    4)
        run_installer "install_uv.sh" "uv"
        ;;
    5)
        run_installer "install_miniconda.sh" "Miniconda"
        ;;
    6)
        run_installer "install_ollama.sh" "Ollama"
        ;;
    7)
        run_installer "install_dbeaver.sh" "DBeaver"
        ;;
    8)
        run_installer "install_bruno.sh" "Bruno"
        ;;
    9)
        run_installer "install_podman_desktop.sh" "Podman Desktop"
        ;;
    10)
        run_installer "install_nvidia_container_toolkit.sh" "NVIDIA Container Toolkit"
        ;;
    11)
        run_installer "install_obs_studio.sh" "OBS Studio"
        ;;
    12)
        run_installer "install_kdenlive.sh" "Kdenlive"
        ;;
    13)
        run_installer "install_discord.sh" "Discord"
        ;;
    14)
        run_installer "install_thunderbird.sh" "Thunderbird"
        ;;
    15)
        run_installer "install_bitwarden.sh" "Bitwarden"
        ;;
    16)
        run_installer "install_antigravity.sh" "Antigravity"
        ;;
    [Aa])
        echo ""
        echo "========================================="
        echo "  Installing ALL programs"
        echo "  This may take a while..."
        echo "========================================="
        
        run_installer "install_vscode.sh" "Visual Studio Code"
        run_installer "install_nvm_nodejs.sh" "NVM + Node.js"
        run_installer "install_bun.sh" "Bun"
        run_installer "install_uv.sh" "uv"
        run_installer "install_miniconda.sh" "Miniconda"
        run_installer "install_ollama.sh" "Ollama"
        run_installer "install_dbeaver.sh" "DBeaver"
        run_installer "install_bruno.sh" "Bruno"
        run_installer "install_podman_desktop.sh" "Podman Desktop"
        run_installer "install_nvidia_container_toolkit.sh" "NVIDIA Container Toolkit"
        run_installer "install_obs_studio.sh" "OBS Studio"
        run_installer "install_kdenlive.sh" "Kdenlive"
        run_installer "install_discord.sh" "Discord"
        run_installer "install_thunderbird.sh" "Thunderbird"
        run_installer "install_bitwarden.sh" "Bitwarden"
        run_installer "install_antigravity.sh" "Antigravity"
        
        echo ""
        echo "========================================="
        echo "  ALL programs installed!"
        echo "========================================="
        ;;
    [Qq])
        echo "Exiting..."
        exit 0
        ;;
    *)
        echo "Invalid choice. Exiting..."
        exit 1
        ;;
esac

echo ""
echo "========================================="
echo "  Installation complete!"
echo "========================================="
