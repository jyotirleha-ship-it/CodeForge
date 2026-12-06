#!/bin/bash
set -euo pipefail

# The newest pytest (9.x) fails collection on this Click release; pytest 8.x works.
python3 -m venv /app/venv
/app/venv/bin/pip install --quiet "pytest<9" -e /app/click
