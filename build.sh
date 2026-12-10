#!/usr/bin/env bash
# Builds the Raspberry Pi 4 and Pi 5 deployers from one shared source.
#
# src/raspberry-pi-deployer.sh holds both. Lines common to both boards are
# plain; a board's own lines sit between a marker line and '#@end':
#   #@pi4        lines only the Pi 4 deployer gets
#   #@pi5        lines only the Pi 5 deployer gets
#   #@end
# (a '#@pi4' block may be followed straight away by a '#@pi5' block that
# replaces it on the Pi 5, before the one '#@end').
#
#   bash build.sh           write Claude_Code_Raspberry_Pi_{4,5}_Deployer.sh
#   bash build.sh --check   fail if either published file differs from the source
#
# Edit the source, then run build.sh and commit the source and both outputs.
set -euo pipefail
cd "$(dirname "$0")"
SRC=src/raspberry-pi-deployer.sh

render() {  # $1 = pi4 | pi5
  awk -v board="$1" '
    /^#@end$/          { inblock = 0; keep = 1; next }
    /^#@pi[45]$/       { inblock = 1; keep = (substr($0, 3) == board); next }
    /^#@/              { print FILENAME ": " FNR ": unknown marker " $0 > "/dev/stderr"; exit 2 }
    !inblock || keep   { print }
  ' "$SRC"
}

status=0
for n in 4 5; do
  out="Claude_Code_Raspberry_Pi_${n}_Deployer.sh"
  if [[ "${1:-}" == "--check" ]]; then
    if ! render "pi$n" | cmp -s - "$out"; then
      echo "$out is not built from $SRC: run 'bash build.sh' and commit both." >&2
      status=1
    fi
  else
    render "pi$n" > "$out"
    bash -n "$out"
    echo "wrote $out"
  fi
done
exit "$status"
