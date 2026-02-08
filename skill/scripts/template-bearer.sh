#!/bin/bash
# REST API wrapper using Bearer token auth
# Example: OpenAI, many modern APIs

set -euo pipefail
source /home/secretsuser/.env

# CUSTOMIZE THESE:
BASE_URL="https://api.example.com/v1"

METHOD="${1:-GET}"
ENDPOINT="${2:-}"
DATA="${3:-}"

if [ -n "$DATA" ]; then
  curl -s -X "$METHOD" \
    -H "Authorization: Bearer ${API_KEY}" \
    -H "Content-Type: application/json" \
    "${BASE_URL}/${ENDPOINT}" \
    -d "$DATA"
else
  curl -s -X "$METHOD" \
    -H "Authorization: Bearer ${API_KEY}" \
    -H "Accept: application/json" \
    "${BASE_URL}/${ENDPOINT}"
fi
