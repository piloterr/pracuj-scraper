#!/usr/bin/env bash
# Pracuj Job API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./job.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/pracuj/job" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=https://www.pracuj.pl/praca/magazynier-m-k-wroclaw-graniczna-8b,oferta,1005263574
