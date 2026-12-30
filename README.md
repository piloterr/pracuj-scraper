<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=pracuj-scraper"><img src="images/banner.png" alt="Pracuj Scraper API by Piloterr – scrape Pracuj data as JSON" width="100%"></a>
</p>

# Pracuj Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=pracuj-scraper) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr Pracuj Scraper API** lets you extract public data from Pracuj as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **Pracuj Job API** — Read one Pracuj.pl job ad from its offer URL: title, employer, location, contract, work mode, salary, dates and a summary.
- **Pracuj Search API** — Search job offers on Pracuj.pl by keyword or search URL: title, employer, location, contract, dates, salary and pagination.

Use it for listing monitoring, price benchmarks, stock sourcing or market analytics on second-hand and vehicle marketplaces.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [Pracuj Job API](#pracuj-job-api) | `/v2/pracuj/job` | 100 | Read one Pracuj.pl job ad from its offer URL |
| [Pracuj Search API](#pracuj-search-api) | `/v2/pracuj/search` | 100 | Search job offers on Pracuj.pl by keyword or search URL |

## Table of contents

- [How it works](#how-it-works)
- [Pracuj Job API](#pracuj-job-api)
- [Pracuj Search API](#pracuj-search-api)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Practical use cases](#practical-use-cases)
- [Why Piloterr?](#why-piloterr)
- [FAQ](#faq)
- [Official SDKs](#official-sdks)
- [Related scrapers](#related-scrapers)
- [Support](#support)

## How it works

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=pracuj-scraper).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## Pracuj Job API

Read one Pracuj.pl job ad from its offer URL: title, employer, location, contract, work mode, salary, dates and a summary.

`GET | POST https://api.piloterr.com/v2/pracuj/job` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | URL of one job offer on www.pracuj.pl; its path contains ,oferta, followed by the offer number. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/pracuj/job",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://www.pracuj.pl/praca/magazynier-m-k-wroclaw-graniczna-8b,oferta,1005263574",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type PracujJob = {
  id?: string;
  url?: string;
  title?: string;
  salary?: number;
  company?: string;
  deadline?: string;
  location?: string;
  posted_at?: string;
  work_mode?: string;
  description?: string;
  contract_type?: string;
  salary_display?: string;
  employment_type?: string;
};

const params = new URLSearchParams({
  "query": "https://www.pracuj.pl/praca/magazynier-m-k-wroclaw-graniczna-8b,oferta,1005263574",
});

const response = await fetch(`https://api.piloterr.com/v2/pracuj/job?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as PracujJob;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/pracuj/job
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://www.pracuj.pl/praca/magazynier-m-k-wroclaw-graniczna-8b,oferta,1005263574"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "id": "1005263574",
  "url": "https://www.pracuj.pl/praca/magazynier-m-k-wroclaw-graniczna-8b,oferta,1005263574",
  "title": "Magazynier (m/k)",
  "salary": 6000,
  "company": "ACTIVESHOP sp. z o.o.",
  "deadline": "2027-01-06T22:59:59Z",
  "location": "Graniczna 8b, Fabryczna, Wrocław",
  "posted_at": "2026-12-28T16:00:00Z",
  "work_mode": "praca stacjonarna",
  "description": "Twój zakres obowiązków, kompletowanie i przygotowywanie towaru do wysyłki,, załadunek oraz rozładunek towaru zgodnie z dokumentami dostaw…",
  "contract_type": "umowa o pracę",
  "salary_display": "6 000–6 800 zł brutto / mies.",
  "employment_type": "pełny etat"
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `id` | string | Offer number taken from the URL. |
| `url` | string | Address of the offer. |
| `title` | string | Job title. |
| `salary` | integer | Lower bound of the advertised pay, or null when none is shown. |
| `company` | string | Employer name shown on the offer. |
| `deadline` | string | Date and time the offer expires, UTC. |
| `location` | string | Workplace address or city; several are separated by commas. |
| `posted_at` | string | Date and time of the latest publication, UTC. |
| `work_mode` | string | On site, hybrid or remote, in Polish. |
| `description` | string | Summary of the offer text, which can end with three dots. |
| `contract_type` | string | Contract types in Polish, separated by commas. |
| `salary_display` | string | Pay range with currency, gross or net and period, or null. |
| `employment_type` | string | Working time, such as full time, in Polish. |

## Pracuj Search API

Search job offers on Pracuj.pl by keyword or search URL: title, employer, location, contract, dates, salary and pagination.

`GET | POST https://api.piloterr.com/v2/pracuj/search` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | A keyword, or a keyword search URL of www.pracuj.pl, which contains ;kw in its path. |
| `page` | number | — | Result page, starting at 1. A value above 1 replaces the page number of a search URL. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/pracuj/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "developer",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type PracujSearch = {
  results?: {
    id?: string;
    url?: string;
    title?: string;
    salary?: unknown;
    company?: string;
    deadline?: string;
    location?: string;
    posted_at?: string;
    company_url?: string;
    description?: string;
    company_logo?: string;
    contract_type?: string;
    salary_display?: unknown;
  }[];
  pagination?: {
    next?: string;
    page?: number;
    per_page?: number;
    total_pages?: number;
    total_results?: number;
  };
};

const params = new URLSearchParams({
  "query": "developer",
});

const response = await fetch(`https://api.piloterr.com/v2/pracuj/search?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as PracujSearch;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/pracuj/search
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "developer"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "id": "1005283080",
      "url": "https://www.pracuj.pl/praca/junior-software-engineer-f-m-poznan-wierzbiecice-1c,oferta,1005283080",
      "title": "Junior Software Engineer (f/m)",
      "salary": null,
      "company": "PHOENIX CONTACT BUSINESS SERVICES SPÓŁKA Z OGRANICZONĄ ODPOWIEDZIALNOŚCIĄ",
      "deadline": "2027-01-17T22:59:59Z",
      "location": "Poznań, Wilda",
      "posted_at": "2026-12-28T16:08:34.663Z",
      "company_url": "https://pracodawcy.pracuj.pl/company/1074227408",
      "description": "Your responsibilities, Development of new features and maintenance of existing features of clipx ENGINEER, Creating and maintaining unit …",
      "company_logo": "https://logos.gpcdn.pl/loga-firm/1074227408/94210000-56be-0050-f0ac-08de9175f468_280x280.png",
      "contract_type": "Umowa o pracę",
      "salary_display": null
    },
    {
      "id": "1005285851",
      "url": "https://www.pracuj.pl/praca/senior-back-end-developer-java-aws-warszawa,oferta,1005285851",
      "title": "Senior Back-end Developer Java / AWS",
      "salary": 90,
      "company": "Cyclad",
      "deadline": "2027-01-20T22:59:59Z",
      "location": "Warszawa",
      "posted_at": "2026-12-28T16:01:45.977Z",
      "company_url": "https://pracodawcy.pracuj.pl/company/20005890",
      "description": "Your responsibilities, Design, develop, and maintain scalable, secure, and high-quality back-end applications., Collaborate with business…",
      "company_logo": "https://logos.gpcdn.pl/loga-firm/20005890/2c580000-43a8-f403-6c0c-08d9f5f2c7b4_280x280.png",
      "contract_type": "Kontrakt B2B",
      "salary_display": "90–120 zł netto (+ VAT) / godz."
    }
  ],
  "pagination": {
    "next": "https://www.pracuj.pl/praca/developer;kw?pn=2",
    "page": 1,
    "per_page": 50,
    "total_pages": 14,
    "total_results": 688
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] | Offer cards: id, title, url, company, company_url, company_logo, location, description, contract_type, posted_at, deadline, salary and salary_display. |
| `results[].id` | string |  |
| `results[].url` | string |  |
| `results[].title` | string |  |
| `results[].salary` | null |  |
| `results[].company` | string |  |
| `results[].deadline` | string |  |
| `results[].location` | string |  |
| `results[].posted_at` | string |  |
| `results[].company_url` | string |  |
| `results[].description` | string |  |
| `results[].company_logo` | string |  |
| `results[].contract_type` | string |  |
| `results[].salary_display` | null |  |
| `pagination` | object | page, per_page, total_results, total_pages and next, the URL of the following page or null. |
| `pagination.next` | string |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |
| `pagination.total_pages` | integer |  |
| `pagination.total_results` | integer |  |

## Code examples in other languages

Ready-to-run examples live in the [`examples/`](examples) folder. Each one reads your key from the `PILOTERR_API_KEY` environment variable.

| Language | Job | Search |
|---|---|---|
| cURL (Bash) | [`job`](examples/curl/job.sh) | [`search`](examples/curl/search.sh) |
| PHP | [`job`](examples/php/job.php) | [`search`](examples/php/search.php) |
| C# | [`job`](examples/csharp/Job.cs) | [`search`](examples/csharp/Search.cs) |
| Go | [`job`](examples/go/job.go) | [`search`](examples/go/search.go) |
| Java | [`job`](examples/java/JobExample.java) | [`search`](examples/java/SearchExample.java) |
| Ruby | [`job`](examples/ruby/job.rb) | [`search`](examples/ruby/search.rb) |
| Node.js | [`job`](examples/nodejs/job.mjs) | [`search`](examples/nodejs/search.mjs) |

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
- **One API key, hundreds of sources** — Pracuj plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=pracuj-scraper).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape Pracuj?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/pracuj/job` **100**, `/v2/pracuj/search` **100**. See the [Piloterr website](https://www.piloterr.com?utm_source=github&utm_medium=referral&utm_campaign=pracuj-scraper) for plans.

### What data does the Pracuj API return?

Each endpoint returns structured JSON: **Pracuj Job** — `id`, `url`, `title`, `salary`, `company`, `deadline`; **Pracuj Search** — `results[]`, `results[].id`, `results[].url`, `results[].title`, `results[].salary`, `results[].company`.

### How do I paginate Pracuj results?

Use the `page` parameter and keep requesting while the response indicates more results.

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
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=pracuj-scraper).
- 🔑 [Get your API key](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=pracuj-scraper).

---

<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=pracuj-scraper">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=pracuj-scraper">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>Pracuj is a trademark of its respective owner. This repository is not affiliated with or endorsed by Pracuj. Examples are released under the MIT license.</sub>
