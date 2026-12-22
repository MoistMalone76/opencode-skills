#!/usr/bin/env sh
# Install or update the opencode-skills in an OpenCode config directory.
#
# Usage:
#   ./tools/install.sh                  first install (existing files skipped)
#   ./tools/install.sh --update         replace files that differ
#   ./tools/install.sh --dest DIR       choose another config directory
set -eu

repo=$(cd "$(dirname "$0")/.." && pwd)
dest="$HOME/.config/opencode"
update=0

while [ $# -gt 0 ]; do
    case "$1" in
        --update|-u) update=1 ;;
        --dest|-d) shift; dest=${1:?--dest needs a value} ;;
        --help|-h) echo "usage: $0 [--update] [--dest DIR]"; exit 0 ;;
        *) echo "unknown option: $1" >&2; exit 2 ;;
    esac
    shift
done

installed=0
replaced=0
skipped=0

install_item() {
    src=$1
    target=$2
    if [ -f "$target" ]; then
        if cmp -s "$src" "$target"; then
            echo "ok    $target"
        elif [ "$update" -eq 0 ]; then
            echo "skip  $target (differs - use --update to replace)"
        else
            cp "$src" "$target"
            echo "update $target"
            replaced=$((replaced + 1))
            return
        fi
        skipped=$((skipped + 1))
        return
    fi
    mkdir -p "$(dirname "$target")"
    cp "$src" "$target"
    echo "add   $target"
    installed=$((installed + 1))
}

for skill in "$repo"/*/; do
    [ -f "$skill/SKILL.md" ] || continue
    name=$(basename "$skill")
    for rel in $(cd "$skill" && find . -type f); do
        rel=${rel#./}
        install_item "$skill/$rel" "$dest/skills/$name/$rel"
    done
done

for cmd in "$repo"/commands/*.md; do
    [ -f "$cmd" ] || continue
    install_item "$cmd" "$dest/commands/$(basename "$cmd")"
done

echo ""
echo "installed $installed, updated $replaced, skipped $skipped -> $dest"
echo "OpenCode reloads skills automatically; use /reload to force it."
