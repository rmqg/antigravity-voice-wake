#!/bin/sh
set -eu
SCRIPT_DIR="$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)"
DATA_DIR="$HOME/.local/share/antigravity-voice-wake"
mkdir -p "$DATA_DIR"
cd "$DATA_DIR"
VENV_PY="${VOICE_WAKE_PYTHON:-$HOME/.local/share/venvs/antigravity-voice-wake/bin/python}"
exec "$VENV_PY" -B "$SCRIPT_DIR/voice_wake.py" "$@"
