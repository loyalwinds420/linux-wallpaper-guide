# Wallpaper Engine wallpapers

[linux-wallpaperengine](https://github.com/Almamu/linux-wallpaperengine) is a Linux program that renders Wallpaper Engine backgrounds. It is not an emulator. Some wallpapers look different or fail, and Windows "application" wallpapers are unlikely to run.

## 1. Get the files

Buy and install Wallpaper Engine in Steam, then subscribe to wallpapers in the Workshop. They land in:

```
~/.steam/root/steamapps/workshop/content/431960/
```

Flatpak Steam and extra Steam libraries use other paths. Each folder name is a wallpaper ID.

## 2. Install

```bash
paru -S linux-wallpaperengine-git
```

Other distros: build from source using the project's README.

## 3. Test in a window, then on your screen

```bash
linux-wallpaperengine <ID>
linux-wallpaperengine --screen-root HDMI-A-1 --scaling fill --fps 30 --silent <ID>
```

Find your monitor name with `hyprctl monitors` on Hyprland or `xrandr` on X11.

In Waypaper, choose the `linux-wallpaperengine` backend instead.

## 4. Autostart on Hyprland

```lua
hl.on("hyprland.start", function()
    hl.exec_cmd("linux-wallpaperengine --screen-root HDMI-A-1 --scaling fill --fps 30 --silent <ID>")
end)
```

Use this or `waypaper --restore`, not both.

## GNOME and KDE

The original project needs a Wayland compositor with `wlr-layer-shell`, or X11. GNOME Wayland lacks layer-shell. KDE's own desktop can cover the wallpaper.

These third-party options are untested here. Read their code and issues before installing:

- [linux-wallpaperengine-kde](https://github.com/WallpaperEngineLover/linux-wallpaperengine-kde): a young fork covering KDE and GNOME (with a Shell extension)
- [wallpaper-engine-kde-plugin](https://github.com/CaptSilver/wallpaper-engine-kde-plugin): a Plasma 6 plugin

On XFCE and other X11 desktops, the desktop icon layer may hide the wallpaper.
