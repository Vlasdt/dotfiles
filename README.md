# dotfiles

Hyprland / Wayle / Kitty / Zathura configuration.

## Contents

| Path | Target | Description |
| --- | --- | --- |
| `hypr/` | `~/.config/hypr` | Hyprland (`hyprland.lua`), hyprpaper (`hyprpaper.conf`) |
| `wayle/` | `~/.config/wayle` | Wayle shell (bar, modules, theme, wallpaper, Tombi schemas) |
| `kitty/` | `~/.config/kitty` | Kitty terminal |
| `zathura/` | `~/.config/zathura` | Zathura PDF viewer |
| `waybar/scripts/` | `~/.config/waybar/scripts` | Helper scripts referenced by Wayle's custom modules (`powerdraw`, `colorpicker`) |

## Install

One command on a fresh system (requires `git` and `curl`):

```sh
curl -fsSL https://raw.githubusercontent.com/Vlasdt/dotfiles/main/install.sh | bash
```

It clones the repo into `~/.local/share/dotfiles`, backs up any existing configs to `*.bak.<timestamp>`, and symlinks them into `~/.config`. Re-running updates the clone and keeps links intact. To clone to a different location, set `DOTFILES_DIR=/path/to/dir`.

## Notes

- `wayle/schema.json` and `wayle/themes/schema.json` are Tombi JSON schemas shipped with Wayle (`tombi.toml`); they can be regenerated from the installed Wayle package.
- Wallpaper paths (`/home/kanta/Pictures/wallpaper/wallpaper.jpg`) and monitor names (`eDP-1`, `DP-1`) are machine-specific — adjust them for your setup.
