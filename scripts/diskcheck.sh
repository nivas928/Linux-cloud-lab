#!/usr/bin/env bash
set -euo pipefail

limit="${1:-80}"

# Check disk usage
use=$(df --output=pcent / | tail -1 | tr -d ' %')

# Compare disk usage with limit
if [ "$use" -ge "$limit" ]; then
    echo "WARNING: Disk usage is ${use}%"
else
    echo "OK: Disk usage is ${use}%"
fi
