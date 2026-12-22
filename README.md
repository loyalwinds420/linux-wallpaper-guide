# Linux Wallpaper Guide

Set still, video and Wallpaper Engine wallpapers on Linux with [Waypaper](https://github.com/anufrievroman/waypaper), on Hyprland, Sway, GNOME, KDE Plasma, XFCE and more.

## Contents

- [How it works](#how-it-works)
- [What works where](#what-works-where)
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
- [Sources](#sources)

## How it works

Waypaper is the picker: it shows your images and remembers your choice. A **backend** draws the wallpaper. You need both, unless your desktop draws its own background, in which case a short script hands the image to the desktop.

Two things decide which backend you can use:

```bash
echo $XDG_SESSION_TYPE      # wayland or x11
echo $XDG_CURRENT_DESKTOP   # your desktop or compositor
```

## What works where

| Desktop | Still images | Video | Wallpaper Engine |
|---|---|---|---|
| Hyprland | awww, swaybg, hyprpaper | mpvpaper | linux-wallpaperengine |
| Sway, niri, river | awww, swaybg | mpvpaper | linux-wallpaperengine |
| i3, bspwm, Openbox, dwm | feh, xwallpaper | mpv with xwinwrap | linux-wallpaperengine |
| GNOME | script | Hanabi | community fork |
| KDE Plasma | script | Smart Video Wallpaper Reborn | KDE plugin or fork |
| XFCE, Cinnamon, MATE, LXQt | script | no recommendation yet | limited |
| Budgie | script (least certain) | no recommendation yet | limited |
| COSMIC | COSMIC Settings | not covered | not covered |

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

| Command | What it does |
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

Waypaper writes `~/.config/waypaper/config.ini` on first run.

```ini
[Settings]
folder = ~/Pictures
backend = awww
post_command =
```

`post_command` runs after each change and accepts `$wallpaper` and `$monitor`. People use it to reload colour themes, and this guide uses it for full desktops.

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

Leave `monitor` empty for a fallback. Old guides use `preload` lines, which may not work on your version.

### feh (X11)

```bash
feh --bg-fill ~/Pictures/a.jpg
```

## Full desktop environments

GNOME, KDE Plasma, XFCE and similar desktops draw their own background, which hides what most backends draw. Use Waypaper as the picker and let the desktop apply the image.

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

The script calls `gsettings` (GNOME, Budgie, Cinnamon, MATE), `plasma-apply-wallpaperimage` (KDE), `xfconf-query` (XFCE) or `pcmanfm-qt` (LXQt). It handles still images. Details: [docs/desktops.md](docs/desktops.md).

## Video wallpapers

### wlroots compositors (Hyprland, Sway)

```bash
paru -S mpvpaper socat
mpvpaper -o "no-audio loop" HDMI-A-1 ~/Videos/clip.mp4
mpvpaper -p -o "no-audio loop" '*' ~/Videos/clip.mp4   # all screens, pause when hidden
```

Waypaper needs `socat` for this backend. Auto-pause depends on the compositor, so check your CPU use.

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

Install [Smart Video Wallpaper Reborn](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn) and select it in your desktop's wallpaper settings. Its authors report crashes on some AMD GPUs, so read the recovery steps in their README first.

## Wallpaper Engine

[linux-wallpaperengine](https://github.com/Almamu/linux-wallpaperengine) renders Wallpaper Engine backgrounds natively. It is not an emulator. You need Wallpaper Engine installed through Steam for its assets. Some wallpapers look different or fail.

```bash
paru -S linux-wallpaperengine-git
```

Workshop downloads land in `~/.steam/root/steamapps/workshop/content/431960/`. Each folder name is an ID.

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
| `--scaling fill` | Controls how it fits the screen |
| `--disable-mouse` | Ignores the mouse |
| `--disable-parallax` | Turns off parallax |
| `--list-properties <ID>` | Shows a wallpaper's settings |
| `--set-property name=value` | Changes one |
| `--screenshot file.png` | Saves a frame, handy for colour tools |

GNOME, KDE and third-party forks: [docs/wallpaper-engine.md](docs/wallpaper-engine.md).

## Windows wallpaper apps

Wine and Proton can start many Windows programs, but placing one behind a Linux desktop is a separate problem. This guide has no tested method. Prefer the native options above. See [docs/windows-apps.md](docs/windows-apps.md).

## Start at login

| Setup | Add |
|---|---|
| Hyprland 0.55+ (`hyprland.lua`) | the Lua block below |
| Hyprland 0.54 and older | `exec-once = waypaper --restore` |
| Sway, i3 | `exec waypaper --restore` |
| Full desktops | copy `config/waypaper-restore.desktop` to `~/.config/autostart/` |

```lua
hl.on("hyprland.start", function()
    hl.exec_cmd("awww-daemon")   -- only for the awww backend
    hl.exec_cmd("waypaper --restore")
end)
```

## Change wallpapers on a timer

The easiest way is the slideshow panel in Waypaper's options menu. `waypaper --restore` resumes it after a reboot.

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

Choose a monitor in Waypaper or pass `--monitor`. The KDE method in the script applies one image to all screens.

## Performance and battery

- A still image costs the least.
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

More: [docs/troubleshooting.md](docs/troubleshooting.md).

## Tested status

The maintainer runs linux-wallpaperengine on CachyOS with Hyprland. The other instructions come from the sources below and have not been tested on real hardware here. The script was checked with stand-in commands. Reports and pull requests are welcome: include distro, desktop, session type, GPU and terminal output.

## Sources

Checked December 2026. Projects change, so prefer their own pages if this guide disagrees.

- Waypaper: [README](https://github.com/anufrievroman/waypaper), [usage](https://anufrievroman.gitbook.io/waypaper/usage), [configuration](https://anufrievroman.gitbook.io/waypaper/configuration), [troubleshooting](https://anufrievroman.gitbook.io/waypaper/troubleshooting)
- [awww](https://codeberg.org/LGFae/awww)
- [hyprpaper wiki](https://wiki.hypr.land/Hypr-Ecosystem/hyprpaper/)
- [Hyprland autostart](https://wiki.hypr.land/Configuring/Basics/Autostart/)
- [mpvpaper](https://github.com/GhostNaN/mpvpaper) and its [man page](https://manpages.opensuse.org/Tumbleweed/mpvpaper/mpvpaper.1.en.html)
- [linux-wallpaperengine](https://github.com/Almamu/linux-wallpaperengine)
- [Hanabi](https://github.com/jeffshee/gnome-ext-hanabi)
- [Smart Video Wallpaper Reborn](https://store.kde.org/p/2139746)

## Wallpapers and ownership

This repo contains no wallpapers. Workshop items and artwork belong to their creators, so link to them instead of uploading them.

## Licence

MIT. See [LICENSE](LICENSE).
