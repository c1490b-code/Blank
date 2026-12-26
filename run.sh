#!/data/data/com.termux/files/usr/bin/bash

cd "$(dirname "$0")" || exit 1

HOST="127.0.0.1"
PORT="8796"

echo "[gitmux] Starting PlayStation Digital Twin..."

if curl -fsS "http://$HOST:$PORT/" >/dev/null 2>&1; then
    echo "[gitmux] Digital Twin already running."
    echo "[gitmux] http://$HOST:$PORT"
    exit 0
fi

echo "[gitmux] Starting server..."
exec python DIGITAL-TWIN/server.py
