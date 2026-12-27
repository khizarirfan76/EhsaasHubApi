#!/usr/bin/env bash
# Starts SQL Server and the API inside a GitHub Codespace.
set -euo pipefail
cd "$(dirname "$0")"
export PATH="$PATH:$HOME/.dotnet/tools"

if ! docker container inspect ehsaas-db >/dev/null 2>&1; then
  # First run: make random local-only secrets and save them in .env (ignored by Git).
  DB_PASS="Dev$(openssl rand -hex 12)A1"
  cat > .env <<ENV
DB_CONNECTION_STRING='Server=localhost,1433;Database=EhsaasHub;User Id=sa;Password=${DB_PASS};TrustServerCertificate=True'
SUPER_SECRET=$(openssl rand -hex 32)
JWT_ISSUER=EhsaasHub
ENV
  docker run -d --name ehsaas-db -e ACCEPT_EULA=Y -e MSSQL_PID=Express \
    -e "MSSQL_SA_PASSWORD=${DB_PASS}" -p 1433:1433 mcr.microsoft.com/mssql/server:2022-latest >/dev/null
else
  docker start ehsaas-db >/dev/null
fi

dotnet build EhsaasHub.sln
echo "Waiting for the database..."
ready=0
for _ in $(seq 1 20); do
  if dotnet ef database update --no-build >/tmp/ef.log 2>&1; then ready=1; break; fi
  sleep 5
done
if [ "$ready" -ne 1 ]; then
  echo "The database did not start. Last messages:"
  grep -viE 'password|secret' /tmp/ef.log | tail -20
  exit 1
fi

echo "Database ready. Starting the API..."
dotnet run --no-build
