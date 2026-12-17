#!/usr/bin/env bash
set -euo pipefail

# hello.sh - Ejemplo mínimo.

echo "Hola ${USER:-mundo} desde $(hostname -s 2>/dev/null || hostname)."
