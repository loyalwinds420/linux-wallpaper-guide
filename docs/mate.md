# MATE

MATE keeps the classic GNOME 2 way of doing wallpapers: one picture, set in Appearance Preferences, stored in GSettings and drawn by the Caja file manager. It still reads GNOME-style slideshow XML files. Arch and CachyOS ship [MATE 1.28.3](https://archlinux.org/packages/extra/x86_64/mate-desktop/). The `gsettings` commands below were tested against the `mate-desktop` 1.28.3 schema with a real dconf store.

## Set a wallpaper in the settings window

Open **Control Center → Appearance** and go to the **Background** tab (or run `mate-appearance-properties --show-page=background`).

- Pick a wallpaper, or click **Add...** to choose your own.
- **Style** offers Tile, Zoom, Center, Scale, Stretch and Span.
- **Colors** sets the solid colour or gradient behind the image.

## Set a wallpaper from the command line

MATE uses a plain path, not a `file://` URI:

```bash
gsettings set org.mate.background picture-filename "$HOME/Pictures/wall.jpg"
gsettings set org.mate.background picture-options 'zoom'
```

| `picture-options` | Style in Appearance |
| --- | --- |
| `wallpaper` | Tile |
| `zoom` | Zoom (the default) |
| `centered` | Center |
| `scaled` | Scale |
| `stretched` | Stretch |
| `spanned` | Span |

MATE has no `none` value, unlike GNOME, and `gsettings` refuses it. The colour behind the image comes from `primary-color`, `secondary-color` and `color-shading-type` (`solid`, `horizontal-gradient` or `vertical-gradient`). With `background-fade` on, which is the default, MATE fades from the old picture to the new one.

## With Waypaper

The guide's `set-wallpaper.sh` sets `picture-filename` to Waypaper's choice. It doesn't touch `picture-options`, so set that once with the command above. Setup: [Desktops](desktops.md).

To use an X11 backend such as feh instead, stop MATE drawing the background first:

```bash
gsettings set org.mate.background draw-background false
```

Then pick feh or xwallpaper in Waypaper. Set the key back to `true` to return to MATE's own wallpaper. This was not tested in a live session.

## Slideshow and rotation

Appearance has no slideshow switch, but MATE's background library still plays slideshow XML files, the same format as GNOME's. Write one as shown on the [GNOME page](gnome.md#slideshow-and-rotation), then point MATE at it with a plain path:

```bash
gsettings set org.mate.background picture-filename "$HOME/Pictures/walls/slideshow.xml"
```

For online sources and a timer, **[Variety](https://github.com/varietywalls/variety)**, by Peter Levi and James Lu, supports MATE. Install it with `sudo pacman -S variety`.

## Multiple monitors

MATE 1.28 shows the same picture on every monitor. For one image across all of them, make a wide picture that matches your layout and set `picture-options` to `spanned`.

Per-monitor wallpapers are on the way. The MATE 1.29 development releases, from November 2026, add an `org.mate.background.monitor` schema that gives each monitor its own settings. That code isn't in a stable release yet.

## Animated and video wallpapers

Caja draws still images only. This guide has no tested video recommendation for MATE yet.

## Wayland and X11

MATE's main session is X11. Caja 1.28's source can draw the desktop through gtk-layer-shell when it's built with Wayland support, for MATE sessions on a Wayland compositor, but this guide hasn't tested that.

## Packages on Arch and CachyOS

| Package | Where | What it gives you |
| --- | --- | --- |
| `mate` (group) | extra | The full desktop |
| `mate-desktop` | extra | The `org.mate.background` schema and background library |
| `caja` | extra | Draws the desktop and wallpaper |
| `mate-control-center` | extra | Appearance Preferences |
| `mate-backgrounds` | extra | MATE's bundled wallpapers |
| `variety` | extra | Rotation and online sources |

## Troubleshooting

- **Nothing happens:** check you gave a plain path, not `file://`, and that the file exists.
- **The desktop is plain colour:** `draw-background` may be `false`, or Caja isn't running. Check with `gsettings get org.mate.background draw-background`.
- **`The provided value is outside of the valid range`:** you used a value MATE doesn't have, such as `none`. Use one from the table.
- **The slideshow shows nothing:** check every path in the XML, and run `xmllint --noout slideshow.xml`.

Tested: the `gsettings` commands, including the refused `none`, ran against the `mate-desktop` 1.28.3 schema with a real dconf store. Slideshow XML support and Caja's layer-shell code were checked in the 1.28 source code, and the Appearance labels in `mate-control-center` 1.28.2. Not run in a live MATE session.
