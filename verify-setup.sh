#!/bin/bash

# 🍯 Honeypot Dashboard - Setup Verification Script

echo "🔍 Honeypot Dashboard Verification"
echo "===================================="
echo ""

# Check Python
echo "1️⃣ Checking Python installation..."
if command -v python &> /dev/null; then
    PYTHON_VERSION=$(python --version 2>&1)
    echo "   ✅ Python found: $PYTHON_VERSION"
else
    echo "   ❌ Python not found"
    exit 1
fi

# Check required packages
echo ""
echo "2️⃣ Checking Python dependencies..."
MISSING=0

for package in flask requests; do
    if python -c "import $package" 2>/dev/null; then
        VERSION=$(python -c "import $package; print(getattr($package, '__version__', 'unknown'))" 2>/dev/null)
        echo "   ✅ $package: $VERSION"
    else
        echo "   ❌ $package: NOT INSTALLED"
        MISSING=1
    fi
done

if [ $MISSING -eq 1 ]; then
    echo ""
    echo "   Install missing packages with:"
    echo "   sudo pip install -r requirements.txt"
    echo ""
fi

# Check Cowrie logs
echo ""
echo "3️⃣ Checking Cowrie honeypot logs..."
LOG_FILE="/opt/cowrie/var/log/cowrie/cowrie.json"
if [ -f "$LOG_FILE" ]; then
    LINE_COUNT=$(wc -l < "$LOG_FILE")
    LAST_ENTRY=$(tail -1 "$LOG_FILE" | python -c "import sys, json; d=json.load(sys.stdin); print(d.get('timestamp', 'N/A'))" 2>/dev/null)
    echo "   ✅ Log file found"
    echo "      Lines: $LINE_COUNT"
    echo "      Last entry: $LAST_ENTRY"
else
    echo "   ⚠️  Log file not found at: $LOG_FILE"
    echo "      Make sure Cowrie is running and configured for JSON logging"
fi

# Check dashboard directory
echo ""
echo "4️⃣ Checking dashboard installation..."
DASH_DIR="/opt/cowrie-dashboard"
if [ -d "$DASH_DIR" ]; then
    echo "   ✅ Dashboard directory exists: $DASH_DIR"
    
    if [ -f "$DASH_DIR/app.py" ]; then
        echo "   ✅ app.py found"
    else
        echo "   ❌ app.py NOT found"
    fi
    
    if [ -f "$DASH_DIR/index.html" ]; then
        echo "   ✅ index.html found"
    else
        echo "   ❌ index.html NOT found"
    fi
else
    echo "   ℹ️  Dashboard directory not found"
    echo "      Creating: $DASH_DIR"
    sudo mkdir -p "$DASH_DIR"
fi

# Check geolocation cache
echo ""
echo "5️⃣ Checking geolocation cache..."
CACHE_FILE="/tmp/geolocation_cache.json"
if [ -f "$CACHE_FILE" ]; then
    ENTRIES=$(python -c "import json; print(len(json.load(open('$CACHE_FILE'))))" 2>/dev/null)
    echo "   ✅ Cache file exists with $ENTRIES entries"
else
    echo "   ℹ️  Cache file not created yet (will be created on first run)"
fi

# Check port availability
echo ""
echo "6️⃣ Checking port availability..."
PORT=8080
if lsof -i :$PORT &> /dev/null; then
    PID=$(lsof -i :$PORT | grep LISTEN | awk '{print $2}' | head -1)
    echo "   ⚠️  Port $PORT is already in use (PID: $PID)"
    echo "      Either stop the existing process or use a different port"
else
    echo "   ✅ Port $PORT is available"
fi

# Test geolocation API
echo ""
echo "7️⃣ Testing geolocation API..."
if python -c "import requests; r=requests.get('http://ip-api.com/json/1.1.1.1?fields=status,country', timeout=3); print(r.json())" 2>/dev/null | grep -q "success"; then
    echo "   ✅ Geolocation API (ip-api.com) is accessible"
else
    echo "   ⚠️  Geolocation API may not be accessible"
    echo "      Check internet connectivity"
fi

# System requirements
echo ""
echo "8️⃣ System information..."
if command -v uname &> /dev/null; then
    echo "   OS: $(uname -s)"
    echo "   Kernel: $(uname -r)"
    echo "   Memory: $(free -h | grep Mem | awk '{print $2}')"
    echo "   Disk: $(df -h / | tail -1 | awk '{print $4}' / $2)"
fi

# Summary
echo ""
echo "===================================="
echo "✅ Verification Complete!"
echo ""
echo "📋 Next steps:"
echo "   1. Deploy files: sudo bash deploy.sh"
echo "   2. Run dashboard: sudo python /opt/cowrie-dashboard/app.py"
echo "   3. Open browser: http://127.0.0.1:8080"
echo ""
echo "📚 Documentation:"
echo "   - README.md: Full feature documentation"
echo "   - QUICKSTART.md: Quick reference guide"
echo "   - CHANGES.md: What was changed"
echo ""
