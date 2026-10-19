#!/usr/bin/env bash
# Build the dashboard from this repo and publish it to the site root.
set -euo pipefail
cd "$(dirname "$0")/dashboard"
npm ci --prefer-offline
npm run build
rsync -a --delete --exclude homehq.apk dist/ /srv/photo-frame-dashboard/
echo "Deployed to /srv/photo-frame-dashboard"
