#!/usr/bin/env bash
# Builds the Windows x64 executable from Linux.
#
# electron-packager shells out to rcedit (via wine) to embed the app icon and
# version metadata into the .exe. This machine only ships a combined `wine`
# binary (no separate `wine64`), and its default prefix is 32-bit-only, which
# makes rcedit's 64-bit tool fail with "Bad EXE format". The fixes below are
# both scoped to this script only (via env vars in this subshell) and don't
# touch any other wine configuration on the system:
#   1. A `wine64` shim (symlink to `wine`) in .winebuild/bin, added to PATH.
#   2. A dedicated WINEARCH=win64 prefix in .winebuild/prefix.
set -euo pipefail
cd "$(dirname "$0")"

mkdir -p .winebuild/bin
ln -sf "$(command -v wine)" .winebuild/bin/wine64

export PATH="$(pwd)/.winebuild/bin:$PATH"
export WINEPREFIX="$(pwd)/.winebuild/prefix"
export WINEARCH=win64
export WINEDEBUG=-all

if [ ! -d "$WINEPREFIX" ]; then
  echo "Initializing win64 wine prefix (first run only)..."
  wineboot --init >/dev/null 2>&1
fi

npx electron-packager . bai-ma-thuat \
  --platform=win32 --arch=x64 --out=dist --overwrite \
  --ignore="^/node_modules$" --ignore="^/dist$" --ignore="^/\.git$" --ignore="^/\.winebuild$" \
  --icon=build/icon.ico \
  --win32metadata.FileDescription="Tro Choi Bai Ma Thuat" \
  --win32metadata.ProductName="Bai Ma Thuat"

echo "Windows build complete: dist/bai-ma-thuat-win32-x64/bai-ma-thuat.exe"
