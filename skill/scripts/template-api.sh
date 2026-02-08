#!/bin/bash
# Generic REST API wrapper script
# Customize BASE_URL and AUTH_HEADER for your API

set -euo pipefail
source /home/secretsuser/.env

# CUSTOMIZE THESE:
BASE_URL="https://api.example.com/v1"
AUTH_HEADER="Authorization: Bearer ${API_KEY}"

METHOD="${1:-GET}"
ENDPOINT="${2:-}"
DATA="${3:-}"

if [ -n "$DATA" ]; then
  curl -s -X "$METHOD" \
    -H "$AUTH_HEADER" \
    -H "Content-Type: application/json" \
    "${BASE_URL}/${ENDPOINT}" \
    -d "$DATA"
else
  curl -s -X "$METHOD" \
    -H "$AUTH_HEADER" \
    -H "Accept: application/json" \
    "${BASE_URL}/${ENDPOINT}"
fi
