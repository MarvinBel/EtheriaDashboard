#!/bin/bash
set -e

# Initialize database for EtheriaDashboard project
psql -v ON_ERROR_STOP=1 --username "$POSTGRES_USER" --dbname "$POSTGRES_DB" <<-EOSQL
	CREATE USER keycloak WITH PASSWORD 'keycloak123';
	CREATE DATABASE keycloak OWNER keycloak;
	CREATE USER etheriadashboard WITH PASSWORD 'etheriadashboard123';
	CREATE DATABASE etheriadashboard OWNER etheriadashboard;
EOSQL
