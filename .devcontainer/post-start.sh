#!/usr/bin/env bash
echo "post-start ran at $(date)" > /tmp/post-start.log

setsid nohup ollama serve > /tmp/ollama.log 2>&1 < /dev/null &

# Keep this script alive until the server answers (up to 60 seconds)
for i in {1..60}; do
  if curl -sf http://localhost:11434 >/dev/null; then
    echo "Ollama is up" >> /tmp/post-start.log
    exit 0
  fi
  sleep 1
done

echo "Ollama did not start" >> /tmp/post-start.log
exit 1