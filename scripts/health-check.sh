#!/usr/bin/env bash
set -euo pipefail
: "${API_URL:?Set API_URL, for example https://your-distribution.cloudfront.net}"
curl --fail --silent --show-error "${API_URL%/}/api/v1/health" | jq .
