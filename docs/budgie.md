# Budgie

Budgie 10.10 moved the desktop from X11 to Wayland, and it now draws the wallpaper by running [swaybg](https://github.com/swaywm/swaybg), the same layer-shell backend this guide covers on the [Backends](backends.md) page. Budgie still takes the picture from GNOME's background keys, so the `gsettings` commands you'd use on GNOME work here too, with a few differences. Arch and CachyOS ship [budgie-desktop 10.10.2](https://archlinux.org/packages/extra/x86_64/budgie-desktop/), which depends on `swaybg` and `labwc`. The notes below come from the Budgie 10.10.2 source code, and the `gsettings` commands were tested against the GNOME background schema.

## Set a wallpaper in the settings window

Open **Budgie Control Center** and go to **Background**, then pick a wallpaper or add your own.

## Set a wallpaper from the command line

Budgie's background daemon watches `org.gnome.desktop.background`, so this changes the wallpaper straight away:

```bash
gsettings set org.gnome.desktop.background picture-uri "file://$HOME/Pictures/wall.jpg"
gsettings set org.gnome.desktop.background picture-options 'zoom'
```

The daemon starts a new `swaybg` with the image and turns `picture-options` into a swaybg mode:

| `picture-options` | swaybg mode | Effect |
| --- | --- | --- |
| `zoom` | `fill` | Fills the screen, crops the edges |
| `scaled` | `fit` | Fits the screen, keeps the aspect ratio |
| `stretched` | `stretch` | Fills the screen, ignores the aspect ratio |
| `centered` | `center` | Original size, centred |
| `wallpaper` | `tile` | Tiled |
| `spanned` | `fill` | swaybg can't span, so it fills each screen |
| `none` | | Solid colour only |

Three differences from GNOME:

- Budgie reads only `picture-uri`. `picture-uri-dark` makes no difference, so there's no separate dark-mode wallpaper.
- Slideshow XML files are skipped. If `picture-uri` points at an `.xml` file, the wallpaper doesn't change.
- After each change Budgie also asks AccountsService to use the picture, so display managers that read it, such as LightDM, can show it on the login screen.

## With Waypaper

The guide's `set-wallpaper.sh` handles Budgie through `gsettings`, so set Waypaper to the `none` backend and use the script as described on the [Desktops](desktops.md) page. Don't choose Waypaper's swaybg or awww backend: Budgie keeps its own swaybg running, and two layer-shell wallpapers fight over the same layer. The script doesn't touch `picture-options`, so set that once with the command above.

## Slideshow and rotation

Budgie has no slideshow of its own on Wayland, and it ignores GNOME's slideshow XML. For rotation, use a tool that writes `picture-uri` on a timer:

- **Waypaper** itself: `waypaper --random` from a systemd timer or cron job, with the script set up. See [Change wallpapers on a timer](../README.md#change-wallpapers-on-a-timer).
- **[Variety](https://github.com/varietywalls/variety)** by Peter Levi and James Lu, whose wallpaper script treats Budgie like GNOME and writes `picture-uri`.

## Multiple monitors

Budgie starts one `swaybg` without naming an output, so every monitor shows the same picture. There's no per-monitor setting, and `spanned` falls back to filling each screen.

## Lock screen

Budgie 10.10 locks the screen with swaylock or gtklock, whichever it finds (the `org.buddiesofbudgie.budgie-locker` schema's `locker-choice` key can pick one). With swaylock, Budgie shows the picture from `org.gnome.desktop.screensaver picture-uri`, or black if that file doesn't exist:

```bash
gsettings set org.gnome.desktop.screensaver picture-uri "file://$HOME/Pictures/lock.jpg"
```

gtklock takes its look from a `gtklock.ini` and `gtklock.css` in `~/.config/budgie-desktop/`, then `/etc/budgie-desktop/`, then `/usr/share/budgie-desktop/`.

## Animated and video wallpapers

Budgie's daemon only handles still images through swaybg. This guide has no tested video recommendation for Budgie yet. In principle [mpvpaper](video.md) can draw on labwc, since it's a wlroots compositor, but it would sit at the same layer as Budgie's swaybg.

## Wayland and X11

Joshua Strobl's [Budgie 10.10 release post](https://buddiesofbudgie.org/blog/budgie-10-10-released) calls it the first release to move Budgie from X11 to Wayland. It recommends wlroots-based compositors, with labwc as the main pick, and a "labwc bridge" writes labwc's settings from Budgie's.

## Packages on Arch and CachyOS

| Package | Where | What it gives you |
| --- | --- | --- |
| `budgie-desktop` | extra | The desktop and its background daemon |
| `budgie-control-center` | extra | Settings, including Background |
| `swaybg` | extra | What actually draws the wallpaper |
| `labwc` | extra | The compositor |
| `glib2` | core | `gsettings` |

## Troubleshooting

- **The wallpaper didn't change:** check that `picture-uri` points at a real image file, not an `.xml` slideshow, and that `picture-options` isn't `none`.
- **Two wallpapers flicker or one hides the other:** a Waypaper backend or autostart entry is running its own swaybg or awww. Remove it and use the script.
- **Dark mode shows the same wallpaper:** that's expected. Budgie reads only `picture-uri`.

Tested: the `gsettings` commands ran against the GNOME background and screensaver schemas with a real dconf store. The swaybg mode table, the XML and dark-key behaviour and the lock screen notes were checked against the Budgie 10.10.2 and 10.10.4 source code. Not run in a live Budgie session.
