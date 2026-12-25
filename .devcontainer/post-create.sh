#!/usr/bin/env bash

set -euo pipefail # Exit on failures, including inside pipes

# 1. Install zstd (needed by the Ollama installer)
sudo rm -f /etc/apt/sources.list.d/yarn.list # avoids possible apt signature errors
sudo apt-get update
sudo apt-get install -y zstd

# 2. Install Ollama
curl -fsSL https://ollama.com/install.sh | sh

# 3. Start the Ollama server in the background
ollama serve > /tmp/ollama-setup.log 2>&1 &

# 4. Wait until the server responds (up to 60 seconds)
timeout 60 bash -c 'until curl -sf http://localhost:11434 >/dev/null; do sleep 1; done'

# 5. Pull a lightweight model
ollama pull llama3.2:1b

# 6. Install the official Python client
pip install ollama

echo "Setup complete!"