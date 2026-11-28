# Terraform Registry Scraper: Providers, Modules and Downloads

[![Apify Actor](https://img.shields.io/badge/Apify-Actor-blue?logo=apify)](https://apify.com/Turboextract/terraform-registry)
[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)
[![Pricing](https://img.shields.io/badge/pricing-%240.0005%20per%20item-brightgreen)](#pricing)

**Export Terraform providers and modules from the Terraform Registry, with namespace, downloads, tier, verified flag, latest version, last published date, version count, resource and data source counts, target cloud, required providers and source repo.** Find DevOps vendors and track infrastructure as code adoption. No API key.

The registry lists 7,866 providers and 25,148 modules. 395 providers are partner tier, maintained by vendors such as Datadog, whose provider has 642 million downloads.

**Try it now →** [apify.com/Turboextract/terraform-registry](https://apify.com/Turboextract/terraform-registry)

---

## Why this exists

- The Terraform Registry shows downloads one provider or module at a time.
- Versions, resource counts and publish dates need extra lookups.
- There is no export button for a tier, cloud or search.
- DevOps vendors need provider adoption and vendor lists in one sheet.

---

## Who this is for

- **DevOps and SaaS vendors** tracking their provider against rivals
- **Sales teams** finding companies that ship Terraform providers
- **Platform teams** choosing well maintained modules
- **Investors and analysts** sizing infrastructure tool adoption
- **Consultants** mapping the IaC ecosystem for clients

---

## What you get

```json
{
  "type": "provider",
  "name": "datadog",
  "fullName": "DataDog/datadog",
  "namespace": "DataDog",
  "url": "https://registry.terraform.io/providers/DataDog/datadog/latest",
  "downloads": 642018109,
  "tier": "partner",
  "verified": true,
  "latestVersion": "4.32.0",
  "lastPublished": "2026-11-25",
  "versionCount": 157,
  "resourceCount": 195,
  "dataSourceCount": 93,
  "source": "https://github.com/DataDog/terraform-provider-datadog"
}
```

The sample is shortened. Module rows add target cloud, submodule count, required providers and deprecation.

---

## How it works

```mermaid
flowchart LR
    A[Providers or modules] --> B[Terraform Registry API]
    B --> C[Most downloaded first, or search]
    C --> D[Details: versions, resources]
    D --> E[Rows]
```

---

## Quick start

1. Click **Try for free**.
2. Pick **Providers** or **Modules**.
3. Optional: add a **Search**, like `snowflake`, a provider **Tier**, or a module **Cloud**, like `aws`.
4. Click **Start**, then export to CSV, JSON, Excel or Google Sheets.

### API

```bash
curl -X POST "https://api.apify.com/v2/acts/Turboextract~terraform-registry/run-sync-get-dataset-items?token=YOUR_TOKEN" \
  -H "Content-Type: application/json" \
  -d '{"type": "providers", "tier": "partner", "maxResults": 400}'
```

### Python

```python
from apify_client import ApifyClient

client = ApifyClient("YOUR_TOKEN")
run = client.actor("Turboextract/terraform-registry").call(run_input={"type": "modules", "searchQueries": ["vpc"], "cloud": "aws"})
for row in client.dataset(run["defaultDatasetId"]).iterate_items():
    print(row["fullName"], row["downloads"], row["latestVersion"])
```

---

## Input fields

| Field | Default | What it does |
|---|---|---|
| `type` | providers | Providers or modules |
| `searchQueries` | – | Words to match |
| `tier` | any | Providers: official, partner or community |
| `cloud` | – | Modules: target provider, like `azurerm` |
| `namespaces` | – | Only these publishers |
| `onlyVerified` | false | Modules: verified only |
| `minDownloads` | 0 | Minimum downloads |
| `includeDetails` | true | Version, dates, resource counts |
| `maxResults` | 50 | Total cap per run |

---

## Pricing

**$0.0005 per provider or module delivered.** 1,000 rows cost $0.50.

| Option | 1,000 rows |
|---|---|
| **Terraform Registry Scraper** | **$0.50** |
| Copying from the registry by hand | hours |
| DevOps market research | $1,000+ |

---

## Common use cases

- **Vendor lists**: every partner provider with its GitHub org
- **Competitor tracking**: downloads and release pace of rival providers
- **Module selection**: the most used modules for a cloud
- **Market sizing**: downloads by tier and cloud
- **Datasets**: the Terraform ecosystem for research or AI

---

## Tips for best results

- Set **Tier** to Partner for a list of software companies that maintain their own provider.
- For providers, search matches name, namespace and description. Many providers have no description, so search by name works best.
- Module search uses the registry's own search. Add a **Cloud** to narrow it.
- Turn off details for big exports to go faster.

---

## Pairs well with

- [Artifact Hub Scraper](https://apify.com/Turboextract/artifact-hub-packages): Helm charts and Kubernetes operators
- [Docker Hub Scraper](https://apify.com/Turboextract/docker-hub-images): container images with pulls and stars
- [GitHub Issues Search](https://apify.com/Turboextract/github-issues-search): issues and feature requests by repo

---

## FAQ

**Do I need a key?** No. The actor uses the public Terraform Registry API.

**What is the difference between tiers?** Official providers are run by HashiCorp, partner providers by the vendor, community providers by anyone.

**Does it cover OpenTofu?** It reads registry.terraform.io. Most providers there also work with OpenTofu.

**How fresh is the data?** Live. Download counts update as the registry serves them.

**Is it legal?** Yes. The data is public and the actor uses the registry's public API.

---

## SEO keywords

Terraform Registry scraper, Terraform providers list, Terraform modules export, Terraform provider downloads, IaC ecosystem dataset, HashiCorp registry API, DevOps vendor list, Terraform partner providers

---

## Support

- Actor page: https://apify.com/Turboextract/terraform-registry
- Issues and questions: open an issue in this repo
- Community Discord: https://discord.gg/8SrXSCpvgj

Built and maintained by [Turboextract](https://apify.com/Turboextract) on the Apify platform.

---

## License

The documentation and examples in this repository are MIT licensed. The actor itself runs on the Apify platform.
