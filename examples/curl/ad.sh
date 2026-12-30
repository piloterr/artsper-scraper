#!/usr/bin/env bash
# Artsper Ad API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./ad.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/artsper/ad" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=https://www.artsper.com/us/contemporary-artworks/painting/2500477/not-waiting-just-being
