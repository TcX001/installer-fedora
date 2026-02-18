#!/bin/bash
# Ollama Installer for Fedora
# https://ollama.com

set -e

echo "========================================="
echo "  Installing Ollama"
echo "========================================="

# Install Ollama using official install script
curl -fsSL https://ollama.com/install.sh | sh

echo ""
echo "========================================="
echo "  Pulling qwen3-embedding:0.6B model"
echo "========================================="
ollama pull qwen3-embedding:0.6B

echo ""
echo "========================================="
echo "  Ollama installation completed!"
echo "========================================="
echo ""
echo "Downloaded model:"
echo "  qwen3-embedding:0.6B"
echo ""
echo "Usage:"
echo "  ollama --help                    # Show help"
echo "  ollama pull <model>              # Pull a model"
echo "  ollama run <model>               # Run a model"
echo "  ollama embed -m qwen3-embedding  # Use embedding model"
echo ""
echo "Example:"
echo "  ollama pull llama3.2"
echo "  ollama run llama3.2"
echo ""
echo "Embedding example:"
echo '  ollama embed -m qwen3-embedding "Hello world"'
