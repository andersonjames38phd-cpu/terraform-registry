"""Terraform Registry Scraper - Python example.

pip install apify-client
export APIFY_TOKEN=your_token
"""
import os

from apify_client import ApifyClient

client = ApifyClient(os.environ["APIFY_TOKEN"])

# Every partner provider
run = client.actor("Turboextract/terraform-registry").call(run_input={
    "type": "providers",
    "tier": "partner",
    "maxResults": 400
})

# Stream every item
for item in client.dataset(run["defaultDatasetId"]).iterate_items():
    print(item.get("fullName"), item.get("downloads"), item.get("tier"))

# Or fetch one page of items
page = client.dataset(run["defaultDatasetId"]).list_items(limit=100)
print(f"{page.total} items in dataset")
