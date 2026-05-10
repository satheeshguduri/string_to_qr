#!/usr/bin/env bash
set -euo pipefail

FLUTTER_VERSION="${FLUTTER_VERSION:-3.41.7}"
FLUTTER_DIR="${VERCEL_FLUTTER_DIR:-$PWD/.vercel_flutter}"

if command -v flutter >/dev/null 2>&1; then
  FLUTTER_BIN="$(command -v flutter)"
else
  if [ ! -d "$FLUTTER_DIR" ]; then
    git clone https://github.com/flutter/flutter.git \
      --depth 1 \
      --branch "$FLUTTER_VERSION" \
      "$FLUTTER_DIR"
  fi

  FLUTTER_BIN="$FLUTTER_DIR/bin/flutter"
fi

"$FLUTTER_BIN" config --enable-web
"$FLUTTER_BIN" pub get
"$FLUTTER_BIN" build web --release
