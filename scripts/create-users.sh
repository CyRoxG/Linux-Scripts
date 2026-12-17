#!/usr/bin/env bash
set -euo pipefail

# create-users.sh - Crea usuarios desde un CSV: user,password,group
# Uso: sudo ./scripts/create-users.sh [--dry-run] examples/users.csv

DRYRUN=0
FILE=""

for arg in "$@"; do
  case "$arg" in
    -n|--dry-run) DRYRUN=1 ;;
    -h|--help)
      echo "Uso: sudo $0 [--dry-run] <archivo.csv>"
      echo "Formato CSV: user,password,group  (líneas con # se ignoran)"
      exit 0 ;;
    *) FILE="$arg" ;;
  esac
done

if [[ -z "$FILE" ]]; then echo "Falta el archivo CSV. Usa --help." >&2; exit 1; fi
if [[ ! -r "$FILE" ]]; then echo "No se puede leer: $FILE" >&2; exit 1; fi
if [[ ${EUID:-$(id -u)} -ne 0 && $DRYRUN -ne 1 ]]; then
  echo "Requiere root (o usa --dry-run)." >&2; exit 1
fi

is_valid() { [[ "$1" =~ ^[a-z_][a-z0-9_-]{0,31}$ ]]; }

ensure_group() {
  local g="$1"
  if getent group "$g" >/dev/null; then return 0; fi
  if [[ $DRYRUN -eq 1 ]]; then echo "[dry-run] crear grupo: $g"; return 0; fi
  if command -v groupadd >/dev/null 2>&1; then groupadd -- "$g"
  else addgroup -- "$g"; fi
}

create_one() {
  local user="$1" pass="$2" group="$3"
  if ! is_valid "$user"; then echo "SKIP usuario inválido: $user" >&2; return 0; fi
  if ! is_valid "$group"; then echo "SKIP grupo inválido: $group" >&2; return 0; fi
  if [[ -z "$pass" ]]; then echo "SKIP contraseña vacía para: $user" >&2; return 0; fi

  ensure_group "$group"

  if id "$user" >/dev/null 2>&1; then
    echo "EXISTE  $user (sin cambios)"
    return 0
  fi

  if [[ $DRYRUN -eq 1 ]]; then
    echo "[dry-run] crear usuario: $user (grupo: $group)"
    return 0
  fi

  if command -v useradd >/dev/null 2>&1; then
    useradd -m -g "$group" -s /bin/bash -- "$user"
  else
    adduser --disabled-password --gecos "" --ingroup "$group" -- "$user"
  fi
  echo "${user}:${pass}" | chpasswd
  echo "CREADO  $user (grupo: $group)"
}

echo "==> Procesando: $FILE (dry-run=$DRYRUN)"
while IFS=, read -r user pass group _rest || [[ -n "${user:-}" ]]; do
  # limpiar CR/espacios
  user="${user//$'\r'/}"; pass="${pass//$'\r'/}"; group="${group//$'\r'/}"
  user="$(echo -n "$user" | xargs)"; group="$(echo -n "$group" | xargs)"
  [[ -z "$user" || "$user" == \#* ]] && continue
  [[ "$user" == "user" && "$pass" == "password" ]] && continue  # encabezado
  create_one "$user" "$pass" "${group:-users}"
done < "$FILE"

echo "==> Fin."
