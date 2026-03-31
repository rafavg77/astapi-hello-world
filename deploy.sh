#!/usr/bin/env bash
set -euo pipefail

APP_DIR=/opt/astapi-hello-world
mkdir -p "$APP_DIR"
cp app.py requirements.txt "$APP_DIR"/
python3 -m venv "$APP_DIR/.venv"
"$APP_DIR/.venv/bin/pip" install --upgrade pip
"$APP_DIR/.venv/bin/pip" install -r "$APP_DIR/requirements.txt"
cp astapi-hello-world.service /etc/systemd/system/astapi-hello-world.service
systemctl daemon-reload
systemctl enable --now astapi-hello-world.service
systemctl status --no-pager astapi-hello-world.service
