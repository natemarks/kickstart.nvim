#!/usr/bin/env bash
# Show which plugin pins differ between two lazy-lock.json files.
# Usage: scripts/lock-diff.sh [this.json] [reference.json]
#   defaults: ~/.config/nvim/lazy-lock.json  vs  <repo>/lazy-lock.json
# Exit status is 0 either way; the output is for troubleshooting.
set -euo pipefail
REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
THIS="${1:-${HOME}/.config/nvim/lazy-lock.json}"
REF="${2:-${REPO}/lazy-lock.json}"

python3 -I - "${THIS}" "${REF}" <<'PY'
import json, sys
this, ref = (json.load(open(p)) for p in sys.argv[1:3])
rows = []
for name in sorted(set(this) | set(ref)):
    a = this.get(name, {}).get("commit", "-")[:7]
    b = ref.get(name, {}).get("commit", "-")[:7]
    if a != b:
        rows.append((name, a, b))
if not rows:
    print("lazy-lock.json: no differences from the reference.")
else:
    print(f"{'plugin':<28} {'this machine':<13} reference")
    for name, a, b in rows:
        print(f"{name:<28} {a:<13} {b}")
PY
