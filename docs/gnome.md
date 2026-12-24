# GNOME

GNOME keeps one wallpaper for light style and one for dark style, both in GSettings, and it shows the same picture on every monitor. The `gsettings` commands below were run against the GNOME 46 schemas in a test session, and the behaviour notes come from GNOME Shell 46's own source code. Arch and CachyOS ship [GNOME Shell 51.2](https://archlinux.org/packages/extra/x86_64/gnome-shell/), so check the menus if a label has moved.

## Set a wallpaper in Settings

The [GNOME Help page on backgrounds](https://help.gnome.org/gnome-help/look-background.html) gives these steps:

1. Open the Activities overview, search for **Appearance** and open the panel.
2. Pick one of the bundled wallpapers, or click **Add Picture…** to choose your own.
3. Choose **Default** or **Dark** style. Most bundled wallpapers have a light and a dark version, shown as split thumbnails.

You can also right-click an image in Files, or open it in Image Viewer, and choose **Set as Background…**.

## Set a wallpaper from the command line

GNOME reads two keys in `org.gnome.desktop.background`. `picture-uri` is used in light style, and `picture-uri-dark` is used when `org.gnome.desktop.interface color-scheme` is `prefer-dark`. Both take a `file://` URI, not a plain path.

```bash
gsettings set org.gnome.desktop.background picture-uri "file://$HOME/Pictures/wall.jpg"
gsettings set org.gnome.desktop.background picture-uri-dark "file://$HOME/Pictures/wall.jpg"
```

Set both keys to the same file if you want one wallpaper whatever the style. If you only set `picture-uri`, dark style keeps showing the old wallpaper.

Choose how the image fits with `picture-options`:

```bash
gsettings set org.gnome.desktop.background picture-options 'zoom'
```

| Value | Effect |
| --- | --- |
| `none` | No image, colour only |
| `wallpaper` | Tiled |
| `centered` | Original size, centred |
| `scaled` | Fits the screen, keeps the aspect ratio |
| `stretched` | Fills the screen, ignores the aspect ratio |
| `zoom` | Fills the screen, keeps the aspect ratio, crops the edges |
| `spanned` | One image stretched across every monitor |

`gsettings range org.gnome.desktop.background picture-options` prints this list on your own system, and `gsettings` rejects any other value. The colour behind the image comes from `primary-color`, `secondary-color` and `color-shading-type`.

The lock screen has no wallpaper setting of its own in GNOME Shell: it shows a blurred copy of your desktop wallpaper.

To set a default wallpaper for every user, or lock it, GNOME's [System Administration Guide](https://help.gnome.org/system-admin-guide/desktop-background.html) shows a dconf keyfile in `/etc/dconf/db/local.d/` and a matching file in `locks/`, followed by `sudo dconf update`.

## With Waypaper

The guide's `set-wallpaper.sh` sets both `picture-uri` and `picture-uri-dark`, so Waypaper's choice shows in light and dark style. It doesn't touch `picture-options`, so set that once with the command above. Setup: [Desktops](desktops.md).

## Slideshow and rotation

GNOME has no slideshow switch in Settings, but GNOME Shell still plays slideshow XML files: if `picture-uri` points at an `.xml` file, it loads it as an animation. Ken VanDine described the format in his [Opensource.com guide](https://opensource.com/article/17/12/create-your-own-wallpaper-slideshow-gnome). A two-image loop that shows each picture for 30 minutes with a 5-second fade looks like this:

```xml
<?xml version="1.0"?>
<background>
  <starttime>
    <year>2026</year><month>1</month><day>1</day>
    <hour>0</hour><minute>0</minute><second>0</second>
  </starttime>
  <static>
    <duration>1795.0</duration>
    <file>/home/you/Pictures/walls/one.jpg</file>
  </static>
  <transition>
    <duration>5.0</duration>
    <from>/home/you/Pictures/walls/one.jpg</from>
    <to>/home/you/Pictures/walls/two.jpg</to>
  </transition>
  <static>
    <duration>1795.0</duration>
    <file>/home/you/Pictures/walls/two.jpg</file>
  </static>
  <transition>
    <duration>5.0</duration>
    <from>/home/you/Pictures/walls/two.jpg</from>
    <to>/home/you/Pictures/walls/one.jpg</to>
  </transition>
</background>
```

Save it as `~/Pictures/walls/slideshow.xml` and point both keys at it:

```bash
gsettings set org.gnome.desktop.background picture-uri "file://$HOME/Pictures/walls/slideshow.xml"
gsettings set org.gnome.desktop.background picture-uri-dark "file://$HOME/Pictures/walls/slideshow.xml"
```

To make the slideshow appear as a choice in Settings, list it in a file under `~/.local/share/gnome-background-properties/`, using the `<wallpapers>` format from GNOME's [Add extra backgrounds](https://help.gnome.org/system-admin-guide/backgrounds-extra.html) page with `<filename>` set to the XML file.

For online sources and a simple timer, **[Variety](https://github.com/varietywalls/variety)**, by Peter Levi and James Lu, is the long-standing choice. It pulls from local folders, Wallhaven, Unsplash, Bing, Reddit and more, rotates on an interval, and can add quotes, a clock and ImageMagick filters. Install it with `sudo pacman -S variety`. On GNOME its tray icon needs the AppIndicator extension. Its README says the project is now in maintenance mode.

## Multiple monitors

GNOME Shell shows the same wallpaper on every monitor, and [Variety's FAQ](https://answers.launchpad.net/variety/+faq/2771) confirms that GNOME doesn't support a different picture per monitor. The workaround is to make one wide image that matches your combined layout and set `picture-options` to `spanned`. A per-monitor feature has been requested in [gnome-shell issue 7033](https://gitlab.gnome.org/GNOME/gnome-shell/-/issues/7033), and in June 2026 Gianluca Masci published an [experimental proof of concept](https://phoronix.com/news/PoC-Per-Background-GNOME) that isn't merged.

## Animated and video wallpapers

- **[Hanabi](https://github.com/jeffshee/gnome-ext-hanabi)** by Jeff Shee is the guide's main pick. It's a GNOME Shell extension, so the video sits inside GNOME's own background. Arch's GNOME 51 needs the `main` branch, which is Wayland only and builds with `meson`, `node` and `npm`. Install steps, the NVIDIA high-CPU fix and recovery from a TTY: [Video](video.md).
- **[Hidamari](https://github.com/jeffshee/hidamari)**, also by Jeff Shee, is a separate app rather than an extension. It plays local videos, streams and web pages (using yt-dlp for YouTube links) and supports multiple monitors. Install it with `flatpak install flathub io.github.jeffshee.Hidamari` or `paru -S hidamari`. Its README says hardware decoding doesn't work with NVIDIA and Wayland together, so the CPU decodes the video, and auto-pause for full-screen windows works only on X11, which current GNOME no longer has.

## Wayland and X11

Current GNOME is Wayland only. GNOME 49 turned off the X11 session, as Jordan Petridis explains in the [X11 session removal FAQ](https://blogs.gnome.org/alatiera/2025/06/23/x11-session-removal-faq/), and [GNOME 50 removed it](https://www.ghacks.net/2026/03/20/gnome-50-releases-with-x11-session-support-removed-and-wayland/). X11 apps still run through XWayland. GNOME Shell draws its own background, so layer-shell backends such as awww, swaybg and mpvpaper don't work here. Use `gsettings`, the guide's script, Variety, Hanabi or Hidamari.

## Packages on Arch and CachyOS

| Package | Where | What it gives you |
| --- | --- | --- |
| `gnome-control-center` | extra | The Settings app and its Appearance panel |
| `gnome-backgrounds` | extra | GNOME's bundled light and dark wallpapers |
| `glib2` | core | `gsettings` |
| `dconf-editor` | extra | A graphical browser for every background key |
| `variety` | extra | Rotation and online wallpaper sources |
| Hanabi | GitHub, built with `make install` | Video wallpapers inside GNOME Shell |
| `hidamari` | AUR, or Flathub | Video and web page wallpapers |

## Troubleshooting

- **The wallpaper didn't change:** check whether you're in dark style and only set `picture-uri`. Set `picture-uri-dark` too.
- **The screen shows a plain colour:** the URI is wrong or the file can't be read. It must start with `file://`, and spaces in the path are safest written as `%20`. Check with `gsettings get org.gnome.desktop.background picture-uri`.
- **The slideshow shows nothing:** an XML error stops it loading. Check every `<file>`, `<from>` and `<to>` path, and run `xmllint --noout slideshow.xml` to find syntax mistakes.
- **Variety has no tray icon:** install and enable the AppIndicator extension, or open Variety from the app grid.

Tested: the `gsettings` commands ran against the GNOME 46 schemas with a real dconf store, and the dark-style, slideshow and lock screen notes were checked against the GNOME Shell 46 source code. Not tested on real hardware, on GNOME 51, or with Hanabi or Hidamari.
