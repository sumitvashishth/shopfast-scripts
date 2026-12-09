#!/bin/bash
set -euo pipefail
USED=$(df / | awk 'NR==2 {print $5}' | tr -d '%')
echo "Disk used: ${USED}%"
