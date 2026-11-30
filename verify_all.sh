#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

if [ -z "${PYTHON:-}" ]; then
  if [ -x /opt/homebrew/bin/python3 ]; then
    PYTHON=/opt/homebrew/bin/python3
  else
    PYTHON=python3
  fi
fi

echo "Using Python: $("$PYTHON" --version) ($PYTHON -I -S)"
echo ""

echo "=== [01] Borsuk d=4 five-ball covering ==="
(cd "$ROOT_DIR/01-borsuk-d4-five-balls" && "$PYTHON" -I -S verify_borsuk.py)
echo ""

echo "=== [02] AME(8,4) structural obstructions ==="
echo "--- verify_ame_support.py ---"
(cd "$ROOT_DIR/02-ame-8-4-obstructions" && "$PYTHON" -I -S verify_ame_support.py)
echo "--- verify_ame_graph.py ---"
(cd "$ROOT_DIR/02-ame-8-4-obstructions" && "$PYTHON" -I -S verify_ame_graph.py)
echo "--- verify_ame_logical.py ---"
(cd "$ROOT_DIR/02-ame-8-4-obstructions" && "$PYTHON" -I -S verify_ame_logical.py)
echo ""

echo "=== [03] C^10 MUB unextendible four-ray quartet ==="
echo "--- verify_mub10.py (primary certificate) ---"
(cd "$ROOT_DIR/03-mub10-unextendible-quartet" && "$PYTHON" -I -S verify_mub10.py)
echo "--- verify_mub10.py --mutate (negative control; expected exit 1) ---"
set +e
(cd "$ROOT_DIR/03-mub10-unextendible-quartet" && "$PYTHON" -I -S verify_mub10.py --mutate)
MUTATE_RC=$?
set -e
if [ "$MUTATE_RC" -ne 1 ]; then
  echo "ERROR: Expected --mutate negative control to exit with status 1, got $MUTATE_RC" >&2
  exit 1
fi
echo "Negative control exited with status 1 as expected."
echo ""

echo "=== [04] Borsuk d=5 & d=6 six- and seven-ball coverings ==="
echo "--- verify_borsuk_d5.py (primary certificate) ---"
(cd "$ROOT_DIR/04-borsuk-d5-d6-covering" && "$PYTHON" -I -S verify_borsuk_d5.py)
echo "--- verify_borsuk_d5.py --mutate (negative control; expected exit 1) ---"
set +e
(cd "$ROOT_DIR/04-borsuk-d5-d6-covering" && "$PYTHON" -I -S verify_borsuk_d5.py --mutate)
BORSUK_MUTATE_RC=$?
set -e
if [ "$BORSUK_MUTATE_RC" -ne 1 ]; then
  echo "ERROR: Expected --mutate negative control to exit with status 1, got $BORSUK_MUTATE_RC" >&2
  exit 1
fi
echo "Negative control exited with status 1 as expected."
echo ""

echo "ALL VERIFIERS PASSED."
