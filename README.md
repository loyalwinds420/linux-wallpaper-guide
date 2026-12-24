# Linux Wallpaper Guide

Set still, video and Wallpaper Engine wallpapers on Linux with [Waypaper](https://github.com/anufrievroman/waypaper), on Hyprland, Sway, GNOME, KDE Plasma, XFCE and more.

## Guides

| Page | Inside |
|---|---|
| [Install](docs/install.md) | Every install route, checks, uninstall |
| [Desktops](docs/desktops.md) | GNOME, KDE, XFCE and others |
| [XFCE](docs/xfce.md) | Settings, xfconf-query, slideshow, monitors |
| [GNOME](docs/gnome.md) | gsettings, slideshow XML, Hanabi, Hidamari |
| [KDE Plasma](docs/kde.md) | Scripting, slideshow, per-monitor, lock screen |
| [Cinnamon](docs/cinnamon.md) | Per-monitor list, slideshow, Cinnamon 6.8 changes |
| [MATE](docs/mate.md) | gsettings, slideshow XML, Caja |
| [LXQt](docs/lxqt.md) | pcmanfm-qt options, slideshow, settings file |
| [Budgie](docs/budgie.md) | swaybg under the hood, lock screen |
| [COSMIC](docs/cosmic.md) | Config files, light and dark, per-display |
| [Waypaper in depth](docs/waypaper.md) | Keys, flags, config, hooks, slideshow |
| [Backends](docs/backends.md) | Comparison and commands |
| [Video](docs/video.md) | mpvpaper, Hanabi, Plasma plugin |
| [Wallpaper Engine](docs/wallpaper-engine.md) | Options, KDE plugin, other projects |
| [Other tools](docs/other-tools.md) | Alternative pickers and theming |
| [Finding wallpapers](docs/finding-wallpapers.md) | Sites and licences |
| [Troubleshooting](docs/troubleshooting.md) | Fixes by symptom and backend |
| [FAQ](docs/faq.md) | Short answers |
| [Windows apps](docs/windows-apps.md) | Experimental |

## Contents

- [Overview](#overview)
- [Desktop support](#desktop-support)
- [Install](#install)
- [Using Waypaper](#using-waypaper)
- [Backends](#backends)
- [Full desktop environments](#full-desktop-environments)
- [Video wallpapers](#video-wallpapers)
- [Wallpaper Engine](#wallpaper-engine)
- [Windows wallpaper apps](#windows-wallpaper-apps)
- [Start at login](#start-at-login)
- [Change wallpapers on a timer](#change-wallpapers-on-a-timer)
- [Multiple monitors](#multiple-monitors)
- [Performance and battery](#performance-and-battery)
- [Troubleshooting](#troubleshooting)
- [Tested status](#tested-status)
- [Credits and sources](#credits-and-sources)
- [Contributing](#contributing)

## Overview

You pick images in Waypaper, and a **backend** draws them. Install both. On GNOME, KDE and other full desktops, you use a short script in place of a backend.

To choose a backend, check your session type and desktop:

```bash
echo $XDG_SESSION_TYPE      # wayland or x11
echo $XDG_CURRENT_DESKTOP   # your desktop or compositor
```

## Desktop support

| Desktop | Still images | Video | Wallpaper Engine |
|---|---|---|---|
| Hyprland | awww, swaybg, hyprpaper | mpvpaper | linux-wallpaperengine |
| Sway, niri, river | awww, swaybg | mpvpaper | linux-wallpaperengine |
| i3, bspwm, Openbox, dwm | feh, xwallpaper | mpv with xwinwrap | linux-wallpaperengine |
| GNOME | script | Hanabi | Waywallen or a fork |
| KDE Plasma | script | Smart Video Wallpaper Reborn | KDE plugin or fork |
| XFCE, Cinnamon, MATE, LXQt | script | no recommendation yet | limited |
| Budgie | script | no recommendation yet | limited |
| COSMIC | script | Waywallen | Waywallen |

## Install

### Arch, CachyOS, EndeavourOS, Manjaro

```bash
paru -S waypaper      # or: yay -S waypaper
```

### Fedora

This uses a third-party repository.

```bash
sudo dnf copr enable lionheartp/Hyprland
sudo dnf install waypaper
```

### NixOS

Add the `waypaper` package to your configuration.

### Debian, Ubuntu, Mint, openSUSE and others

Install `pipx` with your package manager, then run `pipx install waypaper`.

- GTK errors: install PyGObject (`python3-gi` on Debian and Ubuntu).
- Cairo errors: install your distro's cairo development package.
- openSUSE: install `python313-pycairo-devel` and `python313-gobject-devel` first.

More detail: [docs/install.md](docs/install.md).

## Using Waypaper

Run `waypaper`, choose a folder, choose a backend, and click an image. Press `?` to see keyboard shortcuts.

### Command line

| Command | Result |
|---|---|
| `waypaper --restore` | Sets your last wallpaper |
| `waypaper --random` | Sets a random one |
| `waypaper --wallpaper ~/Pictures/a.jpg` | Sets one file without opening the window |
| `waypaper --folder ~/Pictures/walls` | Uses that folder |
| `waypaper --backend feh` | Picks a backend |
| `waypaper --monitor HDMI-A-1` | Targets one monitor |
| `waypaper --fill fit` | `fill`, `fit`, `stretch`, `center` or `tile` |
| `waypaper --list` | Prints current settings as JSON |
| `waypaper --zen-mode` | Shows the image grid alone |

### Config file

Run Waypaper once to create `~/.config/waypaper/config.ini`.

```ini
[Settings]
folder = ~/Pictures
backend = awww
post_command =
```

Put a command in `post_command` to run it after each change. It accepts `$wallpaper` and `$monitor`. You can reload colour themes with it, or set up a full desktop as shown below.

## Backends

| Backend | Session | Good for |
|---|---|---|
| awww | Wayland with layer-shell | Images, GIFs, transitions |
| swaybg | Wayland with layer-shell | Still images |
| hyprpaper | Hyprland | Still images |
| mpvpaper | wlroots Wayland | Video |
| gslapper | Wayland | Video and GIFs |
| feh, xwallpaper | X11 | Still images |
| wallutils | Wayland and X11 | Still images across several setups |
| linux-wallpaperengine | X11, layer-shell Wayland | Wallpaper Engine content |
| none | Any | Your own `post_command` |

### awww (formerly swww)

```bash
paru -S awww
awww-daemon &
awww img ~/Pictures/a.jpg --transition-type center
awww query    # monitors and current images
awww kill     # stop the daemon
```

If you upgraded from swww, switch the backend in Waypaper to `awww`.

### swaybg

```bash
paru -S swaybg
swaybg -i ~/Pictures/a.jpg -m fill
```

### hyprpaper

Waypaper can drive it, or you can configure it in `~/.config/hypr/hyprpaper.conf`:

```ini
wallpaper {
    monitor = HDMI-A-1
    path = ~/Pictures/a.jpg
    fit_mode = cover
}
```

Leave `monitor` empty for a fallback. Skip the `preload` lines from old guides if your version rejects them.

### feh (X11)

```bash
feh --bg-fill ~/Pictures/a.jpg
```

## Full desktop environments

GNOME, KDE Plasma, XFCE and similar desktops draw their own background over most backends. Pick the image in Waypaper and have your desktop apply it.

From the root of this repo:

```bash
mkdir -p ~/.local/bin
install -m 755 scripts/set-wallpaper.sh ~/.local/bin/
```

Run `waypaper` once, close it, then change these lines in `~/.config/waypaper/config.ini`:

```ini
backend = none
post_command = ~/.local/bin/set-wallpaper.sh $wallpaper
```

The script calls `gsettings` (GNOME, Budgie, Cinnamon, MATE), `plasma-apply-wallpaperimage` (KDE), `xfconf-query` (XFCE) or `pcmanfm-qt` (LXQt), or writes COSMIC's config files. Use it for still images. Details: [docs/desktops.md](docs/desktops.md).

## Video wallpapers

### wlroots compositors (Hyprland, Sway)

```bash
paru -S mpvpaper socat
mpvpaper -o "no-audio loop" HDMI-A-1 ~/Videos/clip.mp4
mpvpaper -p -o "no-audio loop" ALL ~/Videos/clip.mp4   # all screens, pause when hidden
```

Install `socat` for Waypaper's mpvpaper backend. Auto-pause support varies by compositor, so check your CPU use.

### GNOME

[Hanabi](https://github.com/jeffshee/gnome-ext-hanabi) is a GNOME Shell extension. Pick the branch for your version:

```bash
# GNOME 50 and later, Wayland. Needs meson, node and npm.
git clone https://github.com/jeffshee/gnome-ext-hanabi.git
# GNOME 45 to 50. Needs meson.
git clone https://github.com/jeffshee/gnome-ext-hanabi.git -b javascript
```

Then run `cd gnome-ext-hanabi && make install`, log out and in, and enable the extension. If videos do not play on Ubuntu or Pop!_OS, install `libgtk-4-media-gstreamer`. If GNOME Shell keeps crashing, switch to a TTY and run `gnome-extensions disable hanabi-extension@jeffshee.github.io`.

### KDE Plasma 6

Install [Smart Video Wallpaper Reborn](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn) and select it in your desktop's wallpaper settings. Its authors report crashes on some AMD GPUs. Read the recovery steps in their README before you install it.

## Wallpaper Engine

[linux-wallpaperengine](https://github.com/Almamu/linux-wallpaperengine) is a Linux program that renders Wallpaper Engine backgrounds without emulation. Install Wallpaper Engine through Steam to get its assets. Expect some wallpapers to look different or fail.

```bash
paru -S linux-wallpaperengine-git
```

Find your Workshop downloads in `~/.steam/root/steamapps/workshop/content/431960/`. Each folder name is an ID.

```bash
linux-wallpaperengine <ID>                                   # preview in a window
linux-wallpaperengine --screen-root HDMI-A-1 --bg <ID>       # set as wallpaper
linux-wallpaperengine --screen-root eDP-1 --bg <ID1> \
    --screen-root HDMI-A-1 --bg <ID2>                        # one per screen
```

| Option | Effect |
|---|---|
| `--fps 30` | Limits frame rate |
| `--silent` | Mutes audio |
| `--volume <value>` | Sets volume |
| `--scaling fill` | Fits it to the screen |
| `--disable-mouse` | Ignores the mouse |
| `--disable-parallax` | Turns off parallax |
| `--list-properties <ID>` | Shows a wallpaper's settings |
| `--set-property name=value` | Changes one |
| `--screenshot file.png` | Saves a frame, for colour tools |

GNOME, KDE and third-party forks: [docs/wallpaper-engine.md](docs/wallpaper-engine.md).

## Windows wallpaper apps

You can start many Windows programs with Wine or Proton, but this guide has no tested way to put one behind a Linux desktop. Use the Linux options above. See [docs/windows-apps.md](docs/windows-apps.md).

## Start at login

| Setup | Add |
|---|---|
| Hyprland 0.55+ (`hyprland.lua`) | the Lua block below |
| Hyprland 0.54 and older | `exec-once = waypaper --restore` |
| Sway, i3 | `exec waypaper --restore` |
| Full desktops | copy `config/waypaper-restore.desktop` to `~/.config/autostart/` |

```lua
hl.on("hyprland.start", function()
    hl.exec_cmd("awww-daemon")   -- for the awww backend
    hl.exec_cmd("waypaper --restore")
end)
```

## Change wallpapers on a timer

Open the slideshow panel from Waypaper's options menu. Add `waypaper --restore` at login to resume it after a reboot.

For a systemd timer, create `~/.config/systemd/user/waypaper.service`:

```ini
[Unit]
Description=Random wallpaper

[Service]
Type=oneshot
ExecStart=/usr/bin/waypaper --random
```

and `~/.config/systemd/user/waypaper.timer`:

```ini
[Unit]
Description=Random wallpaper every 30 minutes

[Timer]
OnCalendar=*:0/30

[Install]
WantedBy=timers.target
```

```bash
systemctl --user daemon-reload
systemctl --user enable --now waypaper.timer
```

Check the path with `which waypaper`. On Hyprland, the service may also need your session variables:

```bash
dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP
```

## Multiple monitors

Find monitor names:

```bash
hyprctl monitors          # Hyprland
swaymsg -t get_outputs    # Sway
xrandr                    # X11
```

Choose a monitor in Waypaper or pass `--monitor`. On KDE, the script applies one image to all screens.

## Performance and battery

- Use a still image for the lowest load.
- Limit Wallpaper Engine with `--fps 30`.
- Mute video you do not need to hear.
- Use `mpvpaper -p` to pause hidden video, and confirm it works on your compositor.
- Expect higher CPU use while awww prepares a large GIF.

## Troubleshooting

| Problem | Try |
|---|---|
| Nothing changes | Run `waypaper` in a terminal and read the output |
| Nothing changes on GNOME, KDE or XFCE | Use the [script method](#full-desktop-environments) |
| Gone after reboot | Add [restore at login](#start-at-login) |
| Broke after moving from swww | Select the `awww` backend and start `awww-daemon` |
| Wallpaper Engine will not start | Check `linux-wallpaperengine` is on your `PATH`, then test in a window |
| Layer-shell or "required interfaces" error | Your compositor does not support that backend |

Run `./scripts/check-setup.sh` to collect details for a bug report. More: [docs/troubleshooting.md](docs/troubleshooting.md).

## Tested status

I run linux-wallpaperengine on Arch with XFCE. I took the other instructions from the sources below and haven't tested them on real hardware. The script has passed a test with stand-in commands only. Send reports and pull requests, and include distro, desktop, session type, GPU and terminal output.

## Credits and sources

Thank you to Roman Anufriev for Waypaper, Alexis Maiquez for linux-wallpaperengine, LGFae for awww, GhostNaN for mpvpaper, Jeff Shee for Hanabi, Luis Bocanegra for Smart Video Wallpaper Reborn and the many others this guide leans on.

- [CREDITS.md](CREDITS.md): who made what, with licences
- [SOURCES.md](SOURCES.md): every page behind the facts here

## Contributing

Test reports and fixes are welcome. See [CONTRIBUTING.md](CONTRIBUTING.md).

## Wallpapers and ownership

I don't host wallpapers here. Creators own their Workshop items and artwork, so link to their pages and don't upload copies.

## Licence

MIT. See [LICENSE](LICENSE).
