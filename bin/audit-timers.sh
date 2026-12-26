#!/usr/bin/env sh
set -eu
FILE="${1:?yaml file required}"
CAP="${MAX_LINES:-50}"
awk -F': ' -v cap="$CAP" '
  /^[a-zA-Z0-9_-]+:/ {
    if (++n > cap) exit
    print $1 "=" $2
  }
' "$FILE"