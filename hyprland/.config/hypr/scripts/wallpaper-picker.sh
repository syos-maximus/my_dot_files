#!/usr/bin/env bash
# ~/.config/hypr/scripts/wallpaper-picker.sh
set -euo pipefail

WALLDIR="${WALLPAPER_DIR:-$HOME/my_dot_files/background_images/ultrawide}"
MONITOR="${WALLPAPER_MONITOR:-DP-1}"
FIT="${WALLPAPER_FIT:-fill}"
CONF="${XDG_CONFIG_HOME:-$HOME/.config}/hypr/hyprpaper.conf"

mapfile -t files < <(find -L "$WALLDIR" -maxdepth 1 -type f \
  \( -iname '*.jpg' -o -iname '*.jpeg' -o -iname '*.png' -o -iname '*.webp' -o -iname '*.jxl' \) | sort)

if (( ${#files[@]} == 0 )); then
  notify-send "Wallpaper picker" "No images found in $WALLDIR"
  exit 1
fi

declare -A path_of=()
for f in "${files[@]}"; do
  path_of["$(basename "$f")"]="$f"
done

# rofi dmenu with image thumbnails (rofi >= 1.7, -show-icons)
choice=$(for f in "${files[@]}"; do
    printf '%s\0icon\x1f%s\n' "$(basename "$f")" "$f"
     done | rofi -dmenu -i -p "Wallpaper" -show-icons -only-match \
      -theme-str '
        window { width: 70%; }
        listview { columns: 4; lines: 3; flow: horizontal;
                   fixed-columns: true; spacing: 1.2em; }
        element { orientation: vertical; padding: 0.4em; }
        element-icon { size: calc((100% - 5em) / 4);
                       horizontal-align: 0.5; vertical-align: 0.5; }
        element-text { enabled: false; }
        element selected { border: 2px; border-color: #89b4fa; }
      ') || exit 0

img="${path_of[$choice]:-}"
[[ -n "$img" ]] || exit 1

# 1) apply immediately to the running hyprpaper
hyprctl hyprpaper wallpaper "$MONITOR, $img, $FIT" >/dev/null

# 2) persist across restarts by regenerating the (tiny) config
cp -n "$CONF" "$CONF.bak" 2>/dev/null || true
cat > "$CONF" <<EOF
wallpaper {
    monitor = $MONITOR
    path = $img
    fit_mode = $FIT
}
splash = false
EOF

