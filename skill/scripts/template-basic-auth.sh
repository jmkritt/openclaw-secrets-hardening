#!/bin/bash
# REST API wrapper using Basic Auth
# Example: Follow Up Boss, many other APIs

set -euo pipefail
source /home/secretsuser/.env

# CUSTOMIZE THESE:
BASE_URL="https://api.example.com/v1"
# For APIs where key is username with blank password:
# AUTH="${API_KEY}:"
# For APIs with username:password:
# AUTH="${API_USER}:${API_PASS}"
AUTH="${API_KEY}:"

METHOD="${1:-GET}"
ENDPOINT="${2:-}"
DATA="${3:-}"

if [ -n "$DATA" ]; then
  curl -s -X "$METHOD" -u "$AUTH" \
    -H "Content-Type: application/json" \
    "${BASE_URL}/${ENDPOINT}" \
    -d "$DATA"
else
  curl -s -X "$METHOD" -u "$AUTH" \
    -H "Accept: application/json" \
    "${BASE_URL}/${ENDPOINT}"
fi
