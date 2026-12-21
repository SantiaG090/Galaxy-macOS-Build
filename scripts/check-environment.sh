#!/bin/bash
set -u

FAIL=0

echo "===== NXNative Environment Check ====="

if [[ "$(uname -s)" != "Darwin" || "$(uname -m)" != "arm64" ]]; then
    echo "[FAIL] Native Apple Silicon macOS required"
    exit 1
fi

echo "[PASS] Apple Silicon ARM64"
sw_vers

for TOOL in git cmake ninja python3; do
    if command -v "$TOOL" >/dev/null 2>&1; then
        echo "[PASS] $TOOL"
        "$TOOL" --version || FAIL=1
    else
        echo "[FAIL] $TOOL not found"
        FAIL=1
    fi
done

echo "===== Xcode ====="

if xcode-select -p >/dev/null 2>&1; then
    clang --version || FAIL=1
else
    echo "[FAIL] Developer tools unavailable"
    FAIL=1
fi

echo "===== Metal Compiler ====="

if xcrun --sdk macosx metal --version 2>/dev/null; then
    echo "[PASS] Metal compiler available"
else
    echo "[FAIL] Metal compiler not detected"
    FAIL=1
fi

if [[ "$FAIL" -eq 0 ]]; then
    echo "[PASS] Basic environment checks passed"
else
    echo "[FAIL] Environment requires attention"
fi

exit "$FAIL"
