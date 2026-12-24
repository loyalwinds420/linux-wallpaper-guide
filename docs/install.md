# Install Waypaper

Waypaper is the picker. A separate [backend](backends.md) draws the wallpaper, so install one of each.

## Packages

**Arch, CachyOS, EndeavourOS, Manjaro**

```bash
paru -S waypaper      # or: yay -S waypaper
```

**Fedora** (third-party repository)

```bash
sudo dnf copr enable lionheartp/Hyprland
sudo dnf install waypaper
```

**NixOS:** add the `waypaper` package to your configuration.

## With pipx

This route works on Debian, Ubuntu, Mint, openSUSE, Fedora and others. The Waypaper docs name it as the one officially maintained package.

```bash
pipx install waypaper
```

Install `pipx` from your package manager first. If the install or first run fails:

| Problem | Fix |
|---|---|
| GTK or `gi` errors | Install `python3-gi`, `python3-gobject` or `python-gobject`, then `pipx install --system-site-packages waypaper` |
| cairo errors | Install your distro's pycairo or cairo-gobject development package (Fedora: `cairo-gobject-devel`) |
| openSUSE | Install `python313-pycairo-devel` and `python313-gobject-devel` first |

## macOS

```bash
brew install gtk+3 pygobject3 pipx
pipx install waypaper
```

## Dependencies

PyGObject, `imageio`, `imageio-ffmpeg`, `screeninfo`, `platformdirs` and a backend (none needed with `backend = none`). The `mpvpaper` backend also needs `socat`.

## Check it works

```bash
waypaper --version
./scripts/check-setup.sh     # from the root of this repo
```

## Restore your wallpaper at login

GNOME, KDE, XFCE, MATE, LXQt, Budgie and COSMIC (from the root of this repo). Skip this on Cinnamon, which restores its own wallpaper and ignores requests in the first seconds after login:

```bash
mkdir -p ~/.config/autostart
cp config/waypaper-restore.desktop ~/.config/autostart/
```

With pipx, if nothing happens at login, replace `waypaper` in that file with the full path from `which waypaper`.

Hyprland 0.55 or newer (`~/.config/hypr/hyprland.lua`):

```lua
hl.on("hyprland.start", function()
    hl.exec_cmd("awww-daemon")   -- for the awww backend
    hl.exec_cmd("waypaper --restore")
end)
```

Hyprland 0.54 or older (`hyprland.conf`): `exec-once = waypaper --restore`

Sway or i3: `exec waypaper --restore`

## Uninstall

```bash
paru -Rns waypaper      # or: pipx uninstall waypaper
rm -f ~/.config/autostart/waypaper-restore.desktop ~/.local/bin/set-wallpaper.sh
rm -r ~/.config/waypaper      # deletes your settings
```
