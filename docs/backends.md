# Backends

| Backend | Runs on | Good for |
|---|---|---|
| awww | Wayland (layer-shell) | Images, GIFs, transitions |
| swaybg | Wayland (layer-shell) | Still images |
| hyprpaper | Hyprland | Still images |
| mpvpaper | wlroots-style Wayland | Video and GIFs. Needs `socat`. |
| gslapper | Wayland | Video and GIFs |
| feh, xwallpaper | X11 | Still images |
| wallutils | Wayland and X11 | Still images |
| linux-wallpaperengine | X11, layer-shell Wayland | Wallpaper Engine content |
| none | Anything | Runs your own `post_command` |

swww is archived. Use awww.

On Arch-based distros:

```bash
paru -S awww            # or swaybg, hyprpaper, feh
paru -S mpvpaper socat  # video
```
