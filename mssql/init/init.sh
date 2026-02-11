#!/usr/bin/env bash
set -e

# Wait for SQL Server to accept connections.
for i in {1..30}; do
  /opt/mssql-tools/bin/sqlcmd -S mssql -U sa -P "${SA_PASSWORD}" -Q "SELECT 1" >/dev/null 2>&1 && break
  echo "Waiting for SQL Server to be ready..."
  sleep 2
done

# Run the initialization script.
/opt/mssql-tools/bin/sqlcmd -S mssql -U sa -P "${SA_PASSWORD}" -i /init/init.sql

echo "MSSQL initialization complete."
