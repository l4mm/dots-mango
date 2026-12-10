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
- `walls/church_snow.jpg`: wallpaper
- `.local/share/fonts/gallant12x22.ttf`: font

## Install

Copy into `$HOME` after backing up your current configs:

```sh
git clone https://github.com/l4mm/dots-mango.git
cd dots-mango
cp -a .config/. "$HOME/.config/"
cp -a .vimrc .vim "$HOME/"
mkdir -p "$HOME/.local/share/fonts" "$HOME/walls"
cp -a .local/share/fonts/gallant12x22.ttf "$HOME/.local/share/fonts/"
cp -a walls/church_snow.jpg "$HOME/walls/"
fc-cache -f
```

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
- Autostarts `waybar`, `swaybg` with `~/walls/church_snow.jpg`, and `gammastep -O 4000`.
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
