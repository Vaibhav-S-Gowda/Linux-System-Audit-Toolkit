#!/usr/bin/env bash

PROJECT_ROOT="$(cd "$(dirname "$0")" && pwd)"
REPORT_DIR="${PROJECT_ROOT}/reports"
REPORT_FILE="${REPORT_DIR}/latest.txt"
ERROR_FILE="${REPORT_DIR}/errors.log"

umask 077
mkdir -p "$REPORT_DIR"

printf 'Linux System Audit Report\nGenerated: %s\n\n' "$(date)" > "$REPORT_FILE"
printf '' > "$ERROR_FILE"

run_check() {
  title="$1"
  shift

  printf '== %s ==\n' "$title" >> "$REPORT_FILE"
  if "$@" >> "$REPORT_FILE" 2>> "$ERROR_FILE"; then
    printf '[OK]\n\n' >> "$REPORT_FILE"
  else
    status=$?
    printf '[WARN] Command exited with status %s\n\n' "$status" >> "$REPORT_FILE"
  fi
}

run_check "Kernel and OS" uname -a
run_check "Uptime" uptime
run_check "Memory in MB" free -m
run_check "Filesystems" df -h
run_check "User and groups" id
run_check "Processes" ps -ef

if [ "${1:-}" = "--self-test" ]; then
  run_check "Error capture self-test" ls /definitely-not-a-real-path
fi

printf 'Report written to %s\n' "$REPORT_FILE"

if [ -s "$ERROR_FILE" ]; then
  printf 'Command errors were captured in %s\n' "$ERROR_FILE"
else
  printf 'No command errors were captured.\n'
fi