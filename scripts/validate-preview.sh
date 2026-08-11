#!/usr/bin/env bash
set -euo pipefail

test -f public/index.html
test -f public/app.json
test -f public/assets/app.css
test -f public/assets/app.js

python3 - <<'PY'
import json
from pathlib import Path
json.loads(Path("public/app.json").read_text())
print("preview validation passed")
PY
