# -*- coding: utf-8 -*-
import qi
import sys
import time

# Pepper の IP アドレス（必要に応じて変更）
pepper_ip = "10.40.1.79"
url = "http://train-info.cv.local/"

try:
    session = qi.Session()
    session.connect("tcp://" + pepper_ip + ":9559")
    print("✅ Connected to Pepper")
except Exception as e:
    print("❌ Failed to connect to Pepper:", e)
    sys.exit(1)

try:
    tablet = session.service("ALTabletService")
    print("✅ ALTabletService is available")

    while True:
        tablet.hideWebview()
        print("🌐 Loading URL: {}".format(url))
        tablet.loadUrl(url)
        tablet.showWebview()
        print("✅ Web view refreshed")
        time.sleep(50)

except Exception as e:
    print("❌ Failed to load or show web view:", e)
    print("ℹ️ Ensure the tablet is active and ALTabletService is functioning properly.")
