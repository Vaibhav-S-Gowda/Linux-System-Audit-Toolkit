
#!/usr/bin/env bash

mkdir -p reports

{
  echo "Linux System Audit Report"
  echo "Generated: $(date)"
  echo
  echo "== kernel and OS =="
  uname -a
  echo
  echo "== Uptime =="
  uptime
} > reports/latest.txt

echo "Report written to reports/latest.txt"
