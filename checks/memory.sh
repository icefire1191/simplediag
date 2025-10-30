# Check 4: Memory usage
echo -e "\n🧠 Checking memory usage..."
free_mem=$(free -m | awk '/Mem:/ {print $4}')
if [ "$free_mem" -gt 200 ]; then
    echo "✅ You have ${free_mem}MB of free memory."
else
    echo "⚠️ Only ${free_mem}MB of free memory left. You may be close to swap usage."
fi
