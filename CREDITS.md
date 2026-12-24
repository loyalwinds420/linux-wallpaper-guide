# Credits

Other people built the software in this guide, and gave it away. This page names them and says what each project does well. If you find one useful, star it, report bugs with care, translate it or sponsor its maintainer.

Names come from each project's README, licence file and commit history, checked in December 2026. Commit counts miss reviewers, testers, packagers and many translators. Open a pull request to fix an omission.

## The picker

**[Waypaper](https://github.com/anufrievroman/waypaper)** by Roman Anufriev (`anufrievroman`), GPL-3.0-or-later. Roman gave a dozen backends one small, keyboard-friendly window, and documents it with care. Frequent committers include `Im-shamo`, `nikolaizombie1`, Kritagya Bhattarai (`CalfMoon`) and `louzt`. The project thanks `metak` for the AUR packages and Basil Keeler for the Nix package.

## Wayland backends

- **[awww](https://codeberg.org/LGFae/awww)** (formerly [swww](https://github.com/LGFae/swww)) by LGFae, GPL-3.0. Smooth animated transitions, controlled while the daemon runs.
- **[swaybg](https://github.com/swaywm/swaybg)**, MIT. Drew DeVault, Simon Ser, Manuel Stoeckl and others made a small tool that other projects build on.
- **[hyprpaper](https://github.com/hyprwm/hyprpaper)** by Vaxry, Mihai Fufezan and Hypr Development, BSD-3-Clause. Per-monitor wallpapers with fast switching over IPC.
- **[mpvpaper](https://github.com/GhostNaN/mpvpaper)** by GhostNaN, GPL-3.0. It puts the whole of mpv behind your windows. GhostNaN credits glpaper and swaybg for the starting code.
- **[gSlapper](https://github.com/Nomadcxx/gSlapper)** by Nomadcxx, GPL-3.0. A GStreamer take on video wallpapers, with transitions and socket control.

## X11 and multi-platform backends

- **[feh](https://github.com/derf/feh)**, begun by Tom Gilbert and maintained by Birte Kristina Friesel, MIT-style licence. A dependable image viewer and wallpaper setter for over two decades.
- **[xwallpaper](https://github.com/stoeckmann/xwallpaper)** by Tobias Stoeckmann, ISC. Minimal, with close attention to security and sandboxing.
- **[wallutils](https://github.com/xyproto/wallutils)** by Alexander F. Rødseth (`xyproto`), BSD-3-Clause. Covers many desktops and adds timed wallpapers.

## Wallpaper Engine on Linux

- **[linux-wallpaperengine](https://github.com/Almamu/linux-wallpaperengine)** by Alexis Maiquez (`Almamu`), GPL-3.0, with contributors such as `vaxerski` and `Hynak`. Rebuilding a closed renderer in the open is a large feat. The project thanks [RePKG](https://github.com/notscuffed/repkg) and [RenderDoc](https://github.com/baldurk/renderdoc).
- **[linux-wallpaperengine-kde](https://github.com/WallpaperEngineLover/linux-wallpaperengine-kde)** by `WallpaperEngineLover`, a GPL-3.0 fork of Almamu's work with detailed notes on matching the Windows behaviour.
- **[wallpaper-engine-kde-plugin](https://github.com/catsout/wallpaper-engine-kde-plugin)** by `catsout`, GPL-2.0. The original Plasma plugin, now archived.
- **[CaptSilver's continuation](https://github.com/CaptSilver/wallpaper-engine-kde-plugin)** by David Goree, GPL-2.0. He carried the plugin to Plasma 6 and packages it for several distros.
- **[Waywallen](https://github.com/waywallen/waywallen)** by `hypengw` and contributors including `Wehrwolfmann`, MIT. The catsout repo points here as its new home.

## Desktop video wallpapers

- **[Hanabi](https://github.com/jeffshee/gnome-ext-hanabi)** by Jeff Shee, GPL-3.0, with work from Rafał Dzięgiel and translators on Weblate. It brings video wallpapers to GNOME.
- **[Smart Video Wallpaper Reborn](https://github.com/luisbocanegra/plasma-smart-video-wallpaper-reborn)** by Luis Bocanegra, GPL-2.0. Thoughtful pause, blur and battery options for Plasma 6.
- **[Hidamari](https://github.com/jeffshee/hidamari)** by Jeff Shee, GPL-3.0. A standalone video and web page wallpaper app for GNOME, alongside his Hanabi extension.

## Desktops and their documentation

- The Xfce team, for xfdesktop and its clear preferences guide, and Alexander Schwinn for releasing xfdesktop 4.20.
- The GNOME documentation team, for the user help and the System Administration Guide.
- The KDE community, for Plasma and its scripting guide. Dan Leinir Turthra Jensen wrote `plasma-apply-wallpaperimage` (LGPL-2.0-only).
- The openSUSE Xfce packagers, for the Wayland monitor name patch.
- Michael Webster and the Linux Mint team, for Cinnamon 6.8's per-monitor background daemon, which finally gives each screen its own wallpaper.
- The MATE team, for keeping the GNOME 2 background tools alive, and KeremSoke for the per-monitor work in the 1.29 series.
- Hong Jen Yee (PCMan), who started PCManFM, and `tsujan` and the LXQt team, who keep PCManFM-Qt's desktop and slideshow going.
- Joshua Strobl, David Mohammed and the Buddies of Budgie, for carrying Budgie to Wayland. David wrote the swaybg background handling.
- Ashley Wulber, Michael Aaron Murphy, Ian Douglas Scott and System76, for cosmic-bg and its readable config files. Ashley added the light and dark wallpapers.

## Other tools

- **[Waytrogen](https://github.com/nikolaizombie1/waytrogen)** by `nikolaizombie1`, public domain (Unlicense). A clean Wayland picker in the spirit of nitrogen.
- **[Variety](https://github.com/varietywalls/variety)** by Peter Levi and James Lu, GPL-3.0. Years of work on downloading and rotating wallpapers.
- **[Waypaper Engine](https://github.com/0bCdian/Waypaper-Engine)** by Diego Parra (`0bCdian`), GPL-3.0. A separate project from Waypaper, built for theming setups.
- **[nitrogen](https://github.com/l3ib/nitrogen)** by Dave Foster and others, GPL-2.0. The classic X11 picker.
- **[matugen](https://github.com/InioX/matugen)** by InioX, GPL-2.0. Builds Material You colour schemes from your wallpaper.
- **[pywal](https://github.com/dylanaraps/pywal)** by Dylan Araps, MIT. It made wallpaper-based colour schemes popular.

## Also

- The [mpv](https://mpv.io) developers, whose player powers several tools above.
- The Wallpaper Engine developers, and the Workshop artists whose work people enjoy on it.
- Ken VanDine, for his guide to GNOME slideshow XML.
- Misko_2083, mint4all and ToZ on the Xfce forum, for the `xfconf-query` scripts.
- `TobiZog`, for Cinnamon Dynamic Wallpaper.
- The Variety contributors, whose wallpaper script showed how to update COSMIC's files in place.
- Gianluca Masci, for the per-monitor GNOME proof of concept.
- Joerg Fischer, Nate Graham, Harald Sitter and Vlad Zahorodnii, for reporting and explaining KDE bug 511377.
- DoctorX, Danny_Barron and Uncle_Spellbinder on the CachyOS forum, for spotting the Plasma 6.6 tiling change.
- Hardik Pandya, author of the stop-slop writing rules used to edit this guide.
- Drafted with help from Claude, an AI model by Anthropic.
