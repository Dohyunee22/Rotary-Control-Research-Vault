#!/usr/bin/env bash
# Host-only regression: synthetic encoder samples and virtual BLE sessions.
set -euo pipefail
cd "$(dirname "$0")"
out=$(mktemp -d)
trap 'rm -rf "$out"' EXIT
fw=firmware/HapticKnobAutoTune
"${CXX:-c++}" -std=c++17 -O2 -Itests/stubs -I"$fw" tests/test_endpoint_sync.cpp "$fw/AccessibleApp.cpp" -o "$out/endpoint"
for level in 0 100; do
  for step in 1 10 25; do
    for reverse in 0 1; do
      "$out/endpoint" limit "$level" "$step" "$reverse"
    done
  done
done
for case in pending ack rebase still reconnect; do "$out/endpoint" "$case"; done
printf '%s\n' 'PASS 17 integrated endpoint/synchronization scenarios (host only)'
