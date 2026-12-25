#!/usr/bin/env bash

set -e # Exit immediately if a command fails

# 1. Install Ollama
curl -fsSL https://ollama.com | sh

# 2. Start the Ollama server in the background
ollama serve &

# 3. Pull a lightweight model (wait a few seconds for the server to start first)
ollama pull llama3.2:1b

# 4. Install the official Python client
pip install ollama

echo "Setup complete!"