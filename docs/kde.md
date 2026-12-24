# KDE Plasma

Plasma has the most built-in wallpaper features of the three: per-monitor wallpapers, slideshows, animated images, light and dark variants and a separate lock screen wallpaper all come with the desktop. The commands and config keys below were checked against the Plasma 6.6.4 source code (`plasma-workspace` and `kscreenlocker`). Arch and CachyOS ship [plasma-workspace 6.8.4](https://archlinux.org/packages/extra/x86_64/plasma-workspace/files/), which still includes `plasma-apply-wallpaperimage` and `plasma-interactiveconsole`. KDE's [Plasma 6.7 release notes](https://kde.org/announcements/plasma/6/6.7.0/) still use the **Desktop and Wallpaper** menu name, but other labels may have moved since 6.6.

## Set a wallpaper in the settings window

1. Right-click the desktop and choose **Desktop and Wallpaper…**.
2. Leave **Wallpaper type** on **Image**, then pick a wallpaper or click **Add…** to choose your own.
3. Set **Positioning** to Scaled and cropped, Scaled, Scaled keep proportions, or Centered.
4. Click **Apply**.

In Dolphin, right-click an image and choose **Set as Wallpaper**, then **Desktop**, **Lockscreen** or **Both**.

If a wallpaper comes with light and dark versions, the same window offers **Switch dynamic wallpapers**: based on whether the Plasma style is light or dark, based on the day-night cycle, or always light or always dark.

## Set a wallpaper from the command line

`plasma-apply-wallpaperimage`, written by Dan Leinir Turthra Jensen, sets one image on every desktop and monitor:

```bash
plasma-apply-wallpaperimage "$HOME/Pictures/wall.jpg"
plasma-apply-wallpaperimage --fill-mode preserveAspectCrop "$HOME/Pictures/wall.jpg"
```

The fill modes it accepts are `stretch`, `preserveAspectFit`, `preserveAspectCrop` and `pad`. Always pass a full path: the tool puts `file://` straight in front of whatever you type. It refuses file names that contain a single quote, so rename those first.

For anything more, Plasma runs JavaScript sent over D-Bus. On Arch and CachyOS the Qt 6 tool is called `qdbus6` (from `qt6-tools`). This is the same script `plasma-apply-wallpaperimage` sends:

```bash
qdbus6 org.kde.plasmashell /PlasmaShell org.kde.PlasmaShell.evaluateScript '
for (var key in desktops()) {
  var d = desktops()[key];
  d.wallpaperPlugin = "org.kde.image";
  d.currentConfigGroup = ["Wallpaper", "org.kde.image", "General"];
  d.writeConfig("Image", "file:///home/you/Pictures/wall.jpg");
  d.writeConfig("FillMode", 2);
}'
```

KDE's [Plasma desktop scripting guide](https://develop.kde.org/docs/plasma/scripting/) shows the same `evaluateScript` call, and `plasma-interactiveconsole` opens an editor where you can test scripts with Ctrl+E.

`FillMode` takes these numbers:

| Value | Positioning in the settings window | `--fill-mode` name |
| --- | --- | --- |
| 0 | Scaled | `stretch` |
| 1 | Scaled, keep proportions | `preserveAspectFit` |
| 2 | Scaled and cropped (the default) | `preserveAspectCrop` |
| 6 | Centered | `pad` |

Plasma 6.6 dropped the tiled modes from the built-in image wallpaper. Users on the [CachyOS forum](https://discuss.cachyos.org/t/plasma-6-6-did-away-with-tiled-wallpaper-setting-wtf/23298) noticed the change and shared workarounds, including pre-tiling images with ImageMagick.

## With Waypaper

The guide's `set-wallpaper.sh` calls `plasma-apply-wallpaperimage` with the image's full path, so Waypaper's choice lands on every screen and keeps the positioning you already chose. To give one screen its own image, use the script under Multiple monitors instead. Setup: [Desktops](desktops.md).

## Slideshow and rotation

In **Desktop and Wallpaper**, change **Wallpaper type** to **Slideshow**, add one or more folders, and set how often it changes and in what order. From a script, switch the plugin to `org.kde.slideshow`:

```bash
qdbus6 org.kde.plasmashell /PlasmaShell org.kde.PlasmaShell.evaluateScript '
for (var key in desktops()) {
  var d = desktops()[key];
  d.wallpaperPlugin = "org.kde.slideshow";
  d.currentConfigGroup = ["Wallpaper", "org.kde.slideshow", "General"];
  d.writeConfig("SlidePaths", ["/home/you/Pictures/walls"]);
  d.writeConfig("SlideInterval", 600);
  d.writeConfig("SlideshowMode", 0);
}'
```

`SlideInterval` is in seconds (the default is 900, or 15 minutes). `SlideshowMode` sets the order: 0 random, 1 A to Z, 2 Z to A, 3 oldest modified first, 4 newest modified first.

## Multiple monitors

Each monitor has its own desktop, so right-click the desktop on each screen and set its wallpaper separately. `plasma-apply-wallpaperimage` always changes every screen. To set one screen from a script, use `desktopForScreen()` with the screen number, counted from 0:

```bash
qdbus6 org.kde.plasmashell /PlasmaShell org.kde.PlasmaShell.evaluateScript '
var d = desktopForScreen(1);
d.wallpaperPlugin = "org.kde.image";
d.currentConfigGroup = ["Wallpaper", "org.kde.image", "General"];
d.writeConfig("Image", "file:///home/you/Pictures/right.jpg");'
```

To see which number belongs to which screen, print each desktop's screen and current image:

```bash
qdbus6 org.kde.plasmashell /PlasmaShell org.kde.PlasmaShell.evaluateScript '
for (var key in desktops()) {
  var d = desktops()[key];
  d.currentConfigGroup = ["Wallpaper", "org.kde.image", "General"];
  print("screen " + d.screen + ": " + d.readConfig("Image") + "\n");
}'
```

## Lock screen

The lock screen has its own wallpaper, set in **System Settings → Screen Locking** or from Dolphin's **Set as Wallpaper → Lockscreen**. From the command line it lives in `~/.config/kscreenlockerrc`:

```bash
kwriteconfig6 --file kscreenlockerrc \
  --group Greeter --group Wallpaper --group org.kde.image --group General \
  --key Image "file://$HOME/Pictures/lock.jpg"
```

This writes the `[Greeter][Wallpaper][org.kde.image][General]` group that the lock screen reads. The nested `--group` syntax was tested with `kwriteconfig5`, which takes the same options.

## Animated and video wallpapers

- **Animated GIF and WebP:** Plasma's built-in image wallpaper detects animated images and plays them, so you can pick one like any other wallpaper.
- **[Smart Video Wallpaper Reborn](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn)** by Luis Bocanegra plays videos on the desktop and lock screen. It can pause when a window is maximised or on battery, cross-fade between videos, and follow light and dark style. Install it with `paru -S plasma6-wallpapers-smart-video-wallpaper-reborn` or from **Desktop and Wallpaper → Get New Plugins…**. It needs `qt6-multimedia`. Its authors report crashes on some AMD GPUs, so read the recovery steps in their README first. For NVIDIA, the README suggests the "FFmpeg + cuda acceleration" backend in the Advanced tab, and checking decoding with `nvtop` or `nvidia-smi dmon`. More: [Video](video.md).
- **Wallpaper Engine:** [CaptSilver's plugin](https://github.com/CaptSilver/wallpaper-engine-kde-plugin) carries catsout's archived plugin to Plasma 6, and [Waywallen](https://github.com/waywallen/waywallen) by `hypengw` is the newer app that catsout's repo now points to. On NVIDIA, Waywallen's README points to `nvidia-vaapi-driver` for hardware decoding. Install steps for both: [Wallpaper Engine](wallpaper-engine.md).

## Wayland and X11

Plasma 6.8 is Wayland only. KDE developer David Edmundson [wrote in June 2026](https://planet.kde.org/david-edmundson-2026-06-02-ex-11-prepping-for-plasmas-last-x11-supported-release/) that 6.7 was the last release with an X11 session, and Arch and CachyOS now ship 6.8. X11 apps still run through XWayland. Plasma draws its own desktop, so use its wallpaper plugins rather than the layer-shell backends on the [Backends](backends.md) page.

## Packages on Arch and CachyOS

| Package | Where | What it gives you |
| --- | --- | --- |
| `plasma-workspace` | extra | The image and slideshow wallpapers, `plasma-apply-wallpaperimage`, `plasma-interactiveconsole` |
| `qt6-tools` | extra | `qdbus6` |
| `kconfig` | extra | `kwriteconfig6` and `kreadconfig6` |
| `qt6-multimedia` | extra | Video playback for video wallpaper plugins |
| `plasma6-wallpapers-smart-video-wallpaper-reborn` | AUR | Video wallpapers |
| `wallpaper-engine-kde-plugin-new-fork` | AUR, kept outside the project | CaptSilver's Wallpaper Engine plugin |
| `org.waywallen.waywallen` | Flathub | Waywallen |

## Troubleshooting

- **`qdbus: command not found`:** use `qdbus6`, from `qt6-tools`. Older guides use the Plasma 5 name.
- **The command says it worked but nothing changed:** check the path is absolute and the file exists. `plasma-apply-wallpaperimage` doesn't check that the file is an image.
- **Only one monitor changed, or every monitor changed:** the settings window changes one screen and `plasma-apply-wallpaperimage` changes all of them. Use `desktopForScreen()` for one screen.
- **Light or dark wallpaper ignores your setting after using the command:** this is [KDE bug 511377](https://bugs.kde.org/show_bug.cgi?id=511377), confirmed in Plasma 6.5. KDE developer Harald Sitter noted there is no way to choose light or dark from the command line yet, so set those wallpapers in the settings window.
- **Tiled wallpaper is missing:** Plasma 6.6 removed it from the built-in image wallpaper (see above).

Tested: the `kwriteconfig` group syntax ran with `kwriteconfig5`. The other commands, keys, numbers and menu labels were checked against the Plasma 6.6.4 and kscreenlocker 6.6.4 source code but not run, because they need a live Plasma session. Not tested on real hardware or on Plasma 6.8.
