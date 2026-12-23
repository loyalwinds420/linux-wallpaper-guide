# Video wallpapers

Video costs more power than a still image. On a laptop, turn on auto-pause and check the CPU and GPU load.

## Hyprland, Sway and other wlroots compositors

[mpvpaper](https://github.com/GhostNaN/mpvpaper) by GhostNaN:

```bash
paru -S mpvpaper socat
mpvpaper -d                                              # list outputs
mpvpaper -o "no-audio loop" HDMI-A-1 ~/Videos/clip.mp4
mpvpaper -p -o "no-audio loop" ALL ~/Videos/clip.mp4     # pause when hidden
mpvpaper -s -o "no-audio loop" ALL ~/Videos/clip.mp4     # stop when hidden
mpvpaper -n 300 ALL ~/Videos/playlist.m3u                # advance every 5 minutes
```

Control a running copy through mpv's socket:

```bash
mpvpaper -f -o "input-ipc-server=/tmp/mpv-socket loop" ALL ~/Videos/clip.mp4
echo 'cycle pause' | socat - /tmp/mpv-socket
```

[gSlapper](https://github.com/Nomadcxx/gSlapper) is an alternative built on GStreamer. See [backends](backends.md).

## GNOME

[Hanabi](https://github.com/jeffshee/gnome-ext-hanabi) by Jeff Shee.

| GNOME Shell | Branch |
|---|---|
| 50 and later (Wayland) | `main` |
| 45 to 50 | `javascript` |
| 42 to 44 | `legacy`, limited |

```bash
git clone https://github.com/jeffshee/gnome-ext-hanabi.git    # add: -b javascript
cd gnome-ext-hanabi
make install
```

`main` needs `meson`, `node` and `npm`. `javascript` needs `meson`. Log out and in, then enable the extension.

- Nothing plays on Pop!_OS or similar: `sudo apt install libgtk-4-media-gstreamer`
- High CPU with proprietary NVIDIA: remove `~/.cache/gstreamer-1.0/`, then run `gst-inspect-1.0 nvcodec`
- Recovery from a TTY: `gnome-extensions disable hanabi-extension@jeffshee.github.io`

## KDE Plasma 6

[Smart Video Wallpaper Reborn](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn) by Luis Bocanegra plays one video or a slideshow, on the desktop and lock screen. It can pause for fullscreen windows or low battery, and blur behind windows.

```bash
yay -S plasma6-wallpapers-smart-video-wallpaper-reborn
```

Other distros: see the project's README. Then right-click the desktop, open the wallpaper settings and select it. Read the README's crash recovery notes if you use an AMD GPU.

## X11 window managers

People pair [mpv](https://mpv.io) with a tool called `xwinwrap`. Several old copies of xwinwrap exist. None has been tested for this guide, so it gives no command.
