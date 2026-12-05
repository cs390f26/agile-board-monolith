#!/bin/bash

PG=postgresql
PORT=8000

brew services start $PG

PYTHONPATH=src .venv/bin/flask --app "agile_board.app:create_app" run --debug --port $PORT