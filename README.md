<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=craigslist-scraper"><img src="images/banner.png" alt="Craigslist Scraper API by Piloterr – scrape Craigslist data as JSON" width="100%"></a>
</p>

# Craigslist Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=craigslist-scraper) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr Craigslist Scraper API** lets you extract public data from Craigslist as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **Craigslist Ad API** — Get one Craigslist ad from its URL: title, price, neighbourhood, posting date, description, attributes and photos, for tracking listings.
- **Craigslist Search API** — List the ads of a Craigslist search page from its URL, with title, price and neighbourhood, to monitor a city and category.

Use it for listing monitoring, price benchmarks, stock sourcing or market analytics on second-hand and vehicle marketplaces.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [Craigslist Ad API](#craigslist-ad-api) | `/v2/craigslist/ad` | 100 | Get one Craigslist ad from its URL |
| [Craigslist Search API](#craigslist-search-api) | `/v2/craigslist/search` | 100 | List the ads of a Craigslist search page from its URL, with title, price and neighbourhood, to monitor a city and category. |

## Table of contents

- [How it works](#how-it-works)
- [Craigslist Ad API](#craigslist-ad-api)
- [Craigslist Search API](#craigslist-search-api)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Practical use cases](#practical-use-cases)
- [Why Piloterr?](#why-piloterr)
- [FAQ](#faq)
- [Official SDKs](#official-sdks)
- [Related scrapers](#related-scrapers)
- [Support](#support)

## How it works

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=craigslist-scraper).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## Craigslist Ad API

Get one Craigslist ad from its URL: title, price, neighbourhood, posting date, description, attributes and photos, for tracking listings.

`GET | POST https://api.piloterr.com/v2/craigslist/ad` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Full URL of one ad on craigslist.org, such as a url value returned by Craigslist Search. City subdomain addresses ending in .html are accepted too. At most 500 characters. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/craigslist/ad",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://www.craigslist.org/view/d/new-york-explore-3-gts-gray-green/mkTuQYezS39yhj7pBAW8KB",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type CraigslistAd = {
  id?: string;
  url?: string;
  name?: string;
  image?: string;
  price?: number;
  images?: string[];
  location?: string;
  condition?: string;
  posted_at?: string;
  attributes?: {
    name?: string;
    value?: string;
  }[];
  description?: string;
  price_display?: string;
};

const params = new URLSearchParams({
  "query": "https://www.craigslist.org/view/d/new-york-explore-3-gts-gray-green/mkTuQYezS39yhj7pBAW8KB",
});

const response = await fetch(`https://api.piloterr.com/v2/craigslist/ad?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as CraigslistAd;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/craigslist/ad
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://www.craigslist.org/view/d/new-york-explore-3-gts-gray-green/mkTuQYezS39yhj7pBAW8KB"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "id": "8019130353",
  "url": "https://www.craigslist.org/view/d/new-york-explore-3-gts-gray-green/mkTuQYezS39yhj7pBAW8KB",
  "name": "Explore E+ 3 GTS M Gray/Green",
  "image": "https://images.craigslist.org/00F0F_eRzRKcrCST9_0CI0pO_600x450.jpg",
  "price": 1100,
  "images": [
    "https://images.craigslist.org/00F0F_eRzRKcrCST9_0CI0pO_600x450.jpg",
    "https://images.craigslist.org/00e0e_7fH4MDwwXZ_0CI0pO_600x450.jpg"
  ],
  "location": "East Village",
  "condition": "excellent",
  "posted_at": "2026-12-20T15:51:48-0500",
  "attributes": [
    {
      "name": "bicycle type",
      "value": "hybrid/comfort"
    },
    {
      "name": "frame size",
      "value": "Medium"
    }
  ],
  "description": "Explore E+ 3 GTS 20MPH M Gray/Green\nI used this bicycle casually when I lived in DC for 2 years, since moving to NYC 3 years ago this bik…",
  "price_display": "$1,100"
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `id` | string | Posting number printed on the ad. |
| `url` | string | Canonical URL of the ad. |
| `name` | string | Title of the ad. |
| `image` | string | URL of the first photo. |
| `price` | integer | Asking price as a number, 0 for a free item, null when the ad shows none. |
| `images` | string[] | URLs of the photos of the ad. |
| `location` | string | Neighbourhood or area shown next to the title. |
| `condition` | string | Declared condition of the item, such as new or excellent, null when not stated. |
| `posted_at` | string | Posting date and time, ISO 8601 with time zone offset. |
| `attributes[]` | object[] | Details listed on the ad, each with a name and a value. |
| `attributes[].name` | string |  |
| `attributes[].value` | string |  |
| `description` | string | Text written by the seller, with line breaks. |
| `price_display` | string | Price as written on the page, such as $35. |

## Craigslist Search API

List the ads of a Craigslist search page from its URL, with title, price and neighbourhood, to monitor a city and category.

`GET | POST https://api.piloterr.com/v2/craigslist/search` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | URL of a Craigslist search page, which selects the city and category. Any text that is not a URL opens the New York for-sale board without filtering on that word. At most 500 characters. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/craigslist/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://www.craigslist.org/search/area/newyork?cat=bia",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type CraigslistSearch = {
  results?: {
    id?: string;
    url?: string;
    name?: string;
    price?: number;
    location?: string;
    price_display?: string;
  }[];
  pagination?: {
    next?: unknown;
    page?: number;
    per_page?: number;
    total_pages?: unknown;
    total_results?: unknown;
  };
};

const params = new URLSearchParams({
  "query": "https://www.craigslist.org/search/area/newyork?cat=bia",
});

const response = await fetch(`https://api.piloterr.com/v2/craigslist/search?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as CraigslistSearch;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/craigslist/search
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://www.craigslist.org/search/area/newyork?cat=bia"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "id": "iJKHmyunK4HKtEphGCk9vA",
      "url": "https://www.craigslist.org/view/d/glen-cove-gt-outpost-13-xs-mountain-bike/iJKHmyunK4HKtEphGCk9vA",
      "name": "GT Outpost 13\" XS Mountain Bike",
      "price": 195,
      "location": "Glen Cove",
      "price_display": "$195"
    },
    {
      "id": "sZhZ8hpxfw4XJoaxPUxAKb",
      "url": "https://www.craigslist.org/view/d/lindenhurst-bicycles-scooters/sZhZ8hpxfw4XJoaxPUxAKb",
      "name": "Bicycles & Scooters",
      "price": 1,
      "location": "long island",
      "price_display": "$1"
    }
  ],
  "pagination": {
    "next": null,
    "page": 1,
    "per_page": 334,
    "total_pages": null,
    "total_results": null
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] | Ads of the page: id, name, url, price, price_display and location. |
| `results[].id` | string |  |
| `results[].url` | string |  |
| `results[].name` | string |  |
| `results[].price` | integer |  |
| `results[].location` | string |  |
| `results[].price_display` | string |  |
| `pagination` | object | page (always 1), per_page (number of ads returned), total_results, total_pages and next (null). |
| `pagination.next` | null |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |
| `pagination.total_pages` | null |  |
| `pagination.total_results` | null |  |

## Code examples in other languages

Ready-to-run examples live in the [`examples/`](examples) folder. Each one reads your key from the `PILOTERR_API_KEY` environment variable.

| Language | Ad | Search |
|---|---|---|
| cURL (Bash) | [`ad`](examples/curl/ad.sh) | [`search`](examples/curl/search.sh) |
| PHP | [`ad`](examples/php/ad.php) | [`search`](examples/php/search.php) |
| C# | [`ad`](examples/csharp/Ad.cs) | [`search`](examples/csharp/Search.cs) |
| Go | [`ad`](examples/go/ad.go) | [`search`](examples/go/search.go) |
| Java | [`ad`](examples/java/AdExample.java) | [`search`](examples/java/SearchExample.java) |
| Ruby | [`ad`](examples/ruby/ad.rb) | [`search`](examples/ruby/search.rb) |
| Node.js | [`ad`](examples/nodejs/ad.mjs) | [`search`](examples/nodejs/search.mjs) |

## Practical use cases

- **Listing monitoring** — Get alerted when new ads matching your criteria are published.
- **Price benchmarks** — Compute market prices per model, category or location.
- **Sourcing** — Find stock, vehicles, parts or equipment faster than manual browsing.
- **Market analytics** — Measure supply, turnover and pricing trends over time.
- **Data products** — Feed valuation models and dashboards with structured listings.

## Why Piloterr?

- **No infrastructure** — no proxies, headless browsers or CAPTCHA solving to run yourself.
- **Structured JSON** — stable, documented fields instead of brittle HTML selectors.
- **Pay per request** — transparent credit cost per endpoint, failed requests are retried for you.
- **One API key, hundreds of sources** — Craigslist plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=craigslist-scraper).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape Craigslist?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/craigslist/ad` **100**, `/v2/craigslist/search` **100**. See the [Piloterr website](https://www.piloterr.com?utm_source=github&utm_medium=referral&utm_campaign=craigslist-scraper) for plans.

### What data does the Craigslist API return?

Each endpoint returns structured JSON: **Craigslist Ad** — `id`, `url`, `name`, `image`, `price`, `images`; **Craigslist Search** — `results[]`, `results[].id`, `results[].url`, `results[].name`, `results[].price`, `results[].location`.

### Which languages are supported?

Any language that can make an HTTP request. This README shows Python and TypeScript; the [`examples/`](examples) folder contains cURL, PHP, C#, Go, Java, Ruby and Node.js.

## Official SDKs

Use Piloterr from your own language with a typed client:

| SDK | Package | Install |
| --- | --- | --- |
| Node.js | [`@piloterr/sdk`](https://www.npmjs.com/package/@piloterr/sdk) | `npm install @piloterr/sdk` |
| Python | [`piloterr`](https://pypi.org/project/piloterr/) | `pip install piloterr` |
| Go | [`piloterr-go`](https://pkg.go.dev/github.com/piloterr/piloterr-go) | `go get github.com/piloterr/piloterr-go` |
| .NET | [`Piloterr`](https://www.nuget.org/packages/Piloterr) | `dotnet add package Piloterr` |
| Ruby | [`piloterr`](https://rubygems.org/gems/piloterr) | `gem install piloterr` |
| PHP | [`piloterr/sdk`](https://packagist.org/packages/piloterr/sdk) | `composer require piloterr/sdk` |
| Java | [`piloterr-java`](https://github.com/piloterr/piloterr-java) | build from source, see its README |
| CLI | [`@piloterr/cli`](https://www.npmjs.com/package/@piloterr/cli) | `npm install -g @piloterr/cli` |
| MCP server | [`@piloterr/mcp`](https://www.npmjs.com/package/@piloterr/mcp) | `npx -y @piloterr/mcp` |

## Related scrapers

- [Agriaffaires Scraper API](https://github.com/piloterr/agriaffaires-scraper)
- [AllKeyShop Scraper API](https://github.com/piloterr/allkeyshop-scraper)
- [Amber Scraper API](https://github.com/piloterr/amberstudent-scraper)
- [Aqar Scraper API](https://github.com/piloterr/aqar-scraper)
- [Arabam Scraper API](https://github.com/piloterr/arabam-scraper)
- [Artnet Scraper API](https://github.com/piloterr/artnet-scraper)
- [All Piloterr scrapers on GitHub](https://github.com/piloterr)

## Support

- 💬 Join the [Piloterr Discord](https://discord.gg/CFj3ph8aHU) to ask questions and share what you build.
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=craigslist-scraper).
- 🔑 [Get your API key](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=craigslist-scraper).

---

<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=craigslist-scraper">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=craigslist-scraper">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>Craigslist is a trademark of its respective owner. This repository is not affiliated with or endorsed by Craigslist. Examples are released under the MIT license.</sub>
