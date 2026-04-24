#!/usr/bin/env bash
set -e

TARGET="$1"
BUILD_DIR="./cmake-build"
STANDALONE_BINARY_DIR="TremoloCoursePlugin_artefacts/Debug/Standalone"
STANDALONE_TARGET="TremoloCoursePlugin_Standalone"

cmake --preset default

if [ -n "$TARGET" ]; then
  cmake --build --preset default --target "$TARGET"
else
  cmake --build --preset default
fi

if [ "$TARGET" = "$STANDALONE_TARGET" ]; then
  APP_PATH="$(find "$BUILD_DIR/$STANDALONE_BINARY_DIR" -maxdepth 1 -type d -name "*.app")"
  open "$APP_PATH"
fi
