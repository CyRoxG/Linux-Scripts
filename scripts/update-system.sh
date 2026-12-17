#!/usr/bin/env bash
set -euo pipefail

# update-system.sh - Actualiza paquetes en sistemas apt (Ubuntu/Debian).
# Uso: sudo ./scripts/update-system.sh [--yes]

YES=0
for arg in "$@"; do
  case "$arg" in
    -y|--yes) YES=1 ;;
    -h|--help)
      echo "Uso: sudo $0 [--yes]"; exit 0 ;;
    *) echo "Argumento no reconocido: $arg" >&2; exit 1 ;;
  esac
done

if [[ ${EUID:-$(id -u)} -ne 0 ]]; then
  echo "Este script requiere privilegios de root. Usa: sudo $0" >&2
  exit 1
fi

if ! command -v apt-get >/dev/null 2>&1; then
  echo "Este script soporta sistemas con apt-get (Ubuntu/Debian)." >&2
  exit 1
fi

export DEBIAN_FRONTEND=noninteractive

echo "==> Actualizando índice de paquetes..."
apt-get update

echo
echo "==> Paquetes actualizables:"
apt list --upgradable 2>/dev/null || true

if [[ $YES -ne 1 ]]; then
  echo
  read -r -p "¿Aplicar actualización (upgrade)? [s/N]: " ans
  [[ "$ans" =~ ^[sS]$ ]] || { echo "Cancelado."; exit 0; }
fi

echo "==> Aplicando upgrade..."
apt-get -y upgrade

echo
read -r -p "¿Ejecutar autoremove de paquetes huérfanos? [s/N]: " ar
if [[ "$ar" =~ ^[sS]$ ]]; then
  apt-get -y autoremove
fi

echo "==> Listo."
if [[ -f /var/run/reboot-required ]]; then
  echo "AVISO: el sistema requiere reinicio (/var/run/reboot-required)."
fi
