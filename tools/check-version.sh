#!/bin/bash
# Guard: one version, written in VERSION and nowhere else.
# It reads the artifact, not the steps that were supposed to produce it.
set -uo pipefail
cd "$(dirname "$0")/.."
fail(){ echo "VERSION MISMATCH: $*"; exit 1; }
[ -f VERSION ] || fail "no VERSION file at the repo root"
V=$(tr -d ' \n\r\t' < VERSION)
case "$V" in [0-9]*.[0-9]*) ;; *) fail "VERSION is not x.y or x.y.z: '$V'" ;; esac
ART="${ARTIFACT:-dist/app.txt}"
[ -f "$ART" ] || fail "no artifact at $ART — run build.sh first"
grep -q "version $V" "$ART" || fail "$ART does not carry $V"
if [ "${1:-}" != "" ]; then
  T="${1#v}"
  [ "$T" = "$V" ] || fail "tag '$1' is not VERSION '$V'"
fi
echo "VERSION OK ($V)"
