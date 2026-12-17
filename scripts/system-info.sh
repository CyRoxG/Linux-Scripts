#!/usr/bin/env bash
set -euo pipefail

# system-info.sh - Muestra información básica del sistema en un menú interactivo.

RED="\033[01;31m"; GREEN="\033[01;32m"; YELLOW="\033[01;33m"; CYAN="\033[01;36m"; NC="\033[00m"

pause() {
  local msg="${1:-Presiona [Enter] para continuar...}"
  read -r -p "$msg" _
}

header() {
  echo -e "${CYAN}---------------------------------------------------------------${NC}"
  echo -e "  $*"
  echo -e "${CYAN}---------------------------------------------------------------${NC}"
}

need_cmd() {
  command -v "$1" >/dev/null 2>&1
}

os_info() {
  header "Sistema operativo"
  echo "Kernel    : $(uname -srmo)"
  if need_cmd lsb_release; then
    lsb_release -a 2>/dev/null || true
  elif [[ -r /etc/os-release ]]; then
    cat /etc/os-release
  fi
  echo "Uptime    : $(uptime -p 2>/dev/null || uptime)"
  pause
}

host_info() {
  header "Hostname y DNS"
  echo "Hostname : $(hostname -s 2>/dev/null || hostname)"
  echo "FQDN     : $(hostname -f 2>/dev/null || echo 'n/d')"
  echo "IPs      : $(hostname -I 2>/dev/null || echo 'n/d')"
  echo
  echo "DNS:"
  if [[ -r /etc/resolv.conf ]]; then
    awk '/^nameserver/{print "  - "$2}' /etc/resolv.conf
  else
    echo "  n/d"
  fi
  pause
}

net_info() {
  header "Red"
  if need_cmd ip; then
    echo "[Interfaces / IPs]"
    ip -brief address show
    echo
    echo "[Rutas]"
    ip route show
  else
    echo "Comando 'ip' no disponible."
  fi
  pause
}

user_info() {
  local mode="$1"
  case "$mode" in
    who)
      header "Usuarios conectados"
      who -H || true
      ;;
    last)
      header "Últimos inicios de sesión"
      last -n 15 2>/dev/null || echo "Comando 'last' no disponible."
      ;;
  esac
  pause
}

mem_info() {
  header "Memoria"
  free -h || true
  echo
  echo "[Top 5 procesos por memoria]"
  ps aux --sort=-%mem | head -n 6
  pause
}

disk_info() {
  header "Disco"
  df -hT -x tmpfs -x devtmpfs || df -h
  pause
}

show_menu() {
  clear
  echo -e "${GREEN}==============================${NC}"
  echo -e "${GREEN}   INFORMACIÓN DEL SISTEMA    ${NC}"
  echo -e "${GREEN}==============================${NC}"
  echo "1) Sistema operativo"
  echo "2) Hostname y DNS"
  echo "3) Red"
  echo "4) Usuarios conectados"
  echo "5) Últimos inicios de sesión"
  echo "6) Memoria y procesos"
  echo "7) Disco"
  echo "8) Salir"
  echo
}

main() {
  while true; do
    show_menu
    read -r -p "Elige una opción [1-8]: " opt
    case "$opt" in
      1) os_info ;;
      2) host_info ;;
      3) net_info ;;
      4) user_info who ;;
      5) user_info last ;;
      6) mem_info ;;
      7) disk_info ;;
      8) echo "Bye."; exit 0 ;;
      *) echo -e "${YELLOW}Opción inválida.${NC}"; pause ;;
    esac
  done
}

main "$@"
