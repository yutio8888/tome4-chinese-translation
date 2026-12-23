#!/usr/bin/env bash
# Run the translation checks without reading or writing any review batch state.
set -eu
if (( $# )); then
    printf 'Usage: %s\n' "$0" >&2
    exit 2
fi
cd "$(dirname "$0")"
exec python3 -B -u - <<'PY'
import sys
import time
from lite_gates import run_subset

start = time.monotonic()
ok, results = run_subset()
for result in results:
    if result["exit_code"]:
        print(f'{result["check"]} exited {result["exit_code"]}\n{result["tail"]}', file=sys.stderr)
print(f'Quick gate {"PASS" if ok else "FAIL"} ({time.monotonic() - start:.2f} s)')
sys.exit(0 if ok else 1)
PY
