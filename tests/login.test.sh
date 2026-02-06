#!/usr/bin/env bash
set -e

source helpers/browser.sh

APP_BASE_URL="${APP_BASE_URL:-https://smarteeva.com}"
AUTH_BASE_URL="${AUTH_BASE_URL:-https://medtechrecalls.com}"

echo "Running login test..."

open_page "$AUTH_BASE_URL/login"
snapshot

agent-browser fill "type=email" "kbdpsdymt@mozmail.com"
agent-browser fill "type=password" "brownabag123_#"
agent-browser click "role=button[type=submit]"

agent-browser wait --url "**/dashboard"

agent-browser screenshot screenshots/login_success.png

echo "✅ Login test passed"
