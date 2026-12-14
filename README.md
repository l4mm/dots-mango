# dots-mango

![preview](assets/preview.png)

MangoWM setup

## Layout

- `.config/mango`, `waybar`, `foot`, `rofi`
- `.vimrc`, `.vim/pack/themes`
- `walls/` (current and previous wallpaper)
- `.local/share/fonts/gallant12x22.ttf`
- `install.sh`

## Install

```sh
git clone https://github.com/l4mm/dots-mango.git
cd dots-mango
./install.sh          # symlink
./install.sh --copy   # copy instead
```

Replaced files are moved to `~/.dots-mango-backup-<timestamp>`.

## Keybinds

| Keys | Action |
| --- | --- |
| `Alt+Space` | launcher |
| `Alt+Q` | foot |
| `Alt+W` | close |
| `Super+E` | foot + yazi |
| `Super+R` | reload mango |
| `Super+Tab` | overview |
| `Alt+hjkl` | focus |
| `Super+Shift+arrows` | move window |
| `Alt+\` | toggle float |
| `Super+1..9` / `Alt+1..9` | view / move to tag |
| `Print` | region screenshot to clipboard |

## Notes

- Keyboard layout is ABNT2 (`br`/`abnt2`), set in `.config/mango/config.conf`.
- Wayland only.

## Packages

```sh
sudo pacman -S waybar foot rofi vim swaybg gammastep \
  pipewire wireplumber brightnessctl grim slurp wl-clipboard pavucontrol
```
