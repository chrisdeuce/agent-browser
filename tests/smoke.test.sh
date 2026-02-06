#!/usr/bin/env bash
set -euo pipefail

source helpers/browser.sh

APP_BASE_URL="${APP_BASE_URL:-https://smarteeva.com}"


echo "🔥 Running SMOKE test"
echo "Target: $APP_BASE_URL"

# 1️⃣ Open homepage
open_page "$APP_BASE_URL"

# 2️⃣ Capture DOM snapshot (debug only)
snapshot

# 3️⃣ Validate critical elements exist
echo "🔎 Checking critical UI elements"

agent-browser find role heading --name "Welcome"
agent-browser find role link --name "Products"
agent-browser find role link --name "knowledge-center"  
agent-browser find role link --name "career"
agent-browser find role link --name "Services" || true

# 4️⃣ Navigate to login page (basic nav check)
echo "➡ Navigating to login"
agent-browser find role link --name "Login" click
agent-browser wait --url "***/login"

# 5️⃣ Verify login form renders
agent-browser find label "Email"
agent-browser find label "Password"

# 6️⃣ Capture screenshot
agent-browser screenshot screenshots/smoke_login_page.png

# 7️⃣ Optional: verify footer or branding
agent-browser find text "©" || true

echo "✅ Smoke test passed"
