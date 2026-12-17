#!/usr/bin/env bash
# Skaičiuoja parkavimo kainą eurais pagal stovėjimo minutes.
if [[ $# -ne 1 ]]; then
    echo "Naudojimas: $0 MINUTES" >&2
    exit 2
fi

if [[ $1 -lt 30 ]]; then
    echo 0
elif [[ $1 -le 120 ]]; then
    echo 2
else
    echo 5
fi
