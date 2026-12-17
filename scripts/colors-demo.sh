#!/usr/bin/env bash
set -euo pipefail

# colors-demo.sh - Muestra colores ANSI básicos.

declare -A c=(
  [rojo]="\033[31m" [verde]="\033[32m" [amarillo]="\033[33m"
  [azul]="\033[34m" [magenta]="\033[35m" [cian]="\033[36m" [blanco]="\033[37m"
)
NC="\033[0m"

for name in rojo verde amarillo azul magenta cian blanco; do
  printf "%b%-10s%b %s\n" "${c[$name]}" "$name" "$NC" "texto de ejemplo"
done
