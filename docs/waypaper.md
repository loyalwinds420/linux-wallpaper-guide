# Waypaper in depth

Waypaper is by [Roman Anufriev](https://github.com/anufrievroman/waypaper). His [documentation](https://anufrievroman.gitbook.io/waypaper) is the authority when this page falls behind.

## Keyboard shortcuts

| Key | Action |
|---|---|
| `h` `j` `k` `l` | Move |
| `Enter` | Set the selected image |
| `g` / `G` | Top / bottom |
| `f` | Choose folder |
| `r` | Rebuild the thumbnail cache |
| `R` | Random wallpaper |
| `s` | Toggle subfolders |
| `.` | Toggle hidden files |
| `/` | Search |
| `?` | Help |
| `q` or `Esc` | Quit |

Remap keys in `~/.config/waypaper/keybindings.ini`. See the [keybinding docs](https://anufrievroman.gitbook.io/waypaper/keybindings).

## Command line

| Flag | Result |
|---|---|
| `--restore` | Sets your last wallpaper |
| `--random` | Sets a random one |
| `--wallpaper FILE` | Sets one file |
| `--folder DIR` | Uses one or more folders |
| `--backend NAME` | Picks a backend |
| `--monitor NAME` | Targets a monitor |
| `--fill MODE` | `fill`, `fit`, `stretch`, `center`, `tile` |
| `--config-file FILE` | Uses another config |
| `--state-file FILE` | Uses another state file |
| `--no-post-command` | Skips your hook |
| `--list` | Prints settings as JSON |
| `--zen-mode` | Shows the grid alone |

Run `waypaper --help` to see what your version supports.

## Config file

`~/.config/waypaper/config.ini`:

```ini
[Settings]
folder = ~/Pictures/walls
         ~/Pictures/photos
backend = awww
fill = Fill
subfolders = True
swww_transition_type = any
swww_transition_duration = 2
swww_transition_fps = 60
mpvpaper_sound = False
mpvpaper_options =
wallpaperengine_folder = ~/.steam/root/steamapps/workshop/content/431960
post_command =
```

The GUI can overwrite a multi-folder list if you change folders there.

## Hooks

`post_command` runs after each change and accepts `$wallpaper` and `$monitor`.

Colours with [matugen](https://github.com/InioX/matugen):

```ini
post_command = matugen image $wallpaper --source-color-index 0
```

Colours with [pywal](https://github.com/dylanaraps/pywal) (`-n` stops it setting the wallpaper):

```ini
post_command = wal -n -i $wallpaper
```

One `post_command` can hold one line. To do several things, or to theme a full desktop as well, write a script and point to it:

Save this as `~/.local/bin/on-wallpaper.sh`:

```bash
#!/usr/bin/env bash
~/.local/bin/set-wallpaper.sh "$1"
wal -n -i "$1"
```

Make it executable and set the hook:

```bash
chmod +x ~/.local/bin/on-wallpaper.sh
```

```ini
post_command = ~/.local/bin/on-wallpaper.sh $wallpaper
```

Keep hooks light. A slow one makes each change feel slow.

## Slideshow

Open the slideshow panel from the options menu, set an interval in minutes and start it. `waypaper --restore` resumes it. Packaged installs may also ship a user service:

```bash
systemctl --user enable --now waypaperd.service
```

Use the service or your own timer, not both.

## Styling

Add `stylesheet = ~/.config/waypaper/style.css` to the config, then write GTK CSS in that file:

```css
window { background-color: rgba(30, 30, 46, 0.9); }
```
