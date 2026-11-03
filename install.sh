#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "${BASH_SOURCE[0]}")"

for command in node npm just xgettext msgmerge msgfmt glib-compile-schemas; do
  if ! command -v "$command" >/dev/null 2>&1; then
    printf 'Missing dependency: %s\n' "$command" >&2
    exit 1
  fi
done

mkdir -p "$HOME/.local/share/gnome-shell/extensions"
just install
printf 'Installed. Enable the extension with: gnome-extensions enable rounded-window-corners@fxgn\n'
