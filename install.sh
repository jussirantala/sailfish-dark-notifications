#!/bin/sh
# Install dark notification banners patch. Usage: sh install.sh [--color '#RRGGBB']
# ROOT env var overrides the target root (default /) for testing.
set -e
ROOT="${ROOT:-/}"
HERE="$(cd "$(dirname "$0")" && pwd)"
PATCH="$HERE/unified_diff.patch"
REL=usr/share/lipstick-jolla-home-qt5/notifications/NotificationPreview.qml
TARGET="${ROOT%/}/$REL"
COLOR=""

while [ $# -gt 0 ]; do
    case "$1" in
        --color)
            [ $# -ge 2 ] || { echo "--color needs a value" >&2; exit 2; }
            COLOR="$2"; shift 2 ;;
        *) echo "Usage: sh install.sh [--color '#RRGGBB']" >&2; exit 2 ;;
    esac
done

if [ -n "$COLOR" ]; then
    case "$COLOR" in
        '#'[0-9A-Fa-f][0-9A-Fa-f][0-9A-Fa-f][0-9A-Fa-f][0-9A-Fa-f][0-9A-Fa-f]) ;;
        *) echo "Invalid colour '$COLOR', expected #RRGGBB" >&2; exit 2 ;;
    esac
fi

if [ "$ROOT" = "/" ] && [ "$(id -u)" != "0" ]; then
    echo "Root required, re-running with sudo..."
    if [ -n "$COLOR" ]; then
        exec sudo sh "$0" --color "$COLOR"
    fi
    exec sudo sh "$0"
fi

[ -f "$TARGET" ] || { echo "Not found: $TARGET" >&2; exit 1; }

if patch -R -p1 -d "$ROOT" --dry-run -s < "$PATCH" >/dev/null 2>&1; then
    echo "Already patched, nothing to do."
    exit 0
fi

if ! patch -p1 -d "$ROOT" --dry-run -s < "$PATCH" >/dev/null 2>&1; then
    echo "Patch does not apply cleanly (different lipstick-jolla-home-qt5 version?)." >&2
    exit 1
fi

[ -e "$TARGET.orig" ] || cp -p "$TARGET" "$TARGET.orig"
patch -p1 -d "$ROOT" -s < "$PATCH"
rm -f "$TARGET.rej"

if [ -n "$COLOR" ]; then
    sed -i "s/#202020/$COLOR/" "$TARGET"
fi

echo "Patched $TARGET (backup: $TARGET.orig)"
echo "Now run as defaultuser (not root):  systemctl --user restart lipstick"
