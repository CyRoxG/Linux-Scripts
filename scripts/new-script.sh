#!/usr/bin/env bash
set -euo pipefail

# new-script.sh - Genera una plantilla de script Bash.
# Uso: ./scripts/new-script.sh nombre-script

if [[ $# -ne 1 || "${1:-}" == "-h" || "${1:-}" == "--help" ]]; then
  echo "Uso: $0 <nombre-script (sin .sh)>" >&2
  exit 1
fi

name="$1"
name="${name%.sh}"
file="${name}.sh"

if [[ -e "$file" ]]; then
  echo "Error: ya existe $file" >&2; exit 1
fi

cat > "$file" <<'TPL'
#!/usr/bin/env bash
set -euo pipefail

usage() {
  echo "Uso: $0 [opciones]"
}

main() {
  echo "TODO: implementar"
}

main "$@"
TPL

chmod u+x "$file"
echo "Creado: $file"
echo "Edita con: ${EDITOR:-nano} $file"
