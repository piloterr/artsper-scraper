<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=artsper-scraper"><img src="images/banner.png" alt="Artsper Scraper API by Piloterr – scrape Artsper data as JSON" width="100%"></a>
</p>

# Artsper Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=artsper-scraper) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr Artsper Scraper API** lets you extract public data from Artsper as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **Artsper Ad API** — Read one Artsper artwork: artist, price in euros, year, medium, support, size, description and photos.
- **Artsper Search API** — Search artworks on Artsper by category or listing URL, with artist, price in euros, size, image and next page.

Use it for listing monitoring, price benchmarks, stock sourcing or market analytics on second-hand and vehicle marketplaces.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [Artsper Ad API](#artsper-ad-api) | `/v2/artsper/ad` | 100 | Read one Artsper artwork |
| [Artsper Search API](#artsper-search-api) | `/v2/artsper/search` | 100 | Search artworks on Artsper by category or listing URL, with artist, price in euros, size, image and next page. |

## Table of contents

- [How it works](#how-it-works)
- [Artsper Ad API](#artsper-ad-api)
- [Artsper Search API](#artsper-search-api)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Practical use cases](#practical-use-cases)
- [Why Piloterr?](#why-piloterr)
- [FAQ](#faq)
- [Official SDKs](#official-sdks)
- [Related scrapers](#related-scrapers)
- [Support](#support)

## How it works

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=artsper-scraper).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## Artsper Ad API

Read one Artsper artwork: artist, price in euros, year, medium, support, size, description and photos.

`GET | POST https://api.piloterr.com/v2/artsper/ad` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Artsper artwork URL. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/artsper/ad",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://www.artsper.com/us/contemporary-artworks/painting/2500477/not-waiting-just-being",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type ArtsperAd = {
  id?: string;
  url?: string;
  name?: string;
  year?: number;
  image?: string;
  price?: number;
  artist?: string;
  images?: string[];
  medium?: string;
  surface?: string;
  category?: string;
  currency?: string;
  location?: string;
  width_cm?: number;
  height_cm?: number;
  artist_url?: string;
  description?: string;
  availability?: string;
  price_display?: string;
};

const params = new URLSearchParams({
  "query": "https://www.artsper.com/us/contemporary-artworks/painting/2500477/not-waiting-just-being",
});

const response = await fetch(`https://api.piloterr.com/v2/artsper/ad?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as ArtsperAd;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/artsper/ad
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://www.artsper.com/us/contemporary-artworks/painting/2500477/not-waiting-just-being"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "id": "2243454",
  "url": "https://www.artsper.com/us/contemporary-artworks/painting/2243454/endless-summer-sunset",
  "name": "Endless Summer Sunset",
  "year": 2024,
  "image": "https://media.artsper.com/artwork/2243454_1_m.jpg",
  "price": 5352,
  "artist": "Ruslana Levandovska",
  "images": [
    "https://media.artsper.com/artwork/2243454_1_m.jpg",
    "https://media.artsper.com/artwork/2243454_2_m.jpg"
  ],
  "medium": "oil",
  "surface": "canvas",
  "category": "Painting",
  "currency": "EUR",
  "location": "Canada",
  "width_cm": 50,
  "height_cm": 61,
  "artist_url": "https://www.artsper.com/us/contemporary-artists/canada/90933/ruslana-levandovska",
  "description": "In this evocative artwork, the artist masterfully captures a tranquil evening by the poolside, with elements that exude both serenity and…",
  "availability": "in_stock",
  "price_display": "€5,352"
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `id` | string | Artwork number on Artsper. |
| `url` | string | URL of the artwork page. |
| `name` | string | Title of the work. |
| `year` | integer | Year of creation. |
| `image` | string | Main photo URL. |
| `price` | integer | Price. |
| `artist` | string | Artist name. |
| `images` | string[] | Photo URLs. |
| `medium` | string | Technique, for example oil. |
| `surface` | string | Support, for example canvas. |
| `category` | string | Category of the work. |
| `currency` | string | Currency code of the price. |
| `location` | string | Country where the work was made. |
| `width_cm` | integer | Width in centimetres. |
| `height_cm` | integer | Height in centimetres. |
| `artist_url` | string | Artsper page of the artist. |
| `description` | string | Description published by the site. |
| `availability` | string | in_stock, out_of_stock or null. |
| `price_display` | string | Price as shown on the page. |

## Artsper Search API

Search artworks on Artsper by category or listing URL, with artist, price in euros, size, image and next page.

`GET | POST https://api.piloterr.com/v2/artsper/search` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | A category word or the URL of a listing page on artsper.com. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/artsper/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "painting",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type ArtsperSearch = {
  results?: {
    id?: string;
    url?: string;
    name?: string;
    image?: string;
    price?: number;
    artist?: string;
    category?: string;
    currency?: string;
    artist_url?: string;
    dimensions?: string;
    price_display?: string;
  }[];
  pagination?: {
    next?: string;
    page?: number;
    per_page?: number;
    total_pages?: number;
    total_results?: unknown;
  };
};

const params = new URLSearchParams({
  "query": "painting",
});

const response = await fetch(`https://api.piloterr.com/v2/artsper/search?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as ArtsperSearch;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/artsper/search
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "painting"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "id": "2243454",
      "url": "https://www.artsper.com/us/contemporary-artworks/painting/2243454/endless-summer-sunset",
      "name": "Endless Summer Sunset",
      "image": "https://media.artsper.com/artwork/2243454_1_grid.jpg",
      "price": 5350,
      "artist": "Ruslana Levandovska",
      "category": "Painting",
      "currency": "EUR",
      "artist_url": "https://www.artsper.com/us/contemporary-artists/canada/90933/ruslana-levandovska",
      "dimensions": "61 x 50.8 x 1.5 cm",
      "price_display": "€5,350"
    },
    {
      "id": "1281051",
      "url": "https://www.artsper.com/us/contemporary-artworks/painting/1281051/inside-outside-il-eut-changement-puis-la-situation-changea",
      "name": "Inside, Outside, Il eut changement puis la situation changea",
      "image": "https://media.artsper.com/artwork/1281051_1_grid.jpg",
      "price": 2490,
      "artist": "Remi Delaplace",
      "category": "Painting",
      "currency": "EUR",
      "artist_url": "https://www.artsper.com/us/contemporary-artists/france/334/remi-delaplace",
      "dimensions": "60 x 80 x 3 cm",
      "price_display": "€2,490"
    }
  ],
  "pagination": {
    "next": "https://www.artsper.com/us/contemporary-artworks/painting?page=2",
    "page": 1,
    "per_page": 93,
    "total_pages": 100,
    "total_results": null
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] | Artworks of the page: id, name, url, artist, artist_url, price, price_display, currency, category, dimensions and image. |
| `results[].id` | string |  |
| `results[].url` | string |  |
| `results[].name` | string |  |
| `results[].image` | string |  |
| `results[].price` | integer |  |
| `results[].artist` | string |  |
| `results[].category` | string |  |
| `results[].currency` | string |  |
| `results[].artist_url` | string |  |
| `results[].dimensions` | string |  |
| `results[].price_display` | string |  |
| `pagination` | object | page, per_page, total_results (null), total_pages and next (URL of the next page, or null). |
| `pagination.next` | string |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |
| `pagination.total_pages` | integer |  |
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
- **One API key, hundreds of sources** — Artsper plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=artsper-scraper).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape Artsper?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/artsper/ad` **100**, `/v2/artsper/search` **100**. See the [Piloterr website](https://www.piloterr.com?utm_source=github&utm_medium=referral&utm_campaign=artsper-scraper) for plans.

### What data does the Artsper API return?

Each endpoint returns structured JSON: **Artsper Ad** — `id`, `url`, `name`, `year`, `image`, `price`; **Artsper Search** — `results[]`, `results[].id`, `results[].url`, `results[].name`, `results[].image`, `results[].price`.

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
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=artsper-scraper).
- 🔑 [Get your API key](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=artsper-scraper).

---

<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=artsper-scraper">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=artsper-scraper">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>Artsper is a trademark of its respective owner. This repository is not affiliated with or endorsed by Artsper. Examples are released under the MIT license.</sub>
