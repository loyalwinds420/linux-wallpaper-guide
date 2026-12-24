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
    *COSMIC*)
        # cosmic-bg 1.12 keeps one config per theme mode; older releases read
        # the shared one. Point the "all displays" entry at the image in all
        # three, keeping its other settings (fit, slideshow timer) if it exists.
        esc=${img//\\/\\\\}
        esc=${esc//\"/\\\"}
        base=${XDG_CONFIG_HOME:-$HOME/.config}/cosmic
        for id in com.system76.CosmicBackground.Dark com.system76.CosmicBackground.Light com.system76.CosmicBackground; do
            dir=$base/$id/v1
            mkdir -p "$dir"
            if [[ -f $dir/all ]] && grep -q '^ *source: ' "$dir/all"; then
                ESC=$esc awk '/^ *source: /{print "    source: Path(\"" ENVIRON["ESC"] "\"),"; next} {print}' \
                    "$dir/all" > "$dir/all.tmp"
            else
                printf '(\n    output: "all",\n    source: Path("%s"),\n    rotation_frequency: 900,\n)\n' \
                    "$esc" > "$dir/all.tmp"
            fi
            mv "$dir/all.tmp" "$dir/all"
            printf 'true\n' > "$dir/same-on-all"
        done ;;
    *)
        echo "Unsupported desktop: '$desktop'. Use a Waypaper backend instead." >&2
        exit 1 ;;
esac
