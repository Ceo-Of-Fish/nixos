#!/usr/bin/env fish

set -l model "llama3.2:3b"
set -l log "$HOME/ollama.log"

if test (count $argv) -eq 0
    echo "Usage: "(status filename)" \"your prompt\"" >&2
    exit 2
end

set -l prompt (string join " " -- $argv)

# Print the answer and append it to the log.
ollama run "$model" "$prompt" | tee -a "$log"
