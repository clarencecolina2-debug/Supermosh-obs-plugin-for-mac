#!/bin/bash
# Builds supermosh.plugin and installs it into OBS.
cd "$(dirname "$0")" || exit 1
pause() { read -r -p "Press Return to close..."; }
fail() { echo; echo "FAILED: $1"; pause; exit 1; }
export PATH="$PATH:/opt/homebrew/bin:/usr/local/bin:/Applications/CMake.app/Contents/bin"

xcodebuild -version >/dev/null 2>&1 || fail "Install Xcode from the App Store, open it once, then run: sudo xcode-select -s /Applications/Xcode.app"
command -v cmake >/dev/null || fail "Install CMake from https://cmake.org/download (put CMake.app in Applications)"

cmake --preset macos -DCMAKE_COMPILE_WARNING_AS_ERROR=OFF || fail "configure step"
cmake --build --preset macos || fail "build step"

OUT="build_macos/RelWithDebInfo/supermosh.plugin"
[ -d "$OUT" ] || fail "supermosh.plugin was not produced"
mkdir -p dist && rm -rf dist/supermosh.plugin && cp -R "$OUT" dist/

DEST="$HOME/Library/Application Support/obs-studio/plugins"
mkdir -p "$DEST" && rm -rf "$DEST/supermosh.plugin" && cp -R "$OUT" "$DEST/" || fail "install step"

echo; echo "Done. Copy saved in dist/ and installed to OBS. Restart OBS."
pause
