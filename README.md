# dots-mango

My personal **MangoWM** (Wayland) desktop configuration, with a muted
"sailboat" palette built around a single wallpaper.

## What's inside

| Path | Description |
| --- | --- |
| `.config/mango/config.conf` | MangoWM settings: layouts, gaps, animations, keybindings, autostart |
| `.config/waybar/` | Waybar bar (`config.jsonc`) and pixel-art style (`style.css`) |
| `.config/foot/foot.ini` | Foot terminal, `gallant12x22` font, matching colors |
| `.config/rofi/` | Rofi launcher (`config.rasi`) and `sail.rasi` theme |
| `.vimrc` | Vim config: relative numbers, persistent undo, quality-of-life maps |
| `.vim/pack/themes/start/` | Vendored colorschemes (fogbell, moonfly, srcery, 256_noir, monochrome) |
| `walls/church_snow.jpg` | Current wallpaper used by MangoWM |
| `.local/share/fonts/gallant12x22.ttf` | Pixel font the whole rice depends on |

The layout mirrors `$HOME`, so files can be copied or symlinked straight into
place.

## Palette

| Role | Hex |
| --- | --- |
| Background | `#0b120e` |
| Foreground | `#c8ccd8` |
| Accent | `#8fb4e8` |
| Border | `#3d3a55` |
| Dim | `#4a5068` |

## Dependencies

Core desktop (Arch):

```sh
sudo pacman -S waybar foot rofi vim swaybg gammastep \
  pipewire wireplumber brightnessctl \
  grim slurp wl-clipboard pavucontrol
```

MangoWM itself is installed separately (AUR / build from source — see the
[MangoWM wiki](https://github.com/DreamMaoMao/mango/wiki/)).
Optional extras referenced by the keybindings: `yazi`.

## Install

Back up your current configs first, then copy everything into place:

```sh
git clone https://github.com/l4mm/dots-mango.git
cd dots-mango

cp -a .config/.        "$HOME/.config/"
cp -a .vimrc .vim      "$HOME/"
mkdir -p "$HOME/.local/share/fonts" "$HOME/walls"
cp -a .local/share/fonts/gallant12x22.ttf "$HOME/.local/share/fonts/"
cp -a walls/church_snow.jpg               "$HOME/walls/"

fc-cache -f
```

MangoWM expects the wallpaper at `~/walls/church_snow.jpg` (see the
`exec_once=swaybg` line in `.config/mango/config.conf`).

### Symlink alternative

If you'd rather keep the repo live:

```sh
ln -sfn "$PWD/.config/mango"  "$HOME/.config/mango"
ln -sfn "$PWD/.config/waybar" "$HOME/.config/waybar"
ln -sfn "$PWD/.config/foot"   "$HOME/.config/foot"
ln -sfn "$PWD/.config/rofi"   "$HOME/.config/rofi"
ln -sf  "$PWD/.vimrc"         "$HOME/.vimrc"
ln -sfn "$PWD/.vim"           "$HOME/.vim"
```

## Notes

- Keyboard layout is **Brazilian ABNT2** (`xkb_rules_layout=br`,
  `variant=abnt2`). Change these in `.config/mango/config.conf` if needed.
- Trackpad has tap-to-click and natural scrolling enabled.
- `gammastep -O 4000` runs at startup for a warm night-light tint.
- Autostarted apps: `waybar`, `swaybg`, `gammastep`.

## Keybindings

`MOD = Super` unless noted.

| Keys | Action |
| --- | --- |
| `Alt+Space` | App launcher (rofi drun) |
| `Alt+Return` | Foot terminal |
| `Super+E` | Foot + yazi file manager |
| `Super+R` | Reload MangoWM config |
| `Super+M` / `Alt+Q` | Quit / close window |
| `Super+Tab` | Workspace overview |
| `Alt+h/j/k/l` | Focus window |
| `Super+Shift+Arrows` | Move window |
| `Alt+Backslash` | Toggle floating |
| `Alt+F` / `Alt+Shift+F` | Fullscreen / fake fullscreen |
| `Super+1..9` | View tag |
| `Alt+1..9` | Move window to tag |
| `Super+N` | Switch layout |
| `Alt+X` / `Alt+Z` | Increase / decrease gaps |
| `Print` | Region screenshot to clipboard (`grim` + `slurp` + `wl-copy`) |
| `XF86Audio*` | Volume via `wpctl` |
| `XF86MonBrightness*` | Brightness via `brightnessctl` |
