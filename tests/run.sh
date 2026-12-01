#!/bin/bash
# Runs the browser tests against the made-up sample bags. Never touches production.
# Usage: bash tests/run.sh [test-save-safety.js]
set -e
cd "$(dirname "$0")/.."
TEST="${1:-test-save-safety.js}"

# Start from the made-up sample bags; put any local bags.json back afterwards.
[ -f bags.json ] && mv bags.json bags.json.keep

node server.js > /tmp/coffee-test-server.log 2>&1 &
SRV=$!
"/Applications/Google Chrome.app/Contents/MacOS/Google Chrome" \
  --headless --remote-debugging-port=9222 --disable-gpu --no-first-run \
  --user-data-dir=/tmp/coffee-test-chrome > /dev/null 2>&1 &
CHR=$!
trap 'kill $SRV $CHR 2>/dev/null; rm -f bags.json; [ -f bags.json.keep ] && mv bags.json.keep bags.json; true' EXIT
sleep 4

node "tests/$TEST"
