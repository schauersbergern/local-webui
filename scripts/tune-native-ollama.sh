#!/usr/bin/env bash
set -euo pipefail

PLIST="${HOME}/Library/LaunchAgents/homebrew.mxcl.ollama.plist"

if [[ ! -f "${PLIST}" ]]; then
  echo "LaunchAgent not found: ${PLIST}"
  echo "Start Ollama once via: brew services start ollama"
  exit 1
fi

set_plist_var() {
  local key="$1"
  local value="$2"
  /usr/libexec/PlistBuddy -c "Add :EnvironmentVariables:${key} string ${value}" "${PLIST}" 2>/dev/null \
    || /usr/libexec/PlistBuddy -c "Set :EnvironmentVariables:${key} ${value}" "${PLIST}"
}

# Performance defaults tuned for low-latency interactive chat on a single Mac user.
set_plist_var "OLLAMA_FLASH_ATTENTION" "1"
set_plist_var "OLLAMA_KV_CACHE_TYPE" "q8_0"
set_plist_var "OLLAMA_KEEP_ALIVE" "-1"
set_plist_var "OLLAMA_NUM_PARALLEL" "1"
set_plist_var "OLLAMA_MAX_LOADED_MODELS" "1"
set_plist_var "OLLAMA_CONTEXT_LENGTH" "4096"

launchctl unload "${PLIST}" >/dev/null 2>&1 || true
launchctl load "${PLIST}"

echo "Applied native Ollama performance settings:"
/usr/libexec/PlistBuddy -c "Print :EnvironmentVariables" "${PLIST}"
echo
echo "Ollama is now running with tuned settings."
