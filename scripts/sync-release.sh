#!/bin/sh
# Forwards to the monorepo release script. Run this from spicetify-custom-apps.
set -eu
SCRIPT_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
PACKAGE_ROOT=$(CDPATH= cd -- "$SCRIPT_DIR/.." && pwd)
SHARED=$(CDPATH= cd -- "$PACKAGE_ROOT/../.." && pwd)/scripts/sync-release.sh
if [ ! -f "$SHARED" ]; then
  echo "Release from the spicetify-custom-apps monorepo. Shared script not found: $SHARED" >&2
  exit 1
fi
exec sh "$SHARED" --package "$PACKAGE_ROOT" "$@"
