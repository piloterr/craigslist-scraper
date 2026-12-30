#!/usr/bin/env bash
# Craigslist Ad API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./ad.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/craigslist/ad" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=https://www.craigslist.org/view/d/new-york-explore-3-gts-gray-green/mkTuQYezS39yhj7pBAW8KB
