#!/usr/bin/env bash
set -euo pipefail

# backup-dir.sh - Crea un respaldo tar.gz de un directorio.
# Uso: ./scripts/backup-dir.sh <origen> <destino>

usage() { echo "Uso: $0 <directorio_origen> <directorio_destino>"; }

if [[ ${1:-} == "-h" || ${1:-} == "--help" ]]; then usage; exit 0; fi
if [[ $# -ne 2 ]]; then usage; exit 1; fi

SRC="$1"
DST="$2"

if [[ ! -d "$SRC" ]]; then
  echo "Error: el directorio origen no existe: $SRC" >&2
  exit 1
fi

mkdir -p "$DST"

base="$(basename "$(realpath "$SRC")")"
stamp="$(date +%Y%m%d-%H%M%S)"
host="$(hostname -s 2>/dev/null || echo host)"
out="$DST/${base}-${host}-${stamp}.tar.gz"

echo "==> Creando respaldo: $out"
tar -czpf "$out" -C "$(dirname "$(realpath "$SRC")")" "$base"

echo "==> Respaldo creado:"
ls -lh "$out"
