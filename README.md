<div align="center">

# Dataify — Web Data Infrastructure for AI Agents

**The web wasn't built for agents. We make it accessible.**

Give your AI agent real-time access to any website — search engines, e-commerce, social media, and more.
No blocks. No CAPTCHAs. Structured data out of the box.

[![MCP Server](https://img.shields.io/badge/MCP_Server-140%2B_Tools-blue?style=for-the-badge)](https://github.com/dataify-server/mcp)
[![CLI](https://img.shields.io/badge/CLI-Terminal_Access-green?style=for-the-badge)](https://github.com/dataify-server/cli)
[![Go SDK](https://img.shields.io/badge/Go_SDK-Type_Safe-00ADD8?style=for-the-badge)](https://github.com/dataify-server/dataify-sdk-go)
[![TypeScript SDK](https://img.shields.io/badge/TS_SDK-Fully_Typed-3178C6?style=for-the-badge)](https://github.com/dataify-server/dataify-sdk-ts)
[![Python SDK](https://img.shields.io/badge/Python_SDK-Async_First-3776AB?style=for-the-badge)](https://github.com/dataify-server/dataify-sdk-python)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow?style=for-the-badge)](https://opensource.org/licenses/MIT)

[Get Started](#-quick-start) · [Documentation](https://docs.dataify.com) · [MCP Server](https://github.com/dataify-server/mcp)

</div>

---

## Why Dataify?

| | Dataify | Typical alternatives |
|---|---|---|
| **MCP Tools** | 140+ tools across 23 groups | 10–60 tools |
| **Search Engines** | Google, Bing, Yandex, DuckDuckGo — 42 SERP tools with fine-grained types (News, Images, Maps, Shopping, Flights, Hotels, Scholar, Patents…) | Single search endpoint |
| **Social Media** | Facebook, Instagram, TikTok, YouTube, Twitter/X, LinkedIn, Reddit | Partial coverage |
| **E-commerce** | Amazon, Walmart, eBay, Airbnb | Amazon + 1–2 others |
| **Web Unlocker** | JS rendering, geo-proxy, resource blocking, wait conditions, custom headers/cookies | Basic fetch |
| **Deployment** | Hosted MCP (HTTP + SSE) / Local npx stdio | Usually one mode |
| **Languages** | English + 中文 documentation | English only |

---

## The Stack

<table>
<tr>
<td width="50%">

### [dataify-mcp](https://github.com/dataify-server/mcp)
MCP server with **140+ tools** — web unlocker, 42 SERP endpoints, 90+ scraper builder tools. Supports hosted HTTP/SSE and local npx stdio.

</td>
<td width="50%">

### [dataify-cli](https://github.com/dataify-server/cli)
Command-line interface for coding agents and terminal workflows. Pipe web data directly into your scripts and pipelines.

</td>
</tr>
<tr>
<td width="50%">

### [dataify-skills](https://github.com/dataify-server/skills)
Pre-built data extraction skills for common scenarios — product monitoring, lead enrichment, content aggregation.

</td>
<td width="50%">

### [dataify-plugin](https://github.com/dataify-server/plugin)
Plugin integrations for popular platforms and automation frameworks.

</td>
</tr>
<tr>
<td width="50%">

### [dataify-sdk-go](https://github.com/dataify-server/dataify-sdk-go)
Official Go SDK with full type safety and idiomatic Go client. 71 API runtime tools for SERP, Web Unlocker, and Scraper Builder.

</td>
<td width="50%">

### [dataify-sdk-ts](https://github.com/dataify-server/dataify-sdk-ts)
Official TypeScript SDK — fully typed client library for all Dataify open APIs. Supports scraper tools, SERP, and Web Unlocker.

</td>
</tr>
<tr>
<td width="50%">

### [dataify-sdk-python](https://github.com/dataify-server/dataify-sdk-python)
Python SDK with async-first design, full type annotations, and dual transport (Streamable HTTP + SSE). Supports 35+ platform scrapers.

</td>
<td width="50%">

</td>
</tr>
</table>

---

## What Can You Build?

| Use Case | Recommended Stack |
|---|---|
| **AI research agent** | MCP Server — search + scrape in one conversation |
| **Coding agent** (Cursor, Claude Code, Windsurf) | CLI or MCP — get live docs, API references, package info |
| **Price monitoring** | Scraper Builder — Amazon, Walmart, eBay structured data |
| **Social media analytics** | Scraper Builder — TikTok, Instagram, YouTube, Twitter |
| **Lead enrichment** | Scraper Builder — LinkedIn, Crunchbase, company data |
| **SEO & SERP tracking** | SERP API — 42 search tools across 4 engines |
| **Job market intelligence** | Scraper Builder — Indeed, Glassdoor, LinkedIn Jobs |
| **Real estate data** | Scraper Builder — Zillow listings and property data |

---

## Quick Start

### Option 1: Hosted MCP (zero setup)

Point any MCP-compatible client to the hosted endpoint:

```
https://mcp.dataify.com/mcp?token=YOUR_TOKEN
```

SSE endpoint also available:

```
https://mcp.dataify.com/sse?token=YOUR_TOKEN
```

### Option 2: Local npx (stdio)

Add to your MCP client config (Claude Desktop, Cursor, etc.):

```json
{
  "mcpServers": {
    "dataify": {
      "command": "npx",
      "args": ["@dataify/dataify-mcp"],
      "env": {
        "DATAIFY_API_TOKEN": "YOUR_TOKEN",
        "GROUPS": "web_unlocker,google_serp,amazon,youtube"
      }
    }
  }
}
```

### Option 3: CLI

```bash
npx @dataify/cli search "latest AI news" --format markdown
npx @dataify/cli scrape https://example.com --output result.md
```

### Option 4: SDKs

**Go:**
```bash
go get github.com/dataify-server/dataify-sdk-go
```
```go
client := dataify.NewClient("YOUR_DATAIFY_API_TOKEN")
resp, err := client.Google.Search(ctx, dataify.GoogleSearchRequest{Q: "coffee", JSON: "1"})
```

**TypeScript:**
```bash
npm install dataify-sdk
```
```typescript
const client = new DataifyClient({ apiKey: "YOUR_DATAIFY_API_TOKEN" });
const result = await client.tools.googleSearch({ q: "coffee" });
```

**Python:**
```bash
pip install dataify-mcp
```
```python
from dataify import DataifyClient
client = DataifyClient(api_key="YOUR_DATAIFY_API_TOKEN")
result = await client.google.search(q="coffee")
```

---

## Tool Groups

Select exactly the tools you need via the `GROUPS` parameter:

| Group | Description | Example Tools |
|---|---|---|
| `web_unlocker` | Render & extract any webpage | JS rendering, geo-proxy, screenshots |
| `google_serp` | Google Search (17 types) | Web, News, Images, Maps, Shopping, Flights, Hotels, Scholar, Patents… |
| `bing_serp` | Bing Search (6 types) | Web, Images, Maps, News, Shopping, Videos |
| `yandex_serp` | Yandex Search | Web search |
| `duckduckgo_serp` | DuckDuckGo Search | Web search |
| `amazon` | Amazon data | Products, comments, sellers, listings |
| `youtube` | YouTube data | Videos, comments, transcripts, audio, profiles |
| `facebook` | Facebook data | Posts, comments, profiles, events |
| `instagram` | Instagram data | Comments, profiles, reels |
| `tiktok` | TikTok data | Posts, comments, profiles, shop |
| `twitter` | Twitter/X data | Posts, profiles |
| `linkedin` | LinkedIn data | Company info, job listings |
| `reddit` | Reddit data | Posts, comments |
| `walmart` | Walmart products | Product details |
| `ebay` | eBay listings | Item info |
| `indeed` | Indeed jobs | Companies, job listings |
| `glassdoor` | Glassdoor data | Companies, job listings |
| `booking` | Booking.com | Hotel listings |
| `airbnb` | Airbnb listings | Property details |
| `zillow` | Zillow real estate | Property listings |
| `crunchbase` | Crunchbase data | Company profiles |
| `github` | GitHub data | Repository info |
| `google_play_store` | Google Play | App details |

---

## Supported Clients

Works with any MCP-compatible AI tool:

- **Claude Desktop** / **Claude Code** — via hosted MCP or npx
- **Cursor** / **Windsurf** — via MCP config
- **Custom agents** — via HTTP/SSE endpoint or stdio

---

## Documentation

- [MCP Server README](https://github.com/dataify-server/mcp#readme)
- [Go SDK](https://github.com/dataify-server/dataify-sdk-go#readme)
- [TypeScript SDK](https://github.com/dataify-server/dataify-sdk-ts#readme)
- [Python SDK](https://github.com/dataify-server/dataify-sdk-python#readme)
- [中文文档](https://github.com/dataify-server/mcp/blob/main/README.zh-CN.md)
- [API Documentation](https://docs.dataify.com)

---

<div align="center">

**Built for the AI-native web.**

[Get Your API Token](https://dataify.com) · [MCP Server](https://github.com/dataify-server/mcp) · [Report Issues](https://github.com/dataify-server/mcp/issues)

</div>
