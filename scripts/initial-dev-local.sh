#!/bin/bash

PG=postgresql@16
DB_USER=app_user
DB_PASSWORD=CHANGEME
DB_NAME=agile_board
TEST_DB_NAME=agile_board_test
DB_PORT=5432

brew services start $PG

python3 -m venv .venv
.venv/bin/pip install -r deploy/requirements.txt

psql postgres -c "DROP DATABASE IF EXISTS $DB_NAME;"
psql postgres -c "DROP DATABASE IF EXISTS $TEST_DB_NAME;"
psql postgres -c "CREATE USER $DB_USER WITH PASSWORD '$DB_PASSWORD';"
psql postgres -c "CREATE DATABASE $DB_NAME OWNER $DB_USER;"
psql postgres -c "CREATE DATABASE $TEST_DB_NAME OWNER $DB_USER;"

echo "DB_URL=postgresql://$DB_USER:$DB_PASSWORD@localhost:$DB_PORT/$DB_NAME" > .env
echo "TEST_DB_URL=postgresql://$DB_USER:$DB_PASSWORD@localhost:$DB_PORT/$TEST_DB_NAME" >> .env

psql "postgresql://$DB_USER:$DB_PASSWORD@localhost:$DB_PORT/$DB_NAME" -f scripts/seed.sql