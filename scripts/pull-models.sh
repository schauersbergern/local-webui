#!/bin/sh
set -eu

if [ -z "${OLLAMA_MODELS:-}" ]; then
  echo "No models configured in OLLAMA_MODELS. Skipping."
  exit 0
fi

echo "Waiting for Ollama API..."
until ollama list >/dev/null 2>&1; do
  sleep 2
done

for model in $OLLAMA_MODELS; do
  echo "Pulling model: $model"
  ollama pull "$model"
done

echo "Model pull finished."
