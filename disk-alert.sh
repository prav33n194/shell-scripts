#!/bin/bash
usage=$(df -h / | awk 'NR==2 {print $5}' | cut -d% -f1)
if [ "$usage" -gt 80 ]; then
  echo "Disk usage is high: $usage%"
fi
