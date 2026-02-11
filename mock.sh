#!/bin/bash
set -e

# Check if pymssql is installed
if ! python3 -c "import pymssql" &> /dev/null; then
    echo "pymssql not found. Installing..."
    pip3 install pymssql
fi

echo "Generating mock data..."
python3 mock/generate_data.py "$@"
