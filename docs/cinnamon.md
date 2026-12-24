# Cinnamon

Cinnamon 6.8 rewrote how it draws backgrounds. A new background daemon draws each monitor (through layer-shell on Wayland, on the root window on X11), and one list in GSettings now holds every monitor's picture, so each screen can finally have its own wallpaper. Arch and CachyOS ship [Cinnamon 6.8.7](https://archlinux.org/packages/extra/x86_64/cinnamon/). The keys below were tested against the `cinnamon-desktop` 6.8.4 schema with a real dconf store, and the behaviour notes come from Cinnamon's own source code. If you're on an older Cinnamon, such as the one in Linux Mint 22, the per-monitor parts don't apply.

## Set a wallpaper in the settings window

Open **System Settings → Backgrounds** (or run `cinnamon-settings backgrounds`).

1. On the **Images** page, pick a folder on the left and click a picture. Use the **+** button to add your own folder.
2. Choose a **Background mode**: **Use the same background on all monitors**, **Configure monitors individually** or **Span a single background across all monitors**.
3. **Picture aspect** offers Zoom (the default), Mosaic, Centered, Scaled, Stretched, or No picture for a plain colour.

In Nemo, right-click an image and choose **Set as Wallpaper**.

## Set a wallpaper from the command line

The old key still works as a request:

```bash
gsettings set org.cinnamon.desktop.background picture-uri "file://$HOME/Pictures/wall.jpg"
```

Since 6.8, Cinnamon treats this as "set as wallpaper": it puts that one image on every monitor, switches back to the same-on-all mode, resets the aspect to Zoom, and then empties `picture-uri` again so the next request always counts. So `gsettings get` on that key shows `''` afterwards, and any per-monitor layout you had is gone. Cinnamon only starts listening for these requests about 10 seconds after login. Writing GNOME's `org.gnome.desktop.background picture-uri` key does the same thing, which is how Firefox's **Set as Desktop Background** reaches Cinnamon.

To keep your own aspect, write the list itself. Each entry takes `picture-uri`, `picture-options` (the same names as GNOME: `zoom`, `scaled`, `centered`, `stretched`, `wallpaper` for tiled, `none`) and colour keys:

```bash
gsettings set org.cinnamon.desktop.background background-mode 'mirror'
gsettings set org.cinnamon.desktop.background picture-uri-list \
  "[{'picture-uri': <'file:///home/you/Pictures/wall.jpg'>, 'picture-options': <'scaled'>}]"
```

`background-mode` takes `mirror`, `independent` or `spanned`. Read the current layout with `gsettings get org.cinnamon.desktop.background picture-uri-list`.

## With Waypaper

The guide's `set-wallpaper.sh` writes `picture-uri`, so Waypaper's choice lands on every monitor, with the aspect reset to Zoom and any per-monitor layout replaced. If you use per-monitor wallpapers, set them in Backgrounds instead. Don't add `waypaper --restore` to Cinnamon's autostart: Cinnamon already restores your wallpaper from its own list, and a request sent in the first seconds after login is ignored. Setup: [Desktops](desktops.md).

## Slideshow and rotation

In Backgrounds, open the **Settings** page and turn on **Slideshow**. Set **Delay** in minutes and tick **Play images in random order** for shuffle. The pictures come from the folder selected on the Images page.

The slideshow source lives in the list entry, as `directory://` plus the folder, and the timing lives in its own schema:

```bash
gsettings set org.cinnamon.desktop.background picture-uri-list \
  "[{'picture-uri': <'file:///home/you/Pictures/walls/a.jpg'>, 'slideshow': <true>, 'slideshow-source': <'directory:///home/you/Pictures/walls'>}]"
gsettings set org.cinnamon.desktop.background.slideshow delay 30
gsettings set org.cinnamon.desktop.background.slideshow random-order true
```

In independent mode each monitor can run its own slideshow, and Cinnamon spaces the changes out so the screens don't all switch at once.

## Multiple monitors

Pick **Configure monitors individually** in Backgrounds, and each monitor gets its own picture, aspect and slideshow. From the command line, give each entry the monitor's connector name:

```bash
gsettings set org.cinnamon.desktop.background background-mode 'independent'
gsettings set org.cinnamon.desktop.background picture-uri-list \
  "[{'connector': <'DP-1'>, 'picture-uri': <'file:///home/you/Pictures/left.jpg'>},
    {'connector': <'HDMI-A-1'>, 'picture-uri': <'file:///home/you/Pictures/right.jpg'>}]"
```

The easiest way to learn your connector names is to choose individual mode in Backgrounds once, then read the list back with `gsettings get`. A monitor with no matching entry borrows the nearest one. **Span a single background across all monitors** stretches one image over the whole layout.

## Animated and video wallpapers

Cinnamon's background daemon draws still images only. This guide has no tested video recommendation for Cinnamon yet. Two still-image extras:

- **[Variety](https://github.com/varietywalls/variety)** by Peter Levi and James Lu rotates wallpapers from local folders and online sources. It sets the wallpaper through `picture-uri`, so it brings the same-on-all behaviour described above. Install it with `sudo pacman -S variety`.
- **[Cinnamon Dynamic Wallpaper](https://cinnamon-spices.linuxmint.com/extensions/view/97)** by `TobiZog` changes the picture several times a day, by your location or by time periods you set, from bundled sets, a HEIC file or a folder. Its page lists testing up to Cinnamon 6.0, so it may not work with 6.8's new background daemon. Install it from **System Settings → Extensions → Download**.

## Wayland and X11

Linux Mint lead Clement Lefebvre [wrote in July 2026](https://blog.linuxmint.com/?p=5046) that Wayland would no longer be considered experimental in the next Cinnamon, and Cinnamon 6.8 shipped with both sessions. Either way, Cinnamon draws its own background, so use the commands above rather than a Waypaper backend.

## Packages on Arch and CachyOS

| Package | Where | What it gives you |
| --- | --- | --- |
| `cinnamon` | extra | The desktop, the background daemon and Backgrounds settings |
| `cinnamon-desktop` | extra | The `org.cinnamon.desktop.background` schema |
| `glib2` | core | `gsettings` |
| `nemo` | extra | **Set as Wallpaper** from the file manager |
| `variety` | extra | Rotation and online sources |

## Troubleshooting

- **`picture-uri` reads `''` after you set it:** that's expected on 6.8. Read `picture-uri-list` instead.
- **Your per-monitor layout keeps resetting:** something is writing `picture-uri`, such as Variety, Waypaper's script or a browser. Each write puts one image on every screen.
- **The aspect keeps going back to Zoom:** same cause. Write `picture-uri-list` with your own `picture-options`.
- **Nothing happens just after login:** Cinnamon waits about 10 seconds before it accepts `picture-uri` requests.

Tested: every `gsettings` command on this page ran against the `cinnamon-desktop` 6.8.4 schema with a real dconf store. How Cinnamon handles requests, entries and slideshows was checked against the Cinnamon 6.8 source code. Not run in a live Cinnamon session or on real hardware.
