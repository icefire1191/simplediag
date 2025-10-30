# Check 2: DNS resolution
echo -e "\n🧠 Checking DNS resolution..."
nslookup example.com &> /dev/null
if [ $? -eq 0 ]; then
    echo "✅ DNS resolution is working."
    echo ""
else
    echo "⚠️ DNS lookup failed. Try switching to a public DNS like 1.1.1.1 or 8.8.8.8."
    
fi
