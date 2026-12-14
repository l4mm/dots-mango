# dots-mango

![preview](assets/preview.png)

My MangoWM setup on Arch. Muted colors, one wallpaper, and the
`gallant12x22` pixel font used across foot, waybar and rofi.

Personal configs. Take what you want.

## Contents

- `.config/mango`: MangoWM
- `.config/waybar`: bar and style
- `.config/foot`: terminal
- `.config/rofi`: launcher
- `.vimrc`, `.vim/pack/themes`: vim and colorschemes
- `walls/field.jpg`: current wallpaper
- `walls/church_snow.jpg`: previous wallpaper
- `.local/share/fonts/gallant12x22.ttf`: font
- `install.sh`: installer

## Install

```sh
git clone https://github.com/l4mm/dots-mango.git
cd dots-mango
./install.sh
```

The script symlinks the configs into `$HOME` and moves anything it replaces to
`~/.dots-mango-backup-<timestamp>`. Use `./install.sh --copy` to copy the files
instead.

## Keybinds

| Keys | Action |
| --- | --- |
| `Alt+Space` | rofi launcher |
| `Alt+Q` | foot |
| `Alt+W` | close window |
| `Super+E` | foot + yazi |
| `Super+R` | reload MangoWM |
| `Super+Tab` | workspace overview |
| `Alt+h/j/k/l` | focus window |
| `Super+Shift+Arrows` | move window |
| `Alt+Backslash` | toggle floating |
| `Super+1..9` / `Alt+1..9` | view tag / move window to tag |
| `Print` | screenshot region to clipboard |

## Notes

- Keyboard is ABNT2 (`br` / `abnt2`). Change it in `.config/mango/config.conf`.
- Autostarts `waybar`, `swaybg` with `~/walls/field.jpg`, and `gammastep -O 4000`.
- Wayland only. No X11/dwm setup here.

## Apps

- **yazi**: file manager (`Super+E`)
- **librewolf**: browser
- **mksh**: login shell

## Packages

```sh
sudo pacman -S waybar foot rofi vim swaybg gammastep \
  pipewire wireplumber brightnessctl grim slurp wl-clipboard pavucontrol
```
