#!/usr/bin/env bash
# Reconstruct only in a temporary directory; never flash or modify the original archive.
set -euo pipefail
cd "$(dirname "$0")"
ROOT="$PWD"
ZIP="${1:-$HOME/Downloads/AccessibleDial_EndpointSync_Fix_20261210.zip}"
ZIP="$(python3 -c 'import os,sys; print(os.path.abspath(sys.argv[1]))' "$ZIP")"
shasum -a 256 -c SHA256SUMS.txt
EXPECTED="$(awk -F '\t' '$1=="fixed" {print $2}' evidence/archive_hashes.tsv)"
ACTUAL="$(shasum -a 256 "$ZIP" | awk '{print $1}')"
[ "$EXPECTED" = "$ACTUAL" ] || { echo 'STOP: unexpected input ZIP'; exit 1; }
WORK="$(mktemp -d)"
trap 'rm -rf "$WORK"' EXIT
unzip -q "$ZIP" -d "$WORK"
SRC="$WORK/AccessibleDial_EndpointSync_Fix_20261210"
KIT="$SRC/firmware/HapticKnobAutoTune/src/accessible_kit"
for FILE in dial_logic.h angle_port.h AngleReplay.hpp; do
    cmp "$ROOT/core/after/$FILE" "$KIT/$FILE"
done
cmp "$ROOT/tests/test_endpoint_sync.cpp" "$SRC/tests/test_endpoint_sync.cpp"
cmp "$ROOT/tests/RUN_ENDPOINT_SYNC_TESTS.command" "$SRC/RUN_ENDPOINT_SYNC_TESTS.command"
# Use the same dependency tree and test runner for the A/B comparison.
for FILE in dial_logic.h angle_port.h AngleReplay.hpp; do cp "$ROOT/core/before/$FILE" "$KIT/$FILE"; done
ulimit -c 0
set +e
(cd "$SRC" && bash RUN_ENDPOINT_SYNC_TESTS.command) > "$WORK/before.txt" 2>&1
STATUS=$?
set -e
if [ "$STATUS" -eq 0 ] || ! grep -Fq 'snapshot().lastClicks' "$WORK/before.txt"; then
    cat "$WORK/before.txt"
    echo 'STOP: original counterexample was not reproduced as expected'
    exit 1
fi
printf '%s\n' 'PASS: original counterexample reproduced (expected assertion failure)'
for FILE in dial_logic.h angle_port.h AngleReplay.hpp; do cp "$ROOT/core/after/$FILE" "$KIT/$FILE"; done
(cd "$SRC" && bash RUN_ENDPOINT_SYNC_TESTS.command) | tee "$WORK/after.txt"
grep -Fxq 'PASS 17 integrated endpoint/synchronization scenarios (host only)' "$WORK/after.txt"
printf '%s\n' 'PASS: A/B host reproduction complete; no device or original ZIP modified'
