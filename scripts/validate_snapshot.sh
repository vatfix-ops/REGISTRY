#!/usr/bin/env bash

set -euo pipefail
FILE="${1:-REGISTRY_SNAPSHOT.json}"
SCHEMA="schema/registry_snapshot.schema.json"
python3 - <<PY
import json, sys
from jsonschema import validate
d=json.load(open("$FILE"))
s=json.load(open("$SCHEMA"))
validate(instance=d, schema=s)
print("schema: ok")
PY
HASH="$(cat "$FILE" | python3 - <<'PY'
import json, sys
d=json.load(open("REGISTRY_SNAPSHOT.json"))
print(d["integrity"]["content_hash"])
PY
)"
REAL="$(cat "$FILE" | python3 - <<'PY'
import json, sys, hashlib
d=json.load(open("REGISTRY_SNAPSHOT.json"))
old_hash = d["integrity"]["content_hash"]
d["integrity"]["content_hash"] = None
content = json.dumps(d, indent=2, sort_keys=False) + "\n"
computed = hashlib.sha256(content.encode()).hexdigest()
if old_hash == computed:
    print("hash: ok")
    sys.exit(0)
else:
    print(f"hash: mismatch ({old_hash} != {computed})")
    sys.exit(1)
PY
)"
