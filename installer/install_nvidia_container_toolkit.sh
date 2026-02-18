#!/bin/bash
# NVIDIA Container Toolkit Installer for Fedora/RHEL
# https://docs.nvidia.com/datacenter/cloud-native/container-toolkit

set -e

echo "========================================="
echo "  Installing NVIDIA Container Toolkit"
echo "========================================="

# Step 1: Install prerequisites
echo "Step 1: Installing prerequisites..."
sudo dnf install -y curl

# Step 2: Configure the production repository
echo "Step 2: Adding NVIDIA Container Toolkit repository..."
curl -s -L https://nvidia.github.io/libnvidia-container/stable/rpm/nvidia-container-toolkit.repo | \
  sudo tee /etc/yum.repos.d/nvidia-container-toolkit.repo

# Step 3: Optionally enable experimental packages
echo "Step 3: Enabling experimental packages..."
sudo dnf-config-manager --enable nvidia-container-toolkit-experimental || true

# Step 4: Install the NVIDIA Container Toolkit packages
echo "Step 4: Installing NVIDIA Container Toolkit..."
export NVIDIA_CONTAINER_TOOLKIT_VERSION=1.18.2-1

sudo dnf install -y \
    nvidia-container-toolkit-${NVIDIA_CONTAINER_TOOLKIT_VERSION} \
    nvidia-container-toolkit-base-${NVIDIA_CONTAINER_TOOLKIT_VERSION} \
    libnvidia-container-tools-${NVIDIA_CONTAINER_TOOLKIT_VERSION} \
    libnvidia-container1-${NVIDIA_CONTAINER_TOOLKIT_VERSION}

# Step 5: Generate CDI Specification file for Podman
echo "Step 5: Generating CDI specification for Podman..."
sudo mkdir -p /etc/cdi
sudo nvidia-ctk cdi generate --output=/etc/cdi/nvidia.yaml

echo ""
echo "CDI devices detected:"
nvidia-ctk cdi list

# Step 6: Configure SELinux for container device access (Fedora)
echo ""
echo "Step 6: Checking SELinux status..."
if command -v getenforce &> /dev/null; then
    SELINUX_STATUS=$(getenforce)
    echo "SELinux status: $SELINUX_STATUS"
    
    if [ "$SELINUX_STATUS" = "Enforcing" ]; then
        echo "Configuring SELinux to allow container device access..."
        sudo setsebool -P container_use_devices true
        echo "SELinux configured successfully."
    else
        echo "SELinux is not Enforcing, no action needed."
    fi
else
    echo "getenforce not found, SELinux may not be installed."
fi

echo ""
echo "========================================="
echo "  NVIDIA Container Toolkit installed!"
echo "========================================="
echo ""
echo "Verification - Test GPU in container:"
echo ""
echo "  Docker:"
echo "    sudo docker run --rm --runtime=nvidia --gpus all nvidia/cuda:12.0-base nvidia-smi"
echo ""
echo "  Podman:"
echo "    podman run --rm --device nvidia.com/gpu=all nvidia/cuda:11.0.3-base-ubuntu20.04 nvidia-smi"
echo ""
echo "Note: Make sure NVIDIA GPU drivers are installed on your host."
