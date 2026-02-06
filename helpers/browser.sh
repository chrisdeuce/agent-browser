#!/usr/bin/env bash
set -e

wait_for_page() {
  agent-browser wait --load networkidle
}

snapshot() {
  agent-browser snapshot -i -c
}

open_page() {
  agent-browser open "$1"
  wait_for_page
}
