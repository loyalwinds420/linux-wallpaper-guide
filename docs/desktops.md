# Desktop environments

GNOME, KDE Plasma, XFCE and similar desktops draw their own background. A wallpaper tool that draws underneath it looks like it did nothing.

The fix is to let Waypaper pick the image and have your desktop apply it.

## Set up the script (GNOME, KDE, XFCE, Cinnamon, MATE, LXQt, Budgie, COSMIC)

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
| GNOME, Budgie | `gsettings` | Sets light and dark backgrounds. Budgie 10.10 reads only the light key and draws it with swaybg. |
| KDE Plasma | `plasma-apply-wallpaperimage` | Applies to all screens. |
| XFCE | `xfconf-query` | Updates each monitor and workspace XFCE knows about. Set a wallpaper once in Desktop Settings if it finds none. |
| Cinnamon | `gsettings` | On 6.8 this puts one image on every monitor and resets the aspect to Zoom. |
| MATE | `gsettings` | Takes a plain path, not a URI. |
| LXQt | `pcmanfm-qt` | Keeps the wallpaper mode you chose. |
| COSMIC | Writes `~/.config/cosmic/` files | Sets light and dark mode and turns on the same wallpaper for every display. |

More on each desktop's own wallpaper settings: [XFCE](xfce.md), [GNOME](gnome.md), [KDE Plasma](kde.md), [Cinnamon](cinnamon.md), [MATE](mate.md), [LXQt](lxqt.md), [Budgie](budgie.md), [COSMIC](cosmic.md).

## Compositors and window managers

Skip the script. Choose a backend in Waypaper:

- Hyprland, Sway, niri, river: awww, swaybg or mpvpaper (hyprpaper on Hyprland)
- i3, bspwm, Openbox, dwm: feh or xwallpaper

## Video wallpapers on full desktops

- GNOME: [Hanabi extension](https://github.com/jeffshee/gnome-ext-hanabi)
- KDE Plasma 6: [Smart Video Wallpaper Reborn](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn). Its authors warn of crashes on some AMD GPUs, so read their README first.
- COSMIC: [Waywallen](https://github.com/waywallen/waywallen) lists COSMIC support. See [COSMIC](cosmic.md).
- XFCE, Cinnamon, MATE, LXQt, Budgie: no recommendation yet.

## By hand, without the script

```bash
# GNOME and Budgie
gsettings set org.gnome.desktop.background picture-uri 'file:///home/you/a.jpg'
gsettings set org.gnome.desktop.background picture-uri-dark 'file:///home/you/a.jpg'
# Cinnamon
gsettings set org.cinnamon.desktop.background picture-uri 'file:///home/you/a.jpg'
# MATE
gsettings set org.mate.background picture-filename '/home/you/a.jpg'
# KDE Plasma
plasma-apply-wallpaperimage ~/a.jpg
# LXQt
pcmanfm-qt --set-wallpaper="$HOME/a.jpg"
# COSMIC: see cosmic.md for the config file format
# XFCE: list the properties, then set the one for your monitor
xfconf-query -c xfce4-desktop -l | grep last-image
xfconf-query -c xfce4-desktop -p PROPERTY -s "$HOME/a.jpg"
```

## More than stills

For Wallpaper Engine content on these desktops, see [Wallpaper Engine](wallpaper-engine.md).
