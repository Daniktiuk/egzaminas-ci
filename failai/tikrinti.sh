#!/usr/bin/env bash
# Tikrina, ar nurodytas failas egzistuoja.
if [[ $# -ne 1 ]]; then
    echo "Naudojimas: $0 FAILAS" >&2
    exit 2
fi

if [[ ! -f "$1" ]]; then
    echo "Failas nerastas: $1" >&2
    exit 1
fi

echo "Failas rastas: $1"
