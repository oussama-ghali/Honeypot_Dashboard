# Changes Summary: Map with Geolocation Feature

## Overview
Your honeypot dashboard has been enhanced with an interactive world map that visualizes attack origins using IP geolocation.

---

## 📦 Files Created/Modified

### Core Application Files

#### 1. **app.py** (Enhanced Backend)
**What's New:**
- ✅ IP Geolocation module using ip-api.com
- ✅ Smart caching system in `/tmp/geolocation_cache.json`
- ✅ Extended `/api/stats` with `top_ips_with_geo` data
- ✅ Automatic country/city lookup for each attacking IP
- ✅ Rate-limit friendly (caches results)

**Key Functions:**
- `get_geolocation(ip)` - Retrieves lat/lon and location
- `load_geo_cache()` / `save_geo_cache()` - Manage cached data
- `/api/stats` - Returns enriched data with coordinates

#### 2. **index.html** (Enhanced Frontend)
**What's New:**
- ✅ Leaflet.js interactive world map (500px height)
- ✅ OpenStreetMap tile layer with zoom/pan controls
- ✅ Color-coded circle markers showing attack intensity
- ✅ Click popups with IP, location, and attempt count
- ✅ Legend explaining color/size coding
- ✅ Updated IP table with Location column
- ✅ Map automatically refreshes with data updates

**Visual Enhancements:**
- Red circles: High activity (>10 attempts)
- Orange circles: Medium activity (5-10 attempts)
- Blue circles: Low activity (<5 attempts)
- Circle size correlates with attack frequency

### Configuration & Documentation Files

#### 3. **requirements.txt**
Dependencies for easy installation:
```
Flask==3.0.0
requests==2.31.0
```

#### 4. **config.py**
Configuration file for easy customization:
- Geolocation provider selection
- API timeout settings
- Map center coordinates
- Activity thresholds
- Table display limits

#### 5. **deploy.sh**
Automated deployment script:
- Creates directories
- Installs dependencies
- Copies files to `/opt/cowrie-dashboard/`
- Sets correct permissions

#### 6. **README.md**
Complete documentation:
- Feature overview
- Installation instructions
- How the system works
- Map features explanation
- Customization guide
- Troubleshooting tips

#### 7. **QUICKSTART.md**
Quick reference guide:
- One-liner deployment
- Step-by-step setup
- Before/after comparison table
- Common customizations
- Security notes
- Performance tips

---

## 🔄 How It Works

### Data Flow
```
Cowrie Logs (JSON)
    ↓
app.py reads logs
    ↓
Extract IPs from connections
    ↓
Lookup geolocation for each IP (cached)
    ↓
Return JSON with lat/lon
    ↓
index.html displays on Leaflet map
    ↓
User interacts with map markers
```

### Real-Time Updates
- Dashboard refreshes every **5 seconds**
- Geolocation API calls are **cached** to avoid rate limits
- Map markers update dynamically with new data

---

## 🚀 Key Features Added

| Feature | Details |
|---------|---------|
| **Interactive Map** | Drag, zoom, pan with OpenStreetMap |
| **Geolocation** | Auto-lookup country/city for attacker IPs |
| **Color Coding** | Red=High, Orange=Medium, Blue=Low activity |
| **Smart Markers** | Size increases with attack count |
| **Popup Info** | Click marker to see IP, location, attempts |
| **Location Column** | IP table now shows country/city |
| **Caching System** | Avoids repeated API calls |
| **Rate Limiting** | Respects ip-api.com free tier limits |
| **Responsive** | Map resizes with window |
| **Legend** | Visual guide for markers |

---

## 💻 Backend Changes (app.py)

### New Imports
```python
import requests  # For geolocation API calls
```

### New Global Variables
```python
GEO_CACHE_FILE = "/tmp/geolocation_cache.json"
```

### New Functions
```python
def load_geo_cache()              # Load cached geolocation data
def save_geo_cache(cache)         # Save cache to disk
def get_geolocation(ip)           # Lookup IP location (with caching)
```

### Modified Endpoints
- `/api/stats` now returns:
  - `top_ips_with_geo` - Original data plus lat/lon/country/city
  - Still returns all original fields for compatibility

---

## 🎨 Frontend Changes (index.html)

### New Libraries
```html
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/leaflet/1.9.4/leaflet.min.css" />
<script src="https://cdnjs.cloudflare.com/ajax/libs/leaflet/1.9.4/leaflet.min.js"></script>
```

### New Map Container
```html
<div id="mapContainer" style="width: 100%; height: 500px;"></div>
```

### New JavaScript Functions
```javascript
function initMap()                    // Initialize Leaflet map
function addMarkersToMap(geoData)    // Add circle markers to map
// Modified fetchStats() to populate map with data
```

### Enhanced IP Table
Added Location column showing country/city from geolocation

---

## 🔧 Installation

