#!/usr/bin/env bash
set -euo pipefail

source helpers/browser.sh

APP_BASE_URL="${APP_BASE_URL:-https://smarteeva.com}"

open_page "$APP_BASE_URL"

echo "🧭 Running NAVIGATION test"
echo "Target: $APP_BASE_URL"

# 1️⃣ Open homepage
open_page "$APP_BASE_URL"

# Optional snapshot (debug)
snapshot

# -------------------------
# HOME → COntact US
# -------------------------
echo "➡ Navigating to Contact Us page"

agent-browser find role link --name "Contact Us" click
agent-browser wait --url "**/contact-us"

# Validate page rendered
agent-browser find role heading --name "Contact Us"
agent-browser screenshot screenshots/nav_contact_us.png


echo "✅ Navigation test passed"
