// Terraform Registry Scraper - Node.js example
// npm install apify-client
// APIFY_TOKEN=your_token node node.mjs
import { ApifyClient } from 'apify-client';

const client = new ApifyClient({ token: process.env.APIFY_TOKEN });

// AWS VPC modules
const run = await client.actor('Turboextract/terraform-registry').call({
    "type": "modules",
    "searchQueries": [
        "vpc"
    ],
    "cloud": "aws"
});

const { items } = await client.dataset(run.defaultDatasetId).listItems();
for (const item of items) {
    console.log(item.fullName, item.downloads, item.tier);
}
