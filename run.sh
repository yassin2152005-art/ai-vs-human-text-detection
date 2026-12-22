#!/usr/bin/env bash
# One command: install, download the models, start the API and open the front end.
set -e
cd "$(dirname "$0")"
PY=${PYTHON:-python3}
"$PY" -c 'import sys; sys.exit(sys.version_info < (3, 10))' || { echo "Python 3.10 or newer is needed."; exit 1; }
[ -d .venv ] || "$PY" -m venv .venv
.venv/bin/python -m pip install -q -r api/requirements.txt
.venv/bin/python api/download_models.py || echo "Some models are missing; starting with the ones that are ready."
.venv/bin/python api/app.py
