#!/usr/bin/env bash
set -euo pipefail

# motd.sh - Muestra un banner simple con información del sistema.

RED="\033[01;31m"; YELLOW="\033[01;33m"; WHITE="\033[01;37m"; NC="\033[00m"

cpu_model() { awk -F: '/model name/ {gsub(/^ +/,"",$2); print $2; exit}' /proc/cpuinfo 2>/dev/null || echo "n/d"; }
mem_field() { awk -v k="$1" '$1==k {print $2" "$3; exit}' /proc/meminfo 2>/dev/null || echo "n/d"; }

echo -e "${RED}==============================================${NC}"
echo -e "${WHITE}  Bienvenido ${YELLOW}${USER:-user}${WHITE} @ $(hostname -s 2>/dev/null || hostname)${NC}"
echo -e "${RED}==============================================${NC}"
echo -e "Fecha   : $(date)"
echo -e "Kernel  : $(uname -srmo)"
echo -e "Uptime  : $(uptime -p 2>/dev/null || uptime)"
echo -e "CPU     : $(cpu_model)"
echo -e "RAM     : total $(mem_field 'MemTotal:') | libre $(mem_field 'MemAvailable:')"
echo -e "Swap    : total $(mem_field 'SwapTotal:') | libre $(mem_field 'SwapFree:')"
echo -e "Disco / : $(df -h / | awk 'NR==2{print $3" usados de "$2" ("$5")"}')"
echo -e "${NC}"
