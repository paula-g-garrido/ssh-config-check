#!/usr/bin/env bash
set -euo pipefail
input=$(cat)
[[ -z "$input" ]] && exit 0
while IFS= read -r line; do
  if ! printf '%s\n' "$line" | jq -e 'type == "object" and (.host | type == "string" and length > 0)' >/dev/null; then
    echo "invalid SSH host record" >&2
    exit 1
  fi
done <<< "$input"