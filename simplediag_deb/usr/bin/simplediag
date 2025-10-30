#!/bin/bash

# Parse flags
FIX=false
for arg in "$@"; do
  case $arg in
    --fix) FIX=true ;;
  esac
done

# Export FIX so other scripts can access it
export FIX

echo "🔍 Running simple systems diagnostics check..."

bash checks/network.sh
bash checks/dns.sh
bash checks/disk.sh
bash checks/memory.sh
bash checks/uptime.sh

echo -e "\n✅ Diagnostics check complete."