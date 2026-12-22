# Troubleshooting

Run `waypaper` from a terminal to see its errors.

**The wallpaper does not change on GNOME, KDE or XFCE.** Use the [script setup](desktops.md).

**The script does nothing.** Run it by hand: `~/.local/bin/set-wallpaper.sh /path/to/image.jpg`. Check `echo $XDG_CURRENT_DESKTOP`.

**"Failed to bind to required interfaces" or no layer-shell.** Your compositor does not support that backend.

**The wallpaper disappears after reboot.** Set up [restore at login](install.md).

**Black screen or crash with NVIDIA.** Check your driver, then run the backend in a terminal. For linux-wallpaperengine, test in a window first.

**High CPU, GPU or battery use.** Lower the frame rate (`--fps 30`) or use a still image.

Include your distro, desktop, session type (`echo $XDG_SESSION_TYPE`), GPU and terminal output in bug reports.
