# Honeypot Dashboard

This repository contains a lightweight dashboard for visualizing and exploring events captured by a Cowrie honeypot. The project focuses on making attacker telemetry easy to inspect, enriching IPs with geolocation, and plotting them on an interactive map.

Purpose
- Provide a single-pane interface to review top attacking IPs, counts, timestamps, and locations.
- Enrich and cache IP geolocation to reduce external API usage and rate-limit issues.

Core components
- `app.py` — Flask backend exposing JSON endpoints (e.g. `/api/stats`) and performing geolocation enrichment and caching.
- `index.html` — Simple frontend using Leaflet.js to show attack sources on a world map and provide quick summaries.
- `config.py` — Configuration values: ports, cache paths, and geolocation service settings.

Quickstart (Windows)
1. Create and activate a virtual environment:

```powershell
python -m venv .venv
.venv\Scripts\Activate.ps1
```

2. Install dependencies:

```powershell
pip install -r requirements.txt
```

3. Run the dashboard:

```powershell
python app.py
```

4. Open `http://127.0.0.1:8080` in your browser (adjust host/port in `config.py`).

Screenshots
-------

Below are sample screenshots of the dashboard UI and its features.

![Overview screenshot](screenshot-overview.png)

**Overview:** Dashboard landing page with summaries and quick stats.

![Map screenshot](screenshot-map.png)

**Map:** Interactive Leaflet map showing attack source locations.

![Top IPs screenshot](screenshot-ips.png)

**Top IPs:** Table listing top attacking IPs and counts.

![Stats screenshot](screenshot-stats.png)

**Stats:** Time-series or aggregated statistics view.

