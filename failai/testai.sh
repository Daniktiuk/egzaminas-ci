#!/usr/bin/env bash

KLAIDA=0

# Esamas failas – kodas 0
KODAS=0
./tikrinti.sh tikrinti.sh >/dev/null || KODAS=$?
if [[ $KODAS -eq 0 ]]; then
  echo "✅ esamas failas: kodas $KODAS"
else
  echo "❌ esamas failas: laukta 0, gauta $KODAS"
  KLAIDA=$((KLAIDA + 1))
fi

# Neegzistuojantis failas – kodas 1
KODAS=0
./tikrinti.sh nera.txt 2>/dev/null || KODAS=$?
if [[ $KODAS -eq 1 ]]; then
  echo "✅ neegzistuojantis failas: kodas $KODAS"
else
  echo "❌ neegzistuojantis failas: laukta 1, gauta $KODAS"
  KLAIDA=$((KLAIDA + 1))
fi

# Be argumento – kodas 2
KODAS=0
./tikrinti.sh 2>/dev/null || KODAS=$?
if [[ $KODAS -eq 2 ]]; then
  echo "✅ be argumento: kodas $KODAS"
else
  echo "❌ be argumento: laukta 2, gauta $KODAS"
  KLAIDA=$((KLAIDA + 1))
fi

if [[ $KLAIDA -eq 0 ]]; then
  echo "Bash patikros pavyko"
  exit 0
else
  exit 1
fi
