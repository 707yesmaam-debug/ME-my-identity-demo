#!/data/data/com.termux/files/usr/bin/bash
# Simple starter that collects non-secret environment info
# Run with: bash scripts/init-env-map.sh

set -e
OUT="env-map/termux-base.yaml"

echo "Collecting basic Termux environment info (no secrets)..."

cat > "$OUT" << INNER
# Generated $(date -u +"%Y-%m-%dT%H:%M:%SZ")
termux:
  prefix: $PREFIX
  home: $HOME
  shell: $SHELL
  path: $PATH
  android:
    version: $(getprop ro.build.version.release 2>/dev/null || echo "unknown")
    arch: $(uname -m)
packages:
  installed_count: $(pkg list-installed 2>/dev/null | wc -l)
INNER

echo "Wrote $OUT"
echo "Review and redact before any public commit."
