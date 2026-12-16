#!/bin/sh
# Remove dark notification banners patch. ROOT env var overrides target root (default /).
set -e
ROOT="${ROOT:-/}"
HERE="$(cd "$(dirname "$0")" && pwd)"
PATCH="$HERE/unified_diff.patch"
REL=usr/share/lipstick-jolla-home-qt5/notifications/NotificationPreview.qml
TARGET="${ROOT%/}/$REL"

if [ "$ROOT" = "/" ] && [ "$(id -u)" != "0" ]; then
    echo "Root required, re-running with sudo..."
    exec sudo sh "$0"
fi

if [ -f "$TARGET.orig" ]; then
    cp -p "$TARGET.orig" "$TARGET"
    rm -f "$TARGET.orig"
    echo "Restored $TARGET from backup."
elif patch -R -p1 -d "$ROOT" --dry-run -s < "$PATCH" >/dev/null 2>&1; then
    patch -R -p1 -d "$ROOT" -s < "$PATCH"
    echo "Reverted patch on $TARGET."
else
    echo "Nothing to uninstall (no backup and patch not applied)."
    exit 0
fi
echo "Now run as defaultuser (not root):  systemctl --user restart lipstick"
