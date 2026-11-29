
#!/usr/bin/env bash

URL="https://api.open-meteo.com/v1/forecast?latitude=-2.68&longitude=111.62&current=temperature_2m,weather_code,is_day&timezone=Asia%2FJakarta"

CACHE_DIR="${XDG_CACHE_HOME:-$HOME/.cache}/waybar"
CACHE="$CACHE_DIR/weather.json"
LOCK="$CACHE_DIR/weather.lock"

mkdir -p "$CACHE_DIR"

# Display cached weather immediately
if [[ -s "$CACHE" ]] && jq -e . "$CACHE" >/dev/null 2>&1; then
    cat "$CACHE"
else
    jq -cn '{text:"󰖐 --°C",tooltip:"Loading weather..."}'
fi

# Fetch fresh weather in the background
(
    exec 9>"$LOCK"
    flock -n 9 || exit 0

    DATA=$(curl -fsS --connect-timeout 3 --max-time 8 "$URL" 2>/dev/null)
    [[ -n "$DATA" ]] || exit 0

    TEMP=$(jq -r '.current.temperature_2m // empty' <<< "$DATA")
    CODE=$(jq -r '.current.weather_code // -1' <<< "$DATA")
    DAY=$(jq -r '.current.is_day // 1' <<< "$DATA")
if [[ "$DAY" == "1" ]]; then
    DAY_ICON="☀"
else
    DAY_ICON="☾"
fi


    [[ -n "$TEMP" ]] || exit 0

    case "$CODE" in
        0)
            if [[ "$DAY" == "1" ]]; then ICON="󰖙"; else ICON="󰖔"; fi
            DESCRIPTION="Clear sky"
            ;;
        1|2)
            ICON="󰖐"
            DESCRIPTION="Mainly clear or partly cloudy"
            ;;
        3)
            ICON="󰖑"
            DESCRIPTION="Overcast"
            ;;
        45|48)
            ICON="󰖒"
            DESCRIPTION="Fog"
            ;;
        51|53|55|56|57)
            ICON="󰖗"
            DESCRIPTION="Drizzle"
            ;;
        61|63|65|66|67|80|81|82)
            ICON="󰖖"
            DESCRIPTION="Rain"
            ;;
        71|73|75|77|85|86)
            ICON="󰖘"
            DESCRIPTION="Snow"
            ;;
        95|96|99)
            ICON="󰖓"
            DESCRIPTION="Thunderstorm"
            ;;
        *)
            ICON="󰖐"
            DESCRIPTION="Unknown conditions"
            ;;
    esac

    TEMP=$(printf "%.0f" "$TEMP")

    jq -cn \
        --arg text "$DAY_ICON $ICON ${TEMP}°C" \
        --arg tooltip "Pangkalan Bun: $DESCRIPTION, ${TEMP}°C" \
        '{text:$text,tooltip:$tooltip}' > "$CACHE.tmp"

    mv "$CACHE.tmp" "$CACHE"

    # Tell Waybar to refresh immediately
    pkill -RTMIN+8 -x waybar 2>/dev/null || true

) >/dev/null 2>&1 </dev/null &

exit 0
