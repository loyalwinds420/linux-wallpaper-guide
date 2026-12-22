# Install Waypaper

Waypaper is the picker. A separate "backend" draws the wallpaper.

## Arch, CachyOS, EndeavourOS, Manjaro

```bash
paru -S waypaper      # or: yay -S waypaper
```

## Fedora

```bash
sudo dnf copr enable lionheartp/Hyprland
sudo dnf install waypaper
```

This is a third-party repository.

## NixOS

Add the `waypaper` package to your configuration.

## Other distros (Debian, Ubuntu, Mint, openSUSE)

Install `pipx` with your package manager, then:

```bash
pipx install waypaper
```

If the build fails on GTK bindings, install your distro's PyGObject package (`python3-gi` on Debian and Ubuntu) and run `pipx install --system-site-packages waypaper`.

On openSUSE, install `python313-pycairo-devel` and `python313-gobject-devel` first.

## Restore your wallpaper at login

GNOME, KDE, XFCE, Cinnamon, MATE, LXQt and Budgie:

```bash
mkdir -p ~/.config/autostart
cp config/waypaper-restore.desktop ~/.config/autostart/
```

If you installed with pipx and nothing happens at login, replace `waypaper` in that file with the full path from `which waypaper`.

Hyprland 0.55 or newer (`~/.config/hypr/hyprland.lua`):

```lua
hl.on("hyprland.start", function()
    hl.exec_cmd("waypaper --restore")
end)
```

Hyprland 0.54 or older (`hyprland.conf`): `exec-once = waypaper --restore`

Sway or i3: `exec waypaper --restore`

The awww backend needs `awww-daemon` running, so start it at login too.
