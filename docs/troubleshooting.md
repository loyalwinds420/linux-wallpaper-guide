# Troubleshooting

## Start here

1. Run `waypaper` from a terminal and read what it prints.
2. Try the backend on its own ([commands](backends.md)). If that fails too, fix the backend first.
3. From the root of this repo, run `./scripts/check-setup.sh`.

## By symptom

| Symptom | Try |
|---|---|
| Nothing changes on GNOME, KDE or XFCE | Use the [script setup](desktops.md) |
| The script does nothing | Run `~/.local/bin/set-wallpaper.sh /path/to/image.jpg` and check `echo $XDG_CURRENT_DESKTOP` |
| "Failed to bind to required interfaces" or a layer-shell error | Your compositor does not support that backend |
| Wallpaper gone after reboot | Set up [restore at login](install.md#restore-your-wallpaper-at-login) |
| Black screen or crash with NVIDIA | Check your driver and test in a window |
| High CPU, GPU or battery use | Lower the frame rate, use a still image, or check for a heavy `post_command` |
| GTK or cairo errors | See [install](install.md#with-pipx) |

## By backend

- **feh, xwallpaper:** X11 only.
- **awww, swaybg:** Wayland only. awww needs `awww-daemon` running.
- **hyprpaper:** Hyprland only. Set `ipc = on` and check `hyprctl` works.
- **mpvpaper, gSlapper:** press Stop in Waypaper and close other wallpaper tools. If video works but images fail, empty `mpvpaper_options`.
- **linux-wallpaperengine:** check it is on your `PATH` and that `wallpaperengine_folder` holds numbered folders with `project.json`.

If you switch between desktops, name the backend at login, for example `waypaper --restore --backend feh`.

## Report a bug

Include the output of `check-setup.sh`, the terminal output and your steps.

Source: [Waypaper troubleshooting](https://anufrievroman.gitbook.io/waypaper/troubleshooting) by Roman Anufriev.
