#!/usr/bin/env bash

mkdir -p reports
REPORT_FILE="reports/latest.txt"

echo "Linux System Audit Report" > "$REPORT_FILE"
echo "Generated: $(date)" >> "$REPORT_FILE"
echo >> "$REPORT_FILE"

run_check() {
  title="$1"
  shift
  echo "== $title ==" >> "$REPORT_FILE"
  "$@" >> "$REPORT_FILE"
  echo >> "$REPORT_FILE"
}

run_check "Kernel and OS" uname -a
run_check "Uptime" uptime
run_check "Memory in MB" free -m
run_check "Filesystems" df -h
run_check "User and groups" id
run_check "Processes" ps -ef

echo "Report written to $REPORT_FILE"
