#!/usr/bin/env bash
# Craigslist Ad API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./ad.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/craigslist/ad" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=https://www.craigslist.org/view/d/brooklyn-columbia-mens-rapid-rivers/4PqnjGuq6faA85haaiLjDt
