#!/bin/bash
set -e
SCRIPT_DIR=$( cd -- "$( dirname -- "${BASH_SOURCE[0]}" )" &> /dev/null && pwd )

psql -v ON_ERROR_STOP=1 --username postgres --dbname postgres <<-EOSQL
        CREATE USER "$MM_DB_USER" WITH PASSWORD '$MM_DB_USER_PASS';
        CREATE DATABASE "$MM_DB_NAME";
EOSQL
