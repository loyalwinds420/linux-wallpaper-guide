# Backends

A backend draws the wallpaper. Waypaper drives it.

| Backend | Session | Images | GIF | Video | Licence |
|---|---|---|---|---|---|
| [awww](https://codeberg.org/LGFae/awww) | Wayland, layer-shell | yes | animated | no | GPL-3.0 |
| [swaybg](https://github.com/swaywm/swaybg) | Wayland, layer-shell | yes | no | no | MIT |
| [hyprpaper](https://github.com/hyprwm/hyprpaper) | Hyprland | yes | no | no | BSD-3 |
| [mpvpaper](https://github.com/GhostNaN/mpvpaper) | wlroots | yes | yes | yes | GPL-3.0 |
| [gSlapper](https://github.com/Nomadcxx/gSlapper) | Wayland | yes | yes | yes | GPL-3.0 |
| [feh](https://github.com/derf/feh) | X11 | yes | no | no | MIT-style |
| [xwallpaper](https://github.com/stoeckmann/xwallpaper) | X11 | JPEG, PNG, XPM | no | no | ISC |
| [wallutils](https://github.com/xyproto/wallutils) | both | yes | varies | varies | BSD-3 |
| [linux-wallpaperengine](wallpaper-engine.md) | X11, layer-shell | Wallpaper Engine content | | | GPL-3.0 |
| `none` | any | your `post_command` | | | |

GNOME's compositor lacks layer-shell, so most Wayland backends here cannot draw on it.

## awww

```bash
paru -S awww
awww-daemon &
awww img ~/Pictures/a.jpg --transition-type center --transition-duration 2
awww query
awww kill
```

## swaybg

```bash
paru -S swaybg
swaybg -i ~/Pictures/a.jpg -m fill
```

## hyprpaper

`~/.config/hypr/hyprpaper.conf`:

```ini
ipc = on

wallpaper {
    monitor = HDMI-A-1
    path = ~/Pictures/a.jpg
    fit_mode = cover
}
```

Waypaper needs IPC on to control it.

## mpvpaper

See [video wallpapers](video.md).

## gSlapper

```bash
paru -S gslapper
gslapper -o "loop" '*' ~/Videos/clip.mp4
gslapper -o "fill" DP-1 ~/Pictures/a.jpg
```

Animated GIFs need `gst-libav`.

## feh and xwallpaper

```bash
feh --bg-fill ~/Pictures/a.jpg
xwallpaper --zoom ~/Pictures/a.jpg
```

## wallutils

```bash
setwallpaper ~/Pictures/a.jpg
lsmon          # list monitors
```

It also ships `settimed` for wallpapers that change through the day.
