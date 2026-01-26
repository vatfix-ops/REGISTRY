#!/usr/bin/env bash

set -euo pipefail
FILE="${1:-REGISTRY_SNAPSHOT.json}"
HASH="$(cat "$FILE" | shasum -a 256 | awk '{print $1}')"
python3 - <<PY
import json
p="$FILE"
d=json.load(open(p))
d.setdefault("integrity",{})
d["integrity"]["hash_algorithm"]="SHA-256"
d["integrity"]["content_hash"]="$HASH"
open(p,"w").write(json.dumps(d, indent=2, sort_keys=False) + "\n")
print("$HASH")
PY
