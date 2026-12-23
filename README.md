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

```sh
git clone https://github.com/Vlasdt/dotfiles.git
cd dotfiles
ln -s "$PWD/hypr" ~/.config/hypr
ln -s "$PWD/wayle" ~/.config/wayle
ln -s "$PWD/kitty" ~/.config/kitty
ln -s "$PWD/zathura" ~/.config/zathura
mkdir -p ~/.config/waybar/scripts
ln -s "$PWD/waybar/scripts/powerdraw.sh" ~/.config/waybar/scripts/powerdraw.sh
ln -s "$PWD/waybar/scripts/colorpicker.sh" ~/.config/waybar/scripts/colorpicker.sh
```

Replace any existing directories with symlinks first (`mv ~/.config/hypr ~/.config/hypr.bak`, etc.).

## Notes

- `wayle/schema.json` and `wayle/themes/schema.json` are Tombi JSON schemas shipped with Wayle (`tombi.toml`); they can be regenerated from the installed Wayle package.
- Wallpaper paths (`/home/kanta/Pictures/wallpaper/wallpaper.jpg`) and monitor names (`eDP-1`, `DP-1`) are machine-specific — adjust them for your setup.
