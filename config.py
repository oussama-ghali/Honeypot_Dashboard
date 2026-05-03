# Honeypot Dashboard Configuration

## Geolocation Settings
GEOLOCATION_API = "ip-api"  # Options: "ip-api", "ipinfo", "maxmind"
GEOLOCATION_TIMEOUT = 2  # seconds
CACHE_FILE = "/tmp/geolocation_cache.json"

## API Settings
FLASK_HOST = "127.0.0.1"
FLASK_PORT = 8080
REFRESH_INTERVAL = 5000  # milliseconds (frontend)

## Cowrie Log Settings
LOG_FILE = "/opt/cowrie/var/log/cowrie/cowrie.json"

## Map Settings
MAP_CENTER_LAT = 20
MAP_CENTER_LON = 0
MAP_ZOOM = 2

## Activity Thresholds (for color coding)
HIGH_ACTIVITY_THRESHOLD = 10  # red
MEDIUM_ACTIVITY_THRESHOLD = 5  # orange
# below 5 = blue

## Features Toggle
ENABLE_GEOLOCATION = True
ENABLE_MAP = True
ENABLE_LIVE_FEED = True
SHOW_TOP_PASSWORDS = True
SHOW_TOP_COMMANDS = True

## Table Limits
TOP_IPS_LIMIT = 10
TOP_USERS_LIMIT = 10
TOP_PASSWORDS_LIMIT = 10
TOP_COMMANDS_LIMIT = 10
RECENT_EVENTS_LIMIT = 50
