#!/usr/bin/env fish
set -e
model="llama3.2:3b"
log="$HOME/ollama.log"

if [ "$#" -eq 0 ]; then
  echo "Usage: askfish \"your prompt\"" >&2
  exit 2
fi


prompt="$*"
# shellcheck disable=SC2016
fish -c 'ollama run "$argv[1]" "$argv[2]" | tee -a "$argv[3]"' \
  -- "$model" "$prompt" "$log"
