#!/usr/bin/env bash
# One-command installer:
#   curl -fsSL https://raw.githubusercontent.com/Vlasdt/dotfiles/main/install.sh | bash
set -euo pipefail

REPO="https://github.com/Vlasdt/dotfiles.git"
SRC="${DOTFILES_DIR:-$HOME/.local/share/dotfiles}"
CONFIG="$HOME/.config"
STAMP="$(date +%Y%m%d-%H%M%S)"

command -v git >/dev/null || { echo "git is required" >&2; exit 1; }

if [ -d "$SRC/.git" ]; then
  git -C "$SRC" pull --ff-only
else
  rm -rf "$SRC"
  git clone --depth 1 "$REPO" "$SRC"
fi

link() {
  local src="$1" dst="$2"
  if [ -L "$dst" ] && [ "$(readlink "$dst")" = "$src" ]; then
    echo "ok       $dst"
    return
  fi
  if [ -e "$dst" ] || [ -L "$dst" ]; then
    local backup="${dst}.bak.${STAMP}"
    mv "$dst" "$backup"
    echo "backup   $backup"
  fi
  mkdir -p "$(dirname "$dst")"
  ln -s "$src" "$dst"
  echo "link     $dst -> $src"
}

link "$SRC/hypr"            "$CONFIG/hypr"
link "$SRC/wayle"           "$CONFIG/wayle"
link "$SRC/kitty"           "$CONFIG/kitty"
link "$SRC/zathura"         "$CONFIG/zathura"
link "$SRC/waybar/scripts/powerdraw.sh"   "$CONFIG/waybar/scripts/powerdraw.sh"
link "$SRC/waybar/scripts/colorpicker.sh" "$CONFIG/waybar/scripts/colorpicker.sh"

echo "Done. Log out and back in (or restart Hyprland) to apply."
