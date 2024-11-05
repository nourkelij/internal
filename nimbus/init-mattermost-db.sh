#!/bin/bash
set -e
SCRIPT_DIR=$( cd -- "$( dirname -- "${BASH_SOURCE[0]}" )" &> /dev/null && pwd )

psql -v ON_ERROR_STOP=1 --username postgres --dbname postgres <<-EOSQL
        CREATE USER "$DB_USER" WITH PASSWORD '$DB_USER_PASS';
        CREATE DATABASE "$DB_NAME";
EOSQL
