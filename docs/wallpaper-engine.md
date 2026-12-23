# Wallpaper Engine wallpapers

[Wallpaper Engine](https://store.steampowered.com/app/431960/Wallpaper_Engine) is a paid Windows app on Steam. Linux projects can read its wallpapers and draw them without emulating Windows.

## Choose a route

| Your setup | Try |
|---|---|
| wlroots Wayland, many X11 window managers | linux-wallpaperengine |
| KDE Plasma 6 | CaptSilver's plugin |
| GNOME | Waywallen, or the linux-wallpaperengine-kde fork |
| Several desktops, with a GUI | Waywallen |

The maintainer has used linux-wallpaperengine and none of the others.

## 1. Get the files

Install Wallpaper Engine through Steam and subscribe to wallpapers in the Workshop. Downloads land in `steamapps/workshop/content/431960/` inside your Steam library. Each numbered folder is one wallpaper, with a `project.json` inside.

linux-wallpaperengine looks for the assets under `steamapps/common` in the usual native, Flatpak and Snap locations. If it cannot find them:

```bash
linux-wallpaperengine --assets-dir /path/to/assets <ID>
```

## 2. Install linux-wallpaperengine

By [Almamu](https://github.com/Almamu/linux-wallpaperengine).

```bash
paru -S linux-wallpaperengine-git
```

From source (install the dependencies listed in the project's README first):

```bash
git clone --recurse-submodules https://github.com/Almamu/linux-wallpaperengine.git
cd linux-wallpaperengine
mkdir build && cd build
cmake -DCMAKE_BUILD_TYPE=Release ..
make
```

The program lands in `build/output`.

## 3. Run it

```bash
linux-wallpaperengine <ID>                                # in a window
linux-wallpaperengine --screen-root HDMI-A-1 --bg <ID>    # as wallpaper
```

One per screen:

```bash
linux-wallpaperengine \
  --scaling fill --screen-root eDP-1 --bg <ID1> \
  --scaling fit --screen-root HDMI-A-1 --bg <ID2>
```

One across several screens:

```bash
linux-wallpaperengine --screen-span HDMI-A-1,DP-2 --bg <ID>
```

## Options

| Option | Effect |
|---|---|
| `--fps N` | Frame limit |
| `--silent`, `--volume N` | Audio |
| `--noautomute` | Keeps sound on while other apps play |
| `--no-audio-processing` | Turns off audio-reactive effects |
| `--scaling MODE` | `stretch`, `fit`, `fill`, `default` |
| `--clamping MODE` | `clamp`, `border`, `repeat` |
| `--hwdec MODE` | `auto`, `nvdec-copy`, `no` |
| `--disable-mouse`, `--disable-parallax` | Turns off interaction |
| `--no-fullscreen-pause` | Keeps running behind fullscreen apps |
| `--list-properties` | Shows a wallpaper's settings |
| `--set-property name=value` | Changes one |
| `--screenshot FILE` | Saves a frame for theming tools |

## Limits

- Wayland needs `wlr-layer-shell`.
- On X11 it needs XRandr, and fails when a desktop or compositor draws the background. This includes GNOME and KDE and can affect others.
- Windows "application" wallpapers are unlikely to run.

## NVIDIA

For GLFW or OpenGL errors, the project suggests trying:

```bash
__GL_THREADED_OPTIMIZATIONS=0 linux-wallpaperengine <ID>
```

## With Waypaper

Choose the `linux-wallpaperengine` backend. Waypaper reads your Workshop folder; set `wallpaperengine_folder` in its config if yours differs.

## Autostart on Hyprland

```lua
hl.on("hyprland.start", function()
    hl.exec_cmd("linux-wallpaperengine --screen-root HDMI-A-1 --fps 30 --silent --bg <ID>")
end)
```

Use this or `waypaper --restore`, not both.

## Autostart on other desktops

Save as `~/.config/autostart/wallpaper-engine.desktop`, with your monitor and ID:

```ini
[Desktop Entry]
Type=Application
Name=Wallpaper Engine
Exec=linux-wallpaperengine --screen-root HDMI-A-1 --fps 30 --silent --bg <ID>
```

## KDE Plasma 6 plugin

[CaptSilver's plugin](https://github.com/CaptSilver/wallpaper-engine-kde-plugin) continues [catsout's](https://github.com/catsout/wallpaper-engine-kde-plugin) archived one. It needs Plasma 6 and a Vulkan 1.1 driver.

```bash
# Arch (AUR package kept by someone outside the project)
yay -S wallpaper-engine-kde-plugin-new-fork

# Fedora
sudo dnf copr enable captsilver666/wallpaper-engine-kde-plugin
sudo dnf install wallpaper-engine-kde-plugin-qt6

# either way
systemctl --user restart plasma-plasmashell.service
```

Then open the wallpaper settings, choose **Wallpaper Engine for KDE** and point its library at your Steam folder.

## Other projects

- [Waywallen](https://github.com/waywallen/waywallen): a newer dynamic wallpaper app with an AppImage and Flatpak, integrations for KDE, GNOME, Hyprland, niri, COSMIC and Sway.
- [linux-wallpaperengine-kde](https://github.com/WallpaperEngineLover/linux-wallpaperengine-kde): a fork that adds Plasma, GNOME and COSMIC support and a separate GUI. Young, so read its issues first.
- GUIs the upstream project lists: [simple-linux-wallpaperengine-gui](https://github.com/Maxnights/simple-linux-wallpaperengine-gui), [linux-wallpaper-engine](https://github.com/jagrat7/linux-wallpaper-engine), [wallpaperengine-gui](https://github.com/MikiDevLog/wallpaperengine-gui).
