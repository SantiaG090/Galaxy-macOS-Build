#!/bin/bash
# Apple Silicon Gaming Lab
# Author: Santiago (SantiaG090)
# License: MIT

set -euo pipefail

if [[ $# -ne 1 ]]; then
    echo "Usage: bash scripts/verify.sh /path/to/executable"
    exit 1
fi

BIN="$1"

if [[ "$(uname -m)" != "arm64" ]]; then
    echo "[FAIL] ARM64 environment required."
    exit 1
fi

if [[ ! -f "$BIN" || ! -x "$BIN" ]]; then
    echo "[FAIL] Executable not found or not executable."
    exit 1
fi

ARCH="$(/usr/bin/file -b "$BIN")"

echo "Executable: $ARCH"

if [[ "$ARCH" != *Mach-O* || "$ARCH" != *arm64* ]]; then
    echo "[FAIL] ARM64 Mach-O executable not detected."
    exit 1
fi

echo "[PASS] Native ARM64 executable detected."

echo "===== DYNAMIC DEPENDENCIES ====="
/usr/bin/otool -L "$BIN"

echo "[PASS] Inspection completed."
