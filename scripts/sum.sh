#!/usr/bin/env bash
set -euo pipefail

# sum.sh - Suma dos números enteros.

read -r -p "Primer número: " a
read -r -p "Segundo número: " b

if ! [[ "$a" =~ ^-?[0-9]+$ && "$b" =~ ^-?[0-9]+$ ]]; then
  echo "Error: ingresa enteros válidos." >&2
  exit 1
fi

echo "$a + $b = $((a + b))"
