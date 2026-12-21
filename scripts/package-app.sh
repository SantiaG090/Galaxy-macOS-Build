#!/bin/bash
set -euo pipefail

if [[ $# -ne 2 ]]; then
    echo "Usage: bash $0 <executable> <output.app>"
    exit 1
fi

BIN="$1"
APP="$2"

if [[ "$(uname -s)" != "Darwin" || "$(uname -m)" != "arm64" ]]; then
    echo "[FAIL] Apple Silicon macOS required"
    exit 1
fi

if [[ ! -f "$BIN" || ! -x "$BIN" ]]; then
    echo "[FAIL] Executable not found"
    exit 1
fi

ARCH="$(file -b "$BIN")"

if [[ "$ARCH" != *Mach-O* || "$ARCH" != *arm64* ]]; then
    echo "[FAIL] ARM64 Mach-O executable required"
    exit 1
fi

if [[ "$APP" != *.app || -e "$APP" || -L "$APP" ]]; then
    echo "[FAIL] Invalid or existing application path"
    exit 1
fi

mkdir "$APP"
mkdir -p "$APP/Contents/MacOS"
mkdir -p "$APP/Contents/Resources"
mkdir -p "$APP/Contents/Frameworks"

cp "$BIN" "$APP/Contents/MacOS/Launcher"
chmod +x "$APP/Contents/MacOS/Launcher"

PLIST="$APP/Contents/Info.plist"
NAME="$(basename "$APP" .app)"

plutil -create xml1 "$PLIST"
plutil -insert CFBundleName -string "$NAME" "$PLIST"
plutil -insert CFBundleDisplayName -string "$NAME" "$PLIST"
plutil -insert CFBundleExecutable -string Launcher "$PLIST"
plutil -insert CFBundleIdentifier -string local.gaminglab.arm64 "$PLIST"
plutil -insert CFBundlePackageType -string APPL "$PLIST"
plutil -insert CFBundleVersion -string 1.0 "$PLIST"

plutil -lint "$PLIST"

codesign --force --sign - "$APP"
codesign --verify --deep --strict "$APP"

echo "[PASS] Application packaged successfully"
echo "Output: $APP"
