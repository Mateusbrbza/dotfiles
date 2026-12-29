#!/bin/bash
# Installs the Tundra theme in Obsidian vaults and turns it on.
# Usage: ./obsidian/install.sh VAULT...
#
# Close Obsidian first: it writes its settings back when it closes. To go back,
# choose another theme in Settings > Appearance.

set -euo pipefail

src="$(dirname "$(readlink -f "$0")")/Tundra"
[ $# -gt 0 ] || { sed -n '2,6s/^# \{0,1\}//p' "$0"; exit 1; }

for vault in "$@"; do
  if [ ! -d "$vault/.obsidian" ]; then
    echo "$vault is not an Obsidian vault (it has no .obsidian folder)" >&2
    exit 1
  fi
  mkdir -p "$vault/.obsidian/themes/Tundra"
  cp "$src/manifest.json" "$src/theme.css" "$vault/.obsidian/themes/Tundra/"
  # only the theme changes; fonts and the rest stay as they are
  python3 - "$vault/.obsidian/appearance.json" <<'PY'
import json, os, sys
path = sys.argv[1]
settings = {}
if os.path.exists(path) and os.path.getsize(path):
    with open(path) as f:
        settings = json.load(f)
settings.update(theme="obsidian", cssTheme="Tundra")  # "obsidian" is the dark mode
with open(path, "w") as f:
    json.dump(settings, f, indent=2, ensure_ascii=False)
PY
  echo "Tundra is on in $vault"
done
