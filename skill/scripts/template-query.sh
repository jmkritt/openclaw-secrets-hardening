#!/bin/bash
# Template script for secure API queries (read-only)
# Copy this to /home/secretsuser/scripts/ and customize
set -euo pipefail

# Load secrets (agent cannot see this file)
source /home/secretsuser/.env

# Validate input
if [ -z "${1:-}" ]; then
    echo "❌ Error: No query provided"
    echo "Usage: $0 <query>"
    exit 1
fi

QUERY="$1"

# Make your API call here
# Replace this example with your actual API:

# RESPONSE=$(curl -s -G "https://api.yourservice.com/search" \
#     -H "Authorization: Bearer ${YOUR_API_KEY}" \
#     --data-urlencode "q=${QUERY}" \
#     2>&1)

# For testing, simulate response:
RESPONSE='{"results": [{"id": 1, "name": "Example Result"}]}'

# IMPORTANT: Sanitize output
# Remove any fields that might contain secrets
# Only output what the agent needs

# Example: Extract just the results
echo "$RESPONSE" | grep -o '"name":"[^"]*"' | sed 's/"name":"//g' | sed 's/"//g'

# Or for JSON output:
# echo "$RESPONSE" | jq '.results[] | {id, name}'
