#!/usr/bin/env bash
set -euo pipefail
printf '=== Host Environment ===\n'
printf 'User: %s (EUID: %s)\n' "$(id -un)" "$EUID"
printf 'Hostname: %s\n' "$(hostname -f 2>/dev/null || uname -n)"
printf 'Kernelrelease: %s\n' "$(uname -r)"
printf 'Date (ISO-8601): %s\n' "$(date -Iseconds)"

printf '\n--- Disk Usage ---\n'
df -h

printf '\n--- Memory Usage ---\n'
if command -v free >/dev/null 2>&1; then
free -h
else
head -n 5 /proc/meminfo
fi
printf '\n--- Docker Daemon Status ---\n'
if command -v systemctl >/dev/null 2>&1; then
systemctl is-active docker 2>/dev/null || true
elif command -v docker >/dev/null 2>&1; then
docker info >/dev/null 2>&1 && printf 'active\n' || printf 'inactive\n'
else printf 'docker not installed\n'
fi 
