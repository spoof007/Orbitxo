#!/bin/sh
set -eu
cd "$(dirname "$0")"
if [ "$(id -u)" = 0 ]; then echo "Start Orbit as your normal desktop user."; exit 1; fi
if [ ! -x .venv-linux/bin/python ]; then
    python3 -m venv .venv-linux || { echo "Install python3-venv, then try again."; exit 1; }
fi
if [ ! -f .venv-linux/orbit-requirements ] || ! cmp -s requirements.txt .venv-linux/orbit-requirements; then
    .venv-linux/bin/python -m pip install -r requirements.txt
    cp requirements.txt .venv-linux/orbit-requirements
fi
exec .venv-linux/bin/python main.py
