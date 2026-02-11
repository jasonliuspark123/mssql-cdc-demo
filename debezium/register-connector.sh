#!/usr/bin/env bash
set -e

# Register the Debezium SQL Server connector.
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
curl -sS -X POST \
  -H "Accept:application/json" \
  -H "Content-Type:application/json" \
  --data @"${SCRIPT_DIR}/connector.json" \
  http://localhost:8083/connectors

echo "Connector registration request sent."
