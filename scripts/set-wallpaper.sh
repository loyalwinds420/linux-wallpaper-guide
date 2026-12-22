#!/usr/bin/env bash
# Apply an image using the desktop's own wallpaper setting.
set -euo pipefail

if [[ $# -ne 1 || ! -f $1 ]]; then
    echo "usage: set-wallpaper.sh /path/to/image" >&2
    exit 1
fi

img=$(realpath "$1")
uri=$(python3 -c 'import pathlib, sys; print(pathlib.Path(sys.argv[1]).as_uri())' "$img")
desktop=${XDG_CURRENT_DESKTOP:-}

case ${desktop^^} in
    *CINNAMON*)
        gsettings set org.cinnamon.desktop.background picture-uri "$uri" ;;
    *MATE*)
        gsettings set org.mate.background picture-filename "$img" ;;
    *GNOME*|*BUDGIE*|*UNITY*)
        gsettings set org.gnome.desktop.background picture-uri "$uri"
        gsettings set org.gnome.desktop.background picture-uri-dark "$uri" 2>/dev/null || true ;;
    *KDE*)
        plasma-apply-wallpaperimage "$img" ;;
    *XFCE*)
        props=$(xfconf-query -c xfce4-desktop -l | grep '/last-image$') || {
            echo "Set a wallpaper once in Desktop Settings, then retry." >&2
            exit 1
        }
        while IFS= read -r prop; do
            xfconf-query -c xfce4-desktop -p "$prop" -s "$img"
        done <<< "$props" ;;
    *LXQT*)
        pcmanfm-qt --set-wallpaper="$img" ;;
    *)
        echo "Unsupported desktop: '$desktop'. Use a Waypaper backend instead." >&2
        exit 1 ;;
esac
