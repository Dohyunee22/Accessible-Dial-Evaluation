#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
export PYTHONDONTWRITEBYTECODE=1
python3 receiver/ble_central/tests/test_central.py
for test in test_core test_concept test_handover test_blocks_web; do
  node "original_web/tests/$test.cjs"
done
printf '%s\n' 'PASS selected host/SIL tests (no physical device test)'
