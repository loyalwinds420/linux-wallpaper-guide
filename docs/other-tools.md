# Other tools

Waypaper is one choice. These may suit you better.

| Tool | Session | Strength |
|---|---|---|
| [Waytrogen](https://github.com/nikolaizombie1/waytrogen) | Wayland | GUI with images, GIFs, video and scripts |
| [Variety](https://github.com/varietywalls/variety) | Many desktops | Downloads and rotates wallpapers |
| [Waypaper Engine](https://github.com/0bCdian/Waypaper-Engine) | See project | GUI aimed at theming setups; separate from Waypaper |
| [Waywallen](https://github.com/waywallen/waywallen) | Wayland desktops | Animated wallpapers |
| [nitrogen](https://github.com/l3ib/nitrogen) | X11 | Small classic picker, little recent activity |

## Waytrogen

```bash
yay -S waytrogen                 # Arch
waytrogen --restore
```

Fedora users can enable `sudo dnf copr enable nikolaizombie1/waytrogen`.

## Variety

```bash
sudo pacman -S variety
```

It fetches from sources such as Wallhaven, Unsplash, Bing and Reddit, and rotates them on a timer. The project is in maintenance mode.

## Colour theming

- [matugen](https://github.com/InioX/matugen): `matugen image ~/Pictures/a.jpg`
- [pywal](https://github.com/dylanaraps/pywal): `wal -i ~/Pictures/a.jpg`. Its last commit was in 2021.

To run either on every change, see [Waypaper hooks](waypaper.md#hooks).
