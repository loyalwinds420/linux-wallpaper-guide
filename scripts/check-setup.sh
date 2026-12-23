#!/usr/bin/env bash
# Print what a bug report needs. Reads only, changes nothing.
distro=unknown
# shellcheck source=/dev/null
[[ -r /etc/os-release ]] && distro=$(. /etc/os-release && echo "$PRETTY_NAME")
echo "Distro:   $distro"
echo "Kernel:   $(uname -r)"
echo "Session:  ${XDG_SESSION_TYPE:-unknown}"
echo "Desktop:  ${XDG_CURRENT_DESKTOP:-unknown}"
if command -v lspci >/dev/null; then
    lspci | grep -Ei 'vga|3d|display' | sed 's/^/GPU:      /'
fi
echo
for tool in waypaper awww swaybg hyprpaper mpvpaper gslapper feh xwallpaper \
            setwallpaper linux-wallpaperengine socat; do
    if command -v "$tool" >/dev/null; then
        printf '%-24s found\n' "$tool"
    else
        printf '%-24s missing\n' "$tool"
    fi
done
