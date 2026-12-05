#!/usr/bin/env bash
# Leer la lista actual de layouts en X11 (ej: "latam,us,br,ru")
raw=$(setxkbmap -query | awk '/layout:/ {print $2}')
IFS=',' read -ra layouts <<< "$raw"

# Si no están los 4 cargados, inicializarlos
if [ "${#layouts[@]}" -lt 4 ]; then
    layouts=("latam" "us" "br" "ru")
    setxkbmap -layout "latam,us,br,ru" -option "" -option "grp:alt_shift_toggle"
fi

if [ "$1" = "next" ]; then
    # Mover el primer elemento al final (rotación circular exacta)
    rotated=("${layouts[@]:1}" "${layouts[0]}")
    joined=$(IFS=,; echo "${rotated[*]}")
    setxkbmap -layout "$joined" -option "" -option "grp:alt_shift_toggle"
    current="${rotated[0]}"
else
    # Si cambiaste con Alt+Shift, detectar grupo activo por LED mask o usar layouts[0]
    mask=$(xset q | awk '/LED mask:/ {print $10}')
    idx=$(( (16#$mask >> 12) & 3 ))
    current="${layouts[$idx]:-${layouts[0]}}"
fi

caps=""
if xset q | grep -q "Caps Lock:   on"; then
    caps=" %{F#ff003c}A%{F-}"
fi

echo "%{F#ff003c} %{F#c5d1d9}${current}${caps}"
