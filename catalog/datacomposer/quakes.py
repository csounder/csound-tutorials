"""Every new earthquake on this planet, sent to Csound.

The U.S. Geological Survey publishes each earthquake some minutes after it has happened.
This script asks once a minute, and sends the numbers as they were measured to Csound, by OSC.
All scaling, all music and all sound are made in quakes.csd.

  1. pip install python-osc
  2. csound quakes.csd            (in one window)
  3. python quakes.py             (in another one)

Csound Data Composer, Dr.B's Csound Instrument Library
"""
import json
import sys
import time
import urllib.request

from pythonosc.udp_client import SimpleUDPClient

FEED = sys.argv[1] if len(sys.argv) > 1 else "https://earthquake.usgs.gov/earthquakes/feed/v1.0/summary/all_hour.geojson"
EVERY = 60                                  # seconds between two questions. Please do not ask more often
csound = SimpleUDPClient("127.0.0.1", 8000)
seen = set()

print("Listening to the earth. Ctrl+C ends it.")
while True:
    try:
        with urllib.request.urlopen(FEED, timeout=15) as r:
            quakes = json.load(r)["features"]
        for q in sorted(quakes, key=lambda q: q["properties"]["time"]):
            mag, place = q["properties"]["mag"], q["properties"]["place"]
            if q["id"] in seen or mag is None:
                continue
            seen.add(q["id"])
            lon, lat, depth = q["geometry"]["coordinates"]
            csound.send_message("/quake", [float(mag), float(depth), float(lon), float(lat)])
            print(f"{mag:4.1f}  {depth:6.1f} km  {place}")
            time.sleep(0.4)                 # so that those of the last hour do not all come at once
    except OSError as e:
        print("No answer this time:", e)
    except KeyboardInterrupt:
        break
    try:
        time.sleep(EVERY)
    except KeyboardInterrupt:
        break
