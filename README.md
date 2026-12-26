# \# Running Ollama in GitHub Codespaces

# This repo includes Ollama integration for running local AI models



The DevContainer includes Ollama integration for running local AI models. Ollama runs as a Docker service alongside your Python development environment.

Plan to use this repo for Python development with Ollama AI models from codespace devrunners.



Check where is Ollama running

> which ollama



to start Ollama server manually : 

> setsid nohup ollama serve > /tmp/ollama.log 2>\&1 < /dev/null \&



to kill Ollama server : 

> pkill -f "ollama serve" 

