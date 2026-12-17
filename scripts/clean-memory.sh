#!/usr/bin/env bash
set -euo pipefail

# clean-memory.sh - Muestra estado de memoria y opcionalmente libera cachés.
# Uso: sudo ./scripts/clean-memory.sh [--drop-caches]

DROP=0
for arg in "$@"; do
  case "$arg" in
    --drop-caches) DROP=1 ;;
    -h|--help) echo "Uso: sudo $0 [--drop-caches]"; exit 0 ;;
    *) echo "Argumento no reconocido: $arg" >&2; exit 1 ;;
  esac
done

echo "==> Memoria antes:"
free -h
echo

if [[ $DROP -ne 1 ]]; then
  echo "Modo seguro: no se modificó nada."
  echo "Para liberar pagecache/dentries/inodes (uso avanzado): sudo $0 --drop-caches"
  exit 0
fi

if [[ ${EUID:-$(id -u)} -ne 0 ]]; then
  echo "Se requiere root para --drop-caches." >&2
  exit 1
fi

echo "ADVERTENCIA: soltar cachés puede degradar el rendimiento temporalmente."
echo "NO se desactiva la swap (hacerlo puede causar OOM)."
read -r -p "¿Continuar? [s/N]: " ans
[[ "$ans" =~ ^[sS]$ ]] || { echo "Cancelado."; exit 0; }

sync
echo 3 > /proc/sys/vm/drop_caches

echo
echo "==> Memoria después:"
free -h