### Quick Deploy
```bash
cd /path/to/dashboard_honeypot
sudo bash deploy.sh
sudo python /opt/cowrie-dashboard/app.py
```

### Manual Deploy
```bash
# 1. Install deps
sudo pip install flask requests

# 2. Copy files
sudo cp app.py /opt/cowrie-dashboard/
sudo cp index.html /opt/cowrie-dashboard/

# 3. Run
sudo python /opt/cowrie-dashboard/app.py
```

### Access
Open browser: `http://127.0.0.1:8080`

---

## 🌐 Geolocation Details

### API Used
- **Service**: ip-api.com (free tier)
- **Rate Limit**: 45 requests per minute
- **Cost**: Free (no API key required)
- **Accuracy**: City-level
- **Cache**: Persistent (survives restarts)
- **Fallback**: Gracefully handles unavailable API

### Cache Location
`/tmp/geolocation_cache.json`

Format:
```json
{
  "192.168.1.1": {
    "lat": 51.5074,
    "lon": -0.1278,
    "country": "United Kingdom",
    "city": "London"
  }
}
```

---

## ⚙️ Customization Examples

### Change Map Center
Edit line in `initMap()`:
```javascript
map = L.map('mapContainer').setView([40, -100], 3); // Center on USA
```

### Change Update Frequency
Edit bottom of `fetchStats()`:
```javascript
setInterval(fetchStats, 10000); // 10 seconds instead of 5
```

### Change Activity Thresholds
Edit `addMarkersToMap()` function:
```javascript
if (item.count > 20) { color = '#f85149'; }  // Changed from 10
```

### Use Different Geolocation Provider
Edit `get_geolocation()` function in app.py:
```python
# Switch to ipinfo.io instead of ip-api.com
response = requests.get(f'https://ipinfo.io/{ip}')
```

---

## 📊 Comparison: Before vs After

| Aspect | Before | After |
|--------|--------|-------|
| **Visualization** | Tables only | **Map + Tables** |
| **Attack Origin** | IP address only | **Country/City** |
| **Visual Intensity** | Numbers | **Color-coded circles** |
| **Interactivity** | None | **Click for details** |
| **Geographic Context** | None | **Global map view** |
| **Data Enrichment** | Basic | **Geolocated** |

---

## 🛡️ Security Considerations

### ⚠️ Important
- Dashboard is **accessible without authentication**
- Should only be exposed on **internal networks**
- Consider adding authentication (nginx reverse proxy, etc.)
- API calls go to external ip-api.com service

### Recommendations
1. Use firewall rules to restrict access
2. Run behind reverse proxy with auth
3. Consider VPN access only
4. Monitor API rate limits
5. Regularly review cached geolocation data

---

## 🐛 Troubleshooting

### Map Not Showing
- Check browser console (F12)
- Verify CDN URLs accessible
- Try incognito mode
- Restart browser

### No Location Data
- Wait 10-20 seconds for geolocation lookups
- Check cache file: `cat /tmp/geolocation_cache.json`
- Verify internet connectivity
- Check if IPs are private (won't geolocate RFC1918)

### Slow Performance
- Reduce refresh interval
- Clear cache: `rm /tmp/geolocation_cache.json`
- Check API rate limits
- Review Cowrie log file size

---

## 📁 File Structure
```
dashboard_honeypot/
├── app.py                 # Flask backend with geolocation
├── index.html             # Enhanced dashboard with map
├── config.py              # Configuration settings
├── requirements.txt       # Python dependencies
├── deploy.sh              # Deployment script
├── README.md              # Full documentation
├── QUICKSTART.md          # Quick reference
└── CHANGES.md             # This file
```

---

## ✅ What's Working

✓ IP geolocation lookup and caching
✓ Interactive world map rendering
✓ Real-time marker updates
✓ Color-coded attack intensity
✓ Popup information on click
✓ Location column in IP table
✓ All original dashboard features preserved
✓ Auto-refresh every 5 seconds
✓ API rate-limit handling
✓ Error handling and fallbacks

---

## 🔮 Future Enhancement Ideas

- [ ] Heatmap layer instead of circles
- [ ] Attack timeline animation
- [ ] Country-level filtering
- [ ] GeoIP database for offline operation
- [ ] Attack timeline with playback
- [ ] Save/export map as image
- [ ] Integration with threat intelligence APIs
- [ ] WebSocket for real-time updates
- [ ] Dark mode (already using dark theme)
- [ ] Mobile responsive improvements

---

## 📞 Support

For issues or questions:
1. Check QUICKSTART.md for common fixes
2. Review README.md for detailed docs
3. Check browser console for errors
4. Review `/tmp/geolocation_cache.json` for data
5. Check Cowrie logs: `/opt/cowrie/var/log/cowrie/cowrie.json`

---

**Dashboard Last Updated:** May 3, 2026
**Version:** 2.0 (With Geolocation Map)
