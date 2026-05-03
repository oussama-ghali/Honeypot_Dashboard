# Quick Start Guide 🍯

## One-Liner Deploy (if in `/opt/cowrie-dashboard`)

```bash
sudo bash deploy.sh && sudo python /opt/cowrie-dashboard/app.py
```

## Step-by-Step Setup

### Step 1: Install Dependencies
```bash
sudo pip install flask requests
```

### Step 2: Create Dashboard Directory
```bash
sudo mkdir -p /opt/cowrie-dashboard
cd /opt/cowrie-dashboard
```

### Step 3: Copy Files
```bash
sudo cp /path/to/app.py /opt/cowrie-dashboard/
sudo cp /path/to/index.html /opt/cowrie-dashboard/
```

### Step 4: Run Dashboard
```bash
sudo python /opt/cowrie-dashboard/app.py
```

### Step 5: Access Dashboard
Open your browser and go to:
```
http://127.0.0.1:8080
```


## What Each Component Does

### 🔵 Backend (app.py)
- Reads Cowrie honeypot logs
- Performs IP geolocation lookups
- Caches results for performance
- Serves API endpoint at `/api/stats`

### 🎨 Frontend (index.html)
- Displays dashboard with 4 stat cards
- Renders interactive Leaflet.js map
- Shows location-based attack markers
- Updates every 5 seconds automatically
- Displays live event feed

### 🌍 Geolocation System
- Uses ip-api.com (free, no registration needed)
- Caches lookups in `/tmp/geolocation_cache.json`
- Respects rate limits (45 req/min)
- Falls back gracefully if API unavailable

