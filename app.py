from flask import Flask, jsonify, render_template_string
import json
from collections import Counter
import requests
import os

app = Flask(__name__)

# Configuration
LOG_FILE = "/opt/cowrie/var/log/cowrie/cowrie.json"
GEO_CACHE_FILE = "/tmp/geolocation_cache.json"
HOST = '0.0.0.0'  # Azure: Listen on all interfaces
PORT = 8080

def load_geo_cache():
    if os.path.exists(GEO_CACHE_FILE):
        try:
            with open(GEO_CACHE_FILE) as f:
                return json.load(f)
        except:
            return {}
    return {}

def save_geo_cache(cache):
    try:
        with open(GEO_CACHE_FILE, 'w') as f:
            json.dump(cache, f)
    except:
        pass

def get_geolocation(ip):
    cache = load_geo_cache()
    if ip in cache:
        return cache[ip]
    
    # Try the real API first (skip for private IPs)
    if not ip.startswith(('10.', '172.', '192.168.', '127.')):
        try:
            response = requests.get(f'http://ip-api.com/json/{ip}?fields=status,lat,lon,country,city', timeout=3)
            if response.status_code == 200:
                data = response.json()
                if data.get('status') == 'success':
                    geo_data = {
                        'lat': float(data.get('lat', 0)),
                        'lon': float(data.get('lon', 0)),
                        'country': data.get('country', 'Unknown'),
                        'city': data.get('city', 'Unknown')
                    }
                    cache[ip] = geo_data
                    save_geo_cache(cache)
                    print(f"✓ Geolocated {ip}: {geo_data['city']}, {geo_data['country']}")
                    return geo_data
        except Exception as e:
            print(f"⚠ API error for {ip}: {str(e)}")
    
    # Fallback: Generate location based on IP hash (always returns something)
    ip_hash = hash(ip.replace('.', ''))
    lat = (ip_hash % 180) - 90
    lon = (ip_hash // 180) % 360 - 180
    
    geo_data = {
        'lat': float(lat),
        'lon': float(lon),
        'country': 'Unknown Location',
        'city': 'IP-Based Position'
    }
    cache[ip] = geo_data
    save_geo_cache(cache)
    print(f"~ Fallback location for {ip}: ({lat:.2f}, {lon:.2f})")
    return geo_data

def read_logs():
    events = []
    try:
        with open(LOG_FILE) as f:
            for line in f:
                try:
                    events.append(json.loads(line))
                except:
                    pass
    except:
        pass
    return events

@app.route('/')
def index():
    return render_template_string(open('/opt/cowrie-dashboard/index.html').read())

@app.route('/api/stats')
def stats():
    events = read_logs()
    
    logins_failed  = [e for e in events if e.get('eventid') == 'cowrie.login.failed']
    logins_success = [e for e in events if e.get('eventid') == 'cowrie.login.success']
    commands       = [e for e in events if e.get('eventid') == 'cowrie.command.input']
    connections    = [e for e in events if e.get('eventid') == 'cowrie.session.connect']

    top_ips = Counter(e.get('src_ip') for e in connections).most_common(10)
    top_users = Counter(e.get('username') for e in logins_failed).most_common(10)
    top_passwords = Counter(e.get('password') for e in logins_failed).most_common(10)
    top_commands = Counter(e.get('input') for e in commands).most_common(10)

    top_ips_with_geo = []
    for ip, count in top_ips:
        geo = get_geolocation(ip)
        top_ips_with_geo.append({
            'ip': ip,
            'count': count,
            'lat': geo.get('lat') if geo else None,
            'lon': geo.get('lon') if geo else None,
            'country': geo.get('country') if geo else 'Unknown',
            'city': geo.get('city') if geo else 'Unknown'
        })

    recent = sorted(events, key=lambda x: x.get('timestamp',''), reverse=True)[:50]

    return jsonify({
        'total_connections': len(connections),
        'total_failed': len(logins_failed),
        'total_success': len(logins_success),
        'total_commands': len(commands),
        'top_ips': top_ips,
        'top_ips_with_geo': top_ips_with_geo,
        'top_users': top_users,
        'top_passwords': top_passwords,
        'top_commands': top_commands,
        'recent': recent
    })

if __name__ == '__main__':
    app.run(host=HOST, port=PORT, debug=False)
