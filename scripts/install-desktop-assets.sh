#!/bin/sh
# Install desktop launchers and matching icons into a prefix or package root.
set -eu
root=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
destination="${DESTDIR:-}${PREFIX:-/usr/local}"
install -Dm644 "$root/data/icons/se.danielnylander.TMManager.svg" "$destination/share/icons/hicolor/scalable/apps/se.danielnylander.TMManager.svg"
install -Dm644 "$root/data/icons/se.danielnylander.tm-manager.svg" "$destination/share/icons/hicolor/scalable/apps/se.danielnylander.tm-manager.svg"
install -Dm644 "$root/data/icons/tm-manager.svg" "$destination/share/icons/hicolor/scalable/apps/tm-manager.svg"
install -Dm644 "$root/data/se.danielnylander.TMManager.desktop" "$destination/share/applications/se.danielnylander.TMManager.desktop"
