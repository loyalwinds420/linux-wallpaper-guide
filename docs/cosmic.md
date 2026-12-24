# COSMIC

System76's COSMIC desktop draws wallpapers with `cosmic-bg`, a small service that supports per-display wallpapers, slideshows, solid colours and gradients, and separate wallpapers for light and dark mode. It keeps its settings as plain text files, so you can script it without any special tool. Arch and CachyOS ship [cosmic-bg 1.12.0](https://archlinux.org/packages/extra/x86_64/cosmic-bg/). The file format below was tested against the `cosmic-bg` 1.12.0 config code itself.

## Set a wallpaper in Settings

Open **Settings → Desktop → Wallpaper**.

- Pick an image, **Add image** for your own, or switch to **Colors** for a solid colour or gradient.
- **Wallpaper fit** offers **Fill** (crops to fill the screen) and **Fit to screen** (keeps the whole image, with a colour behind it).
- **Same wallpaper on all displays** is on by default. Turn it off to pick a picture for each display.
- **Slideshow** cycles through a folder, with **Change image every** setting the interval.

Since cosmic-bg 1.12 (November 2026), light and dark mode each keep their own wallpaper, so check both if a change seems to vanish when the theme switches.

## Set a wallpaper from the command line

Each setting is a file under `~/.config/cosmic/`. cosmic-bg 1.12 reads one folder per theme mode:

```
~/.config/cosmic/com.system76.CosmicBackground.Dark/v1/
~/.config/cosmic/com.system76.CosmicBackground.Light/v1/
```

In each folder, `all` holds the wallpaper for every display and `same-on-all` holds `true` or `false`. The files use [RON](https://github.com/ron-rs/ron) syntax, and cosmic-bg notices changes straight away. This sets one image in both modes:

```bash
for mode in Dark Light; do
  dir=~/.config/cosmic/com.system76.CosmicBackground.$mode/v1
  mkdir -p "$dir"
  cat > "$dir/all" <<EOF
(
    output: "all",
    source: Path("$HOME/Pictures/wall.jpg"),
    rotation_frequency: 900,
)
EOF
  echo true > "$dir/same-on-all"
done
```

`output`, `source` and `rotation_frequency` are required, and everything else falls back to a default. The optional fields are:

| Field | Values | Default |
| --- | --- | --- |
| `scaling_mode` | `Zoom` (Fill), `Stretch`, `Fit((0.0, 0.0, 0.0))` (Fit to screen, with an RGB colour from 0 to 1 behind it) | `Zoom` |
| `rotation_frequency` | Seconds between slideshow images | 900 in new entries |
| `sampling_method` | `Alphanumeric` or `Random` slideshow order | `Alphanumeric` |
| `transition_duration` | Fade length in milliseconds | 500 |
| `filter_method` | `Nearest`, `Linear` or `Lanczos` scaling filter | `Lanczos` |

Write `Fit` with round brackets, as shown. A file cosmic-bg can't read is ignored without an error, and the desktop falls back to the default wallpaper, so a typo looks like nothing happened.

Releases before 1.12 read `~/.config/cosmic/com.system76.CosmicBackground/v1/` instead. cosmic-bg 1.12 copies that folder into a mode folder only while the mode folder has no `all` file of its own, so after the first run it stops reading the old one.

## With Waypaper

This guide's `set-wallpaper.sh` supports COSMIC. It points the `all` entry at Waypaper's choice in the dark, light and older shared folders, keeps the fit and slideshow settings already in those files, and turns **Same wallpaper on all displays** back on. Setup: [Desktops](desktops.md). The approach follows the COSMIC support in Variety's wallpaper script.

Don't choose a layer-shell backend such as awww or swaybg on COSMIC. The compositor would draw them, but cosmic-bg keeps drawing its own wallpaper at the same layer.

## Slideshow and rotation

Point `source` at a folder instead of a file, and cosmic-bg cycles through the images in it:

```
(
    output: "all",
    source: Path("/home/you/Pictures/walls"),
    rotation_frequency: 600,
    sampling_method: Random,
)
```

This shows a random image from the folder every 10 minutes.

## Multiple monitors

Turn off **Same wallpaper on all displays** in Settings and choose a picture for each display. In the files, set `same-on-all` to `false`, list the connector names in a file called `backgrounds`, and give each display a file named `output.` plus its connector:

```bash
dir=~/.config/cosmic/com.system76.CosmicBackground.Dark/v1
echo false > "$dir/same-on-all"
echo '["DP-1", "HDMI-A-1"]' > "$dir/backgrounds"
echo '(output: "DP-1", source: Path("/home/you/Pictures/left.jpg"), rotation_frequency: 900)' > "$dir/output.DP-1"
echo '(output: "HDMI-A-1", source: Path("/home/you/Pictures/right.jpg"), rotation_frequency: 900)' > "$dir/output.HDMI-A-1"
```

Repeat it in the `Light` folder for light mode. `cosmic-randr list` prints your connector names.

## Animated and video wallpapers

cosmic-bg draws still images only. **[Waywallen](https://github.com/waywallen/waywallen)** by `hypengw` lists COSMIC among its supported desktops, with mouse input and auto-pause, and plays Wallpaper Engine content as well as video. Install it with `flatpak install flathub org.waywallen.waywallen`. More: [Wallpaper Engine](wallpaper-engine.md).

## Wayland and X11

COSMIC is Wayland only. X11 apps run through XWayland.

## Packages on Arch and CachyOS

| Package | Where | What it gives you |
| --- | --- | --- |
| `cosmic-session` | extra | The desktop session |
| `cosmic-bg` | extra | The wallpaper service |
| `cosmic-settings` | extra | Settings, including the Wallpaper page |
| `cosmic-wallpapers` | extra | COSMIC's bundled wallpapers |
| `cosmic-randr` | extra | `cosmic-randr list` for connector names |
| `org.waywallen.waywallen` | Flathub | Animated and Wallpaper Engine wallpapers |

## Troubleshooting

- **Nothing changed, or the default wallpaper came back:** the file has a syntax error. Compare it with the examples above, and check `Fit((…))` uses round brackets.
- **The wallpaper changes back when the theme switches:** you only set one mode. Write both the `Dark` and `Light` folders.
- **Editing the old `com.system76.CosmicBackground` folder does nothing:** cosmic-bg 1.12 only copies it into a mode folder that has no `all` file yet. Use the mode folders.
- **Per-display files are ignored:** `same-on-all` must be `false`, and the connector must be listed in `backgrounds`.

Tested: every config file on this page, and the script's COSMIC branch, were read back through `cosmic-bg-config` 1.12.0's own loader, including a path with quotes in it. The light and dark folders, the one-time copy from the old folder and live reloading were checked against the cosmic-bg 1.12.0 source code. Not run in a live COSMIC session.
