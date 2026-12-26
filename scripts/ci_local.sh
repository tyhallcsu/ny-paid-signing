#!/usr/bin/env bash
# Local gate: runs the repo's offline tests (tests/test_worker.py). No CI exists.
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")/.."

VENV="${TMPDIR:-.tmp}/ny-paid-signing-venv"
VENV="${VENV%/}"
mkdir -p "$(dirname "$VENV")"
python3 -m venv "$VENV"
PY="$VENV/bin/python"

"$PY" -m pip install -q --disable-pip-version-check pytest
# The tests are offline and stub dotenv, so app requirements are optional.
# Some (PyDunk) come from GitHub and need network: skip rather than fail.
if ! "$PY" -m pip install -q --disable-pip-version-check -r requirements.txt; then
  echo "SKIP: pip install -r requirements.txt failed (network/git needed); tests are offline"
fi

"$PY" -m pytest -q tests
echo "ci_local: OK"
