#!/usr/bin/env bash

set -u

SCRIPT="./kaina.sh"

if [ ! -f "$SCRIPT" ]; then
  echo "Klaida: nerastas $SCRIPT"
  exit 1
fi
 
check_case() {
  local mode="$1"
  local arg_val="$2"
  local expected="$3"
  local actual
  local rc
 
  if [ "$mode" = "no_arg" ]; then
    actual="$("$SCRIPT" 2>&1)"
    rc=$?
  else
    actual="$("$SCRIPT" "$arg_val" 2>&1)"
    rc=$?
  fi
 
  if [ "$rc" -ne 0 ]; then
    echo "Klaida: $SCRIPT ($mode: '$arg_val') baige darba su kodu $rc. Isvestis: $actual"
    exit 1
  fi
 
  if [ "$actual" != "$expected" ]; then
    echo "Klaida: kai argumentas '$arg_val' ($mode), tiketasi '$expected', gauta '$actual'"
    exit 1
  fi
}
 
check_case "no_arg" "" "0"
check_case "arg" "0" "0"
check_case "arg" "30" "30"
check_case "arg" "31" "31"
check_case "arg" "120" "120"
check_case "arg" "121" "121"
 
echo "Kainos patikros pavyko"
exit 0


