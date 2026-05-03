#!/bin/bash

# 🍯 Honeypot Dashboard Deployment Script

echo "🍯 Deploying Enhanced Honeypot Dashboard with Geolocation Map..."

# Create dashboard directory if it doesn't exist
sudo mkdir -p /opt/cowrie-dashboard

# Install Python dependencies
echo "📦 Installing dependencies..."
sudo pip install -r requirements.txt

# Copy files
echo "📁 Deploying files..."
sudo cp app.py /opt/cowrie-dashboard/app.py
sudo cp index.html /opt/cowrie-dashboard/index.html

# Set permissions
sudo chmod 755 /opt/cowrie-dashboard/app.py
sudo chmod 644 /opt/cowrie-dashboard/index.html

# Create cache directory
sudo mkdir -p /tmp/geolocation_cache_dir
sudo chmod 777 /tmp/geolocation_cache_dir

echo "✅ Deployment complete!"
echo ""
echo "🚀 To start the dashboard, run:"
echo "   sudo python /opt/cowrie-dashboard/app.py"
echo ""
echo "📊 Access the dashboard at:"
echo "   http://127.0.0.1:8080"
echo ""
echo "🌍 Features:"
echo "   - Live world map with attack locations"
echo "   - Interactive IP geolocation markers"
echo "   - Real-time event feed"
echo "   - Top attackers, commands, and credentials"
