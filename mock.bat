@echo off
python -c "import pymssql" >nul 2>&1
if errorlevel 1 (
  echo pymssql not found. Installing...
  pip install pymssql
)

echo Generating mock data...
python mock/generate_data.py %*
pause
