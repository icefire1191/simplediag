# Check 1: Network connectivity
echo -e "\n🌐 Checking internet connectivity..."
ping -c 1 1.1.1.1 &> /dev/null
if [ $? -eq 0 ]; then
    echo "✅ Internet connection is working."
else
    echo "❌ Unable to reach 1.1.1.1. Check your network."
fi
