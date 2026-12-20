#!/usr/bin/env bash

set -euo pipefail
cd "$(dirname "$0")"

command -v stow >/dev/null || { echo "Install stow first"; exit 1; }

for pkg in bash git nvim vim; do
    stow --restow "$pkg"
done
