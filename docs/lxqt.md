# LXQt

In LXQt, the desktop and its wallpaper belong to PCManFM-Qt, the file manager, which also handles slideshows. Its settings are a plain text file, and `pcmanfm-qt` has command-line options for the wallpaper, so it's easy to script. Arch and CachyOS ship [pcmanfm-qt 2.5.0](https://archlinux.org/packages/extra/x86_64/pcmanfm-qt/). The commands below were run against pcmanfm-qt 1.4.1 in a virtual X11 display, and the option names, settings keys and limits were checked against the current pcmanfm-qt source code.

## Set a wallpaper in the settings window

Right-click the desktop and choose **Desktop Preferences**, or run `pcmanfm-qt --desktop-pref=bg`. On the **Background** tab:

- **Wallpaper image file:** click **Browse** to pick an image.
- **Wallpaper mode:** stretch to fill the screen, stretch to fit the screen, center, tile, or zoom to fill the screen.
- **Select background color:** the colour around the image.

## Set a wallpaper from the command line

```bash
pcmanfm-qt --set-wallpaper="$HOME/Pictures/wall.jpg" --wallpaper-mode=zoom
```

The desktop changes straight away. `--wallpaper-mode` takes these values:

| Value | Effect |
| --- | --- |
| `stretch` | Fills the screen, ignores the aspect ratio |
| `fit` | Fits the screen, keeps the aspect ratio |
| `center` | Original size, centred |
| `tile` | Tiled |
| `zoom` | Fills the screen, keeps the aspect ratio, crops the edges |
| `color` | No image, colour only |

An unknown mode isn't reported as an error, so check the spelling if nothing changes.

The settings are saved in `~/.config/pcmanfm-qt/lxqt/settings.conf`, in the `[Desktop]` section:

```ini
[Desktop]
Wallpaper=/home/you/Pictures/wall.jpg
WallpaperMode=zoom
BgColor=#000000
```

Close PCManFM-Qt's desktop before editing this file by hand, or it may write its own copy back over yours.

## With Waypaper

The guide's `set-wallpaper.sh` runs `pcmanfm-qt --set-wallpaper` with Waypaper's choice, and the mode you already chose stays. Setup: [Desktops](desktops.md).

## Slideshow and rotation

On the **Slide Show** tab of Desktop Preferences (`pcmanfm-qt --desktop-pref=slide`), tick **Enable Slide Show**, choose a **Wallpaper image folder**, set the **Interval** in hours and minutes, and tick **Randomize the slide show** for shuffle. The interval can be from 5 minutes to 24 hours and 55 minutes. The same settings sit in `settings.conf`:

```ini
[Desktop]
WallpaperDirectory=/home/you/Pictures/walls
SlideShowInterval=1800000
WallpaperRandomize=true
```

`SlideShowInterval` is in milliseconds (1800000 is 30 minutes), and 0 turns the slideshow off. Values outside the allowed range are moved to the nearest limit.

## Multiple monitors

PCManFM-Qt shows the same picture on every monitor. On X11, one desktop window covers all screens, so by default a stretched, fitted, centred or zoomed image is laid out across the whole area. Tick **Individual wallpaper for each monitor** to draw the image separately on each screen instead. Despite the name, each screen still gets the same picture, and the source code still has a note that different pictures per screen aren't supported. On Wayland the option is greyed out, because PCManFM-Qt already makes one desktop per screen there.

## Animated and video wallpapers

PCManFM-Qt draws still images only. This guide has no tested video recommendation for LXQt yet.

## Wayland and X11

LXQt runs on X11 or on a choice of Wayland compositors. The [LXQt 2.3 release notes](https://lxqt-project.org/release/2025/11/05/release-lxqt-2-3-0/) mention labwc, niri, Wayfire, KWin and Hyprland. PCManFM-Qt draws the desktop in both sessions, so the commands above work in either. If you'd rather have a layer-shell backend such as swaybg draw the wallpaper on Wayland, turn off the PCManFM-Qt desktop with `pcmanfm-qt --desktop-off` first, which also removes desktop icons. This guide hasn't tested that.

## Packages on Arch and CachyOS

| Package | Where | What it gives you |
| --- | --- | --- |
| `lxqt` (group) | extra | The full desktop |
| `pcmanfm-qt` | extra | The desktop, wallpaper and slideshow |
| `variety` | extra | Rotation and online sources, through `pcmanfm-qt --set-wallpaper` |

## Troubleshooting

- **Nothing changes:** PCManFM-Qt's desktop isn't running. Start it with `pcmanfm-qt --desktop`, and check that it is in LXQt's autostart list in Session Settings.
- **The mode didn't change:** check the spelling against the table, since a wrong value is silently ignored.
- **Your edits to `settings.conf` disappeared:** PCManFM-Qt saved over them. Use the command-line options, or quit with `pcmanfm-qt --quit` before editing.
- **The slideshow changes too slowly or too fast:** the interval is clamped to between 5 minutes and 24 hours 55 minutes.

Tested: `--set-wallpaper` and `--wallpaper-mode` ran with pcmanfm-qt 1.4.1 under a virtual X11 display, and the desktop showed the new image at once. The option names, `settings.conf` keys, slideshow limits and per-monitor behaviour were checked against the pcmanfm-qt 2.5 source code. Not tested on real hardware or in a Wayland session.
