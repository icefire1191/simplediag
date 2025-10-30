#!/bin/bash

echo "💾 Checking disk space..."

disk_usage=$(df / | awk 'NR==2 {print $5}' | tr -d '%')

if (( disk_usage >= 95 )); then
  echo "❌ Root partition is ${disk_usage}% full. Consider cleaning up /var/log or old files."

  if [[ "$FIX" == "true" ]]; then
    echo "🧹 Attempting cleanup of /var/log..."
    sudo journalctl --vacuum-time=3d
    sudo rm -rf /var/log/*.gz /var/log/*.1
    echo "✅ Cleanup attempted. Rechecking disk usage..."
    df -h /
  fi
else
  echo "✅ Disk space is healthy."
fi