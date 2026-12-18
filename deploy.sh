#!/usr/bin/env bash
# Deploy this whole repo to the Raspberry Pi, into the home folder of the
# s00flea user with the exact repo name
# (/home/s00flea/Suflea_portfolio_frontend). Requires the 'raspberrypi' ssh
# alias. nginx is configured separately after the files are in place.
set -euo pipefail
cd "$(dirname "$0")"

PI_HOST="${PI_HOST:-raspberrypi}"
REMOTE_DIR="/home/s00flea/Suflea_portfolio_frontend"

echo "==> writing prod apiBaseUrl (local config.js is restored after deploy)"
ORIGINAL_CONFIG="$(cat config.js)"
printf 'window.APP_CONFIG = { apiBaseUrl: "https://portfoliobackend.mariussuflea.com" };\n' > config.js
trap 'printf "%s\n" "$ORIGINAL_CONFIG" > config.js' EXIT

echo "==> syncing to ${PI_HOST}:${REMOTE_DIR}"
rsync -av --delete \
    --no-owner --no-group \
    --exclude '.DS_Store' \
    --exclude '.git' \
    --exclude 'node_modules' \
    ./ "${PI_HOST}:${REMOTE_DIR}/"

echo "done"
