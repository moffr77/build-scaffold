#!/bin/bash
# Build from a clean clone, with no arguments. Replace the middle of this script
# with whatever produces your artifact; keep the two ends.
set -euo pipefail
cd "$(dirname "$0")"
V=$(tr -d ' \n\r\t' < VERSION)
rm -rf dist && mkdir -p dist

# ---- your build here -------------------------------------------------------
# Everything it reads must be in the repo. A file that exists only inside a
# published artifact is not a source: it cannot be changed, only copied.
echo "version $V" > dist/app.txt
# ---------------------------------------------------------------------------

grep -q "version $V" dist/app.txt || { echo "the artifact does not carry $V" >&2; exit 1; }
sha256sum dist/app.txt | tee dist/SHA256SUMS
