#!/bin/bash
set -euo pipefail
LIMIT="${1:-80}"
USED=$(df / | awk 'NR==2 {print $5}' | tr -d '%')
if [[ "$USED" -ge "$LIMIT" ]]; then
  echo "WARNING: disk ${USED}% used (limit ${LIMIT}%)"
  exit 1
fi
echo "OK: disk ${USED}% used"
