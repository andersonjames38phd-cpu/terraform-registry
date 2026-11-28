#!/usr/bin/env bash
# Terraform Registry Scraper - curl examples
# Replace YOUR_TOKEN with an Apify API token (https://console.apify.com/account/integrations).

set -euo pipefail

ACTOR="Turboextract~terraform-registry"
TOKEN="${APIFY_TOKEN:-YOUR_TOKEN}"

# 1. Every partner provider (start a run)
curl -sS -X POST "https://api.apify.com/v2/acts/${ACTOR}/runs?token=${TOKEN}" \n  -H "Content-Type: application/json" \n  -d '{
    "type": "providers",
    "tier": "partner",
    "maxResults": 400
  }'

# 2. AWS VPC modules (start a run)
curl -sS -X POST "https://api.apify.com/v2/acts/${ACTOR}/runs?token=${TOKEN}" \n  -H "Content-Type: application/json" \n  -d '{
    "type": "modules",
    "searchQueries": [
      "vpc"
    ],
    "cloud": "aws"
  }'

# 3. Most downloaded modules (wait and get the dataset items in one call)
curl -sS -X POST "https://api.apify.com/v2/acts/${ACTOR}/run-sync-get-dataset-items?token=${TOKEN}" \n  -H "Content-Type: application/json" \n  -d '{
    "type": "modules",
    "maxResults": 100
  }'
