#!/usr/bin/env bash
set -euo pipefail

# check-dir.sh - Verifica si un directorio existe.
# Uso: ./scripts/check-dir.sh /ruta/al/directorio

if [[ $# -ne 1 ]]; then
  echo "Uso: $0 <ruta_directorio>" >&2
  exit 1
fi

dir="$1"
if [[ -d "$dir" ]]; then
  echo "OK: el directorio existe: $dir"
  exit 0
else
  echo "NO: el directorio no existe: $dir"
  exit 1
fi
