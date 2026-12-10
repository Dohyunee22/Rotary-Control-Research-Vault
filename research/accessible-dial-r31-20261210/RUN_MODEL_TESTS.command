#!/usr/bin/env bash
set -euo pipefail
unset PYTHONOPTIMIZE
export PYTHONDONTWRITEBYTECODE=1
cd "$(dirname "$0")"
shasum -a 256 -c SOURCE_EXTRACT_SHA256.txt
(cd research/rotary_consensus && python3 -B -m unittest discover -s tests -v)
PYTHONPATH="$PWD/research/qintent/src" python3 -B -c 'from analyze import verify; verify()'
python3 -B research/r31/test_r31.py
printf '\nPASS independent model tests only (no C++ replay, device or network tests)\n'
