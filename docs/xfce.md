# XFCE

Xfce's desktop manager, xfdesktop, already handles slideshows, per-monitor and per-workspace wallpapers, and it keeps every setting in Xfconf, so you can script all of it with `xfconf-query`. The commands here were run against xfdesktop 4.18 in a test session; Arch and CachyOS ship [xfdesktop 4.20.2](https://archlinux.org/packages/extra/x86_64/xfdesktop/), which uses the same property names.

## Set a wallpaper in the settings window

Open **Settings → Desktop** (or run `xfdesktop-settings`) and go to the **Background** tab. The [official xfdesktop preferences page](https://docs.xfce.org/xfce/xfdesktop/preferences) describes each option:

- **Folder:** where the thumbnails come from. Pick **Other…** to browse to your own wallpaper folder.
- **Style:** None, Centered, Tiled, Stretched, Scaled (fits and keeps the aspect ratio, may leave borders) or Zoomed (fills the screen and crops).
- **Color:** a solid colour, a horizontal or vertical gradient, or transparent, drawn behind the image.
- **Apply to all workspaces:** untick it to give each workspace its own wallpaper. The change then applies to the workspace the settings window is on.

## Set a wallpaper from the command line

Each wallpaper lives in a property with this shape:

```
/backdrop/screen0/monitor<CONNECTOR>/workspace<N>/last-image
```

`<CONNECTOR>` is the output's connector name, such as `eDP-1` or `HDMI-A-1`, and workspaces count from 0. The easiest way to find your exact paths is to list what xfdesktop has already saved:

```bash
xfconf-query -c xfce4-desktop -l | grep last-image
```

If the list is empty, open the Background tab once and pick any wallpaper, and xfdesktop will create the properties. On X11, `xrandr --listmonitors` also shows the connector names.

Set one monitor and workspace:

```bash
xfconf-query -c xfce4-desktop \
  -p /backdrop/screen0/monitoreDP-1/workspace0/last-image \
  -s "$HOME/Pictures/wall.jpg"
```

The desktop updates straight away. If the property doesn't exist yet, add `-n -t string` to create it.

Set every saved monitor and workspace at once:

```bash
for p in $(xfconf-query -c xfce4-desktop -l | grep last-image); do
  xfconf-query -c xfce4-desktop -p "$p" -s "$HOME/Pictures/wall.jpg"
done
```

This loop is adapted from a script by Misko\_2083 on the [Xfce forum](https://forum.xfce.org/viewtopic.php?id=18567).

The style sits next to the image, in `image-style`, as a number:

| Value | Style |
| --- | --- |
| 0 | None |
| 1 | Centered |
| 2 | Tiled |
| 3 | Stretched |
| 4 | Scaled |
| 5 | Zoomed |
| 6 | Spanning screens |

```bash
xfconf-query -c xfce4-desktop \
  -p /backdrop/screen0/monitoreDP-1/workspace0/image-style -s 5
```

Two more properties control workspaces: `/backdrop/single-workspace-mode` (`true` matches **Apply to all workspaces**) and `/backdrop/single-workspace-number` (which workspace's settings are used in that mode).

## With Waypaper

The guide's `set-wallpaper.sh` runs the same loop for you, so Waypaper's choice lands on every monitor and workspace that xfdesktop has saved. If it says it found nothing, set a wallpaper once in the Background tab. It doesn't touch `image-style`, so set that once with the command above. Setup: [Desktops](desktops.md).

## Slideshow and rotation

You don't need an extra tool for a slideshow. In the Background tab, tick **Change the background**, pick an interval (seconds, minutes, hours, at start-up, every hour, every day, or chronologically through the day) and tick **Random Order** if you want shuffle ([docs.xfce.org](https://docs.xfce.org/xfce/xfdesktop/preferences)). Images come from the folder that holds the current wallpaper.

The same settings exist as properties under each `monitor…/workspace…` path:

| Property | Type | Meaning |
| --- | --- | --- |
| `backdrop-cycle-enable` | bool | Turns the slideshow on |
| `backdrop-cycle-period` | int | 0 seconds, 1 minutes, 2 hours, 3 at start-up, 4 hourly, 5 daily, 6 chronological |
| `backdrop-cycle-timer` | uint | How many seconds, minutes or hours, for periods 0 to 2 |
| `backdrop-cycle-random-order` | bool | Shuffles the order |

To jump to the next image right now, for example from a keyboard shortcut:

```bash
xfdesktop --next
```

## Multiple monitors

In the settings window, each monitor has its own settings. Drag the Desktop settings window onto the monitor you want to change ([docs.xfce.org](https://docs.xfce.org/xfce/xfdesktop/preferences)). From the command line, change the `monitor<CONNECTOR>` part of the path. To stretch one image across every screen, set `image-style` to 6.

## Animated and video wallpapers

xfdesktop only draws still images. The options below run under X11, which is still Xfce's main session.

- **[linux-wallpaperengine](https://github.com/Almamu/linux-wallpaperengine)** by Alexis Maiquez (`Almamu`) plays Wallpaper Engine scenes and videos. You need Wallpaper Engine from Steam for the assets. Install it with `paru -S linux-wallpaperengine-git`, then run `linux-wallpaperengine --screen-root eDP-1 --bg <ID>`. Its README warns that on X11 it fails when a desktop draws the background. If nothing shows, quit xfdesktop with `xfdesktop --quit` (this also removes desktop icons). Options, autostart and the NVIDIA workaround: [Wallpaper Engine](wallpaper-engine.md).
- **Video files:** this guide has no tested recommendation for XFCE yet. See [Video](video.md) for the xwinwrap note.
- **[Variety](https://github.com/varietywalls/variety)** (covered on the GNOME page) rotates still images and works on XFCE too.

## Wayland and X11

Xfce 4.20 added an experimental Wayland session. The [Xfce Wayland roadmap](https://wiki.xfce.org/releng/wayland_roadmap) lists xfdesktop's port as done, and the Arch package pulls in `gtk-layer-shell` for it. You can start the session from a TTY with `startxfce4 --wayland`, which runs it inside the labwc compositor (the roadmap marks that part as due for review).

On Wayland, `xrandr` doesn't show your real connector names, so list the `last-image` properties instead. Early 4.20 builds sometimes saved settings under a name that didn't match the connector, so a change in the settings window did nothing. openSUSE carries [a patch](https://build.opensuse.org/projects/X11:xfce/packages/xfdesktop/files/xfdesktop-wayland-get-proper-monitor-name.patch?expand=0) that switches to connector names, and [xfdesktop issue 350](https://gitlab.xfce.org/xfce/xfdesktop/-/issues/350) shows the workaround: create the `monitor<CONNECTOR>` property yourself with `-n -t string`.

## Packages on Arch and CachyOS

| Package | Repository | What it gives you |
| --- | --- | --- |
| `xfce4` (group) | extra | The full desktop, including `xfdesktop` |
| `xfdesktop` | extra | Wallpaper, desktop icons and `xfdesktop-settings` |
| `xfconf` | extra | `xfconf-query` |
| `linux-wallpaperengine-git` | AUR | Animated Wallpaper Engine scenes |

## Troubleshooting

- **The command runs but nothing changes:** you probably set a monitor or workspace that isn't in use. List the properties again and check the connector name and workspace number. If **Apply to all workspaces** is ticked, only the workspace in `/backdrop/single-workspace-number` counts.
- **Property does not exist:** add `-n -t string` (or `-t int` for `image-style`) to create it.
- **The wallpaper resets at login:** another tool, such as nitrogen or feh in your autostart, is drawing over xfdesktop. Remove it from **Settings → Session and Startup → Application Autostart**.
- **Settings take no effect after editing files by hand:** run `xfdesktop --reload`.

Tested: every command on this page ran on xfdesktop 4.18.1 in a virtual X11 display, and the style and slideshow numbers were checked against its source code. Not tested on real hardware or in the Wayland session.
