# Linux-Scripts

Colección personal de scripts Bash para administración y práctica en Linux (Ubuntu/Debian).

> Versión mejorada y reorganizada a partir de ejercicios iniciales.

## Requisitos

- Linux (probado en Ubuntu/Debian)
- Bash 4+
- `sudo` para scripts que modifican el sistema
- Utilidades estándar: `ip`, `ps`, `df`, `tar`, `awk` (incluidas por defecto en la mayoría de distros)

## Estructura

```text
.
├── scripts/      # Scripts utilitarios
├── examples/     # Archivos de ejemplo
│   └── users.csv
├── .gitignore
└── README.md
```

## Scripts

| Script | Descripción | Uso |
|---|---|---|
| `scripts/system-info.sh` | Menú interactivo con información del sistema (SO, host/DNS, red, usuarios, memoria, disco). | `./scripts/system-info.sh` |
| `scripts/update-system.sh` | Actualiza paquetes con `apt` (muestra plan, pide confirmación, ofrece `autoremove`). | `sudo ./scripts/update-system.sh [--yes]` |
| `scripts/clean-memory.sh` | Muestra memoria/swap. Solo libera cachés si se indica explícitamente. | `sudo ./scripts/clean-memory.sh [--drop-caches]` |
| `scripts/backup-dir.sh` | Crea un respaldo `.tar.gz` con fecha y hostname de un directorio. | `./scripts/backup-dir.sh <origen> <destino>` |
| `scripts/create-users.sh` | Crea usuarios desde un CSV (`user,password,group`). Soporta modo simulación. | `sudo ./scripts/create-users.sh [--dry-run] examples/users.csv` |
| `scripts/new-script.sh` | Genera una plantilla de script Bash con `set -euo pipefail` y permisos de ejecución. | `./scripts/new-script.sh mi-script` |
| `scripts/check-dir.sh` | Verifica si un directorio existe (exit 0/1). | `./scripts/check-dir.sh /ruta/dir` |
| `scripts/motd.sh` | Muestra un banner/MOTD con datos del host. | `./scripts/motd.sh` |
| `scripts/colors-demo.sh` | Demuestra colores ANSI en terminal. | `./scripts/colors-demo.sh` |
| `scripts/sum.sh` | Suma dos números enteros (ejemplo básico). | `./scripts/sum.sh` |
| `scripts/hello.sh` | Ejemplo mínimo / verificación rápida del entorno. | `./scripts/hello.sh` |

## Uso rápido

```bash
git clone https://github.com/CyRoxG/Linux-Scripts.git
cd Linux-Scripts
chmod +x scripts/*.sh

# ejemplo
./scripts/hello.sh
./scripts/system-info.sh
```

## Ejemplos

```bash
# Respaldo de un directorio
./scripts/backup-dir.sh ~/proyecto ~/backups

# Ver usuarios que se crearían (sin aplicar cambios)
sudo ./scripts/create-users.sh --dry-run examples/users.csv

# Crear usuarios (aplica cambios)
sudo ./scripts/create-users.sh examples/users.csv

# Actualizar sistema (pide confirmación)
sudo ./scripts/update-system.sh
```

### Formato de `examples/users.csv`

```csv
user,password,group
alice,ChangeMe123!,developers
bob,ChangeMe123!,developers
# las líneas con # se ignoran
```

## Seguridad y notas

- **Revisa** cada script antes de ejecutarlo en producción.
- Los scripts que modifican el sistema requieren `sudo` y/o piden confirmación.
- `clean-memory.sh` no desactiva la swap; liberar cachés (`--drop-caches`) es opcional y puede afectar el rendimiento temporalmente.
- `create-users.sh` lee contraseñas en texto plano desde el CSV: usa `--dry-run` primero y **no** guardes contraseñas reales en el repositorio.
- `examples/users.csv` es solo un ejemplo.

## Licencia

Uso personal/educativo.
