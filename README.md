# 🍯 Honeypot Dashboard with Geolocation Map

Enhanced dashboard for monitoring Cowrie honeypot with world map visualization of attack sources.

## Features Added

✅ **World Map with Attack Locations** - Visual representation of where attacks originate
✅ **IP Geolocation** - Automatic lookup of country/city for each attacker IP
✅ **Color-Coded Markers** - Circle size and color indicate attack intensity
✅ **Interactive Map** - Click markers to view attack details
✅ **Live Geolocation Cache** - Caches lookups to reduce API calls

## Installation Steps

### 1. Install Python Dependencies

```bash
sudo pip install flask requests
```

### 2. Deploy Backend (app.py)

```bash
sudo nano /opt/cowrie-dashboard/app.py
```
Copy the contents of `app.py` into the file.

### 3. Deploy Frontend (index.html)

```bash
sudo nano /opt/cowrie-dashboard/index.html
```
Copy the contents of `index.html` into the file.

### 4. Run the Application

```bash
sudo python /opt/cowrie-dashboard/app.py
```

Access the dashboard at: `http://127.0.0.1:8080`

## How It Works

### Backend (`app.py`)

- **Geolocation Lookup**: Uses `ip-api.com` (free tier) to retrieve country/city for each attacker IP
- **Caching System**: Stores geolocation data in `/tmp/geolocation_cache.json` to avoid repeated API calls
- **API Endpoint**: `/api/stats` returns all statistics including `top_ips_with_geo` with lat/lon coordinates

### Frontend (`index.html`)

- **Leaflet.js Map**: Interactive OpenStreetMap-based visualization
- **Dynamic Markers**: Circle markers with:
  - **Red**: High activity (>10 attempts)
  - **Orange**: Medium activity (5-10 attempts)
  - **Blue**: Low activity (<5 attempts)
- **Real-time Updates**: Map refreshes every 5 seconds with new data

## Map Features

- **Zoom & Pan**: Interactive map controls
- **Click Markers**: View IP, location, and attack count details
- **Legend**: Visual guide for attack intensity levels
- **Location Table**: Shows top attacking IPs with country/city

## API Rate Limits

- `ip-api.com` free tier: 45 requests per minute
- Dashboard caches results to minimize API calls
- Each unique IP is only looked up once per session

## Customization

### Change Map Center
Edit in `index.html`:
```javascript
# 🍯 Home Lab Update — Honeypot Layer Added

I extended my home lab threat-detection stack by deploying a Cowrie SSH honeypot on Azure. The goal was to capture real attacker behavior, enrich events with geolocation, and feed alerts into the existing correlation stack.

## New components added

- Cowrie SSH honeypot (isolated VM)
- SSH session & command capture
- IP geolocation enrichment (live & cached)
- Real-time attack dashboard (Leaflet + Flask)
- Wazuh SIEM integration (alert correlation)
- Telegram bot for live alerts

## What I found

- Immediate brute-force traffic right after exposure
- Repeated default credentials (root, admin, ubuntu)
- Much of the traffic is automated bots using public scripts/tools, not manual attackers
- Fully automated flow: scan → login attempts → basic command execution patterns
- Continuous global scanning from distributed sources

## Result

The stack now combines detection (Suricata / ML), correlation (Wazuh), and interactive deception (Cowrie honeypot). This gives richer telemetry for SOC workflows and better signal for alert tuning.

## Quick install & run (example)

Install dependencies and run the dashboard:

```bash
sudo apt update && sudo apt install -y python3-pip
sudo pip3 install -r requirements.txt
sudo python3 /opt/cowrie-dashboard/app.py
```

Open the dashboard at `http://<vm-ip-or-localhost>:8080`.



