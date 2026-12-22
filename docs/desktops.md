# Desktop environments

GNOME, KDE Plasma, XFCE and similar desktops draw their own background. A wallpaper tool that draws underneath it looks like it did nothing.

The fix is to let Waypaper pick the image and have your desktop apply it.

## Set up the script (GNOME, KDE, XFCE, Cinnamon, MATE, LXQt, Budgie)

From the root of this repo:

```bash
mkdir -p ~/.local/bin
install -m 755 scripts/set-wallpaper.sh ~/.local/bin/
```

Run `waypaper` once, close it, then edit `~/.config/waypaper/config.ini` and change these two lines:

```ini
backend = none
post_command = ~/.local/bin/set-wallpaper.sh $wallpaper
```

This mode handles still images only. An animated GIF may show as a single frame.

## Per desktop

| Desktop | What the script runs | Notes |
|---|---|---|
| GNOME, Budgie | `gsettings` | Sets light and dark backgrounds. Budgie is the least certain. |
| KDE Plasma | `plasma-apply-wallpaperimage` | Applies to all screens. |
| XFCE | `xfconf-query` | Updates each monitor and workspace XFCE knows about. Set a wallpaper once in Desktop Settings if it finds none. |
| Cinnamon | `gsettings` | |
| MATE | `gsettings` | |
| LXQt | `pcmanfm-qt` | |
| COSMIC | Not covered | Use Settings. |

## Compositors and window managers

Skip the script. Choose a backend in Waypaper:

- Hyprland, Sway, niri, river: awww, swaybg or mpvpaper (hyprpaper on Hyprland)
- i3, bspwm, Openbox, dwm: feh or xwallpaper

## Video wallpapers on full desktops

- GNOME: [Hanabi extension](https://github.com/jeffshee/gnome-ext-hanabi)
- KDE Plasma 6: [Smart Video Wallpaper Reborn](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn). Its authors warn of crashes on some AMD GPUs, so read their README first.
- XFCE, Cinnamon, MATE, LXQt: no option we can recommend yet.
