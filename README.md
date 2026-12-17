# linux-scripts

Colección personal de scripts Bash para administración y práctica en Linux (Ubuntu/Debian).  
Versión mejorada y reorganizada a partir de mis ejercicios iniciales.

## Estructura

```text
.
├── scripts/      # Scripts utilitarios
├── examples/     # Archivos de ejemplo (CSV, etc.)
└── README.md
```

## Scripts

| Script | Descripción | Uso |
|---|---|---|
| `scripts/system-info.sh` | Menú interactivo con información del sistema (SO, red, memoria, usuarios). | `./scripts/system-info.sh` |
| `scripts/update-system.sh` | Actualiza paquetes con `apt` (muestra plan y pide confirmación). | `sudo ./scripts/update-system.sh` |
| `scripts/clean-memory.sh` | Muestra memoria/swap y opcionalmente libera cachés (con confirmación). | `sudo ./scripts/clean-memory.sh` |
| `scripts/backup-dir.sh` | Crea un respaldo `.tar.gz` con fecha de un directorio. | `./scripts/backup-dir.sh <origen> <destino>` |
| `scripts/create-users.sh` | Crea usuarios desde un CSV (`user,password,group`). Soporta `--dry-run`. | `sudo ./scripts/create-users.sh examples/users.csv` |
| `scripts/new-script.sh` | Genera una plantilla de script Bash con permisos de ejecución. | `./scripts/new-script.sh mi-script` |
| `scripts/check-dir.sh` | Verifica si un directorio existe. | `./scripts/check-dir.sh /ruta/dir` |
| `scripts/motd.sh` | Muestra un banner/MOTD con datos del host. | `./scripts/motd.sh` |
| `scripts/colors-demo.sh` | Demuestra colores ANSI en terminal. | `./scripts/colors-demo.sh` |
| `scripts/sum.sh` | Suma dos números (ejemplo básico). | `./scripts/sum.sh` |

## Requisitos

- Bash 4+
- Ubuntu/Debian para scripts que usan `apt` / `addgroup`
- Algunos scripts requieren `sudo` (se indica en la tabla)

## Uso rápido

```bash
git clone <TU_REPO>
cd linux-scripts
chmod +x scripts/*.sh
./scripts/system-info.sh
```

## Notas

- Revisa cada script antes de ejecutarlo en producción.
- Los scripts que modifican el sistema piden confirmación o requieren `sudo` explícito.
- `examples/users.csv` es solo un ejemplo; no uses contraseñas reales ahí.
