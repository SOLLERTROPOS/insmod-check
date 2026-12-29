#!/bin/sh
# insmod-check: three checks before loading a kernel module by hand.
# 1. vermagic matches the running kernel
# 2. module signature state
# 3. dependencies already present
set -u
mod="$1"
[ -f "$mod" ] || { echo "no such file: $mod"; exit 1; }
echo "== vermagic =="
modinfo -F vermagic "$mod" 2>/dev/null || echo "modinfo unavailable"
echo "running: $(uname -r)"
echo "== signature =="
modinfo -F sig_id "$mod" 2>/dev/null || echo "unsigned or unknown"
echo "== depends =="
modinfo -F depends "$mod" 2>/dev/null
