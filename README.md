<div align="center">
  
<a href="https://www.dataify.com/en" target="_blank">
<img width="1200" height="370" alt="image" src="https://github.com/user-attachments/assets/4144ddf5-d73a-47a5-9d8f-883e0be5039f" />
</div>

<div align="center">

# Dataify — Web Data Infrastructure for AI Agents

Welcome to Dataify on GitHub!

Fresh, structured web data for AI agents and every team that depends on reliable online information.

Give AI agents access to supported public web data through hosted MCP, a local MCP package, a CLI, reusable agent skills, and language SDKs.

Whether you're scraping websites, collecting search results, or powering AI workflows, Dataify helps you turn the live web into data you can use.

[![MCP Server](https://img.shields.io/badge/MCP-Hosted_%2B_Local-blue?style=for-the-badge)](https://github.com/dataify-server/mcp)
[![CLI](https://img.shields.io/badge/CLI-dataify--mcp--cli-green?style=for-the-badge)](https://github.com/dataify-server/cli)
[![Go SDK](https://img.shields.io/badge/SDK-Go-00ADD8?style=for-the-badge)](https://github.com/dataify-server/dataify-sdk-go)
[![Java SDK](https://img.shields.io/badge/SDK-Java-ED8B00?style=for-the-badge)](https://github.com/dataify-server/dataify-sdk-java)
[![TypeScript SDK](https://img.shields.io/badge/SDK-TypeScript-3178C6?style=for-the-badge)](https://github.com/dataify-server/dataify-sdk-ts)
[![Python SDK](https://img.shields.io/badge/SDK-Python-3776AB?style=for-the-badge)](https://github.com/dataify-server/dataify-sdk-python)
[![Quickstart](https://img.shields.io/badge/Quickstart-Templates-7B61FF?style=for-the-badge)](https://github.com/dataify-server/dataify-quickstart-templates)

[Get Started](#quick-start) · [Quickstart Templates](https://github.com/dataify-server/dataify-quickstart-templates) · [Documentation](https://doc.dataify.com) · [MCP Server](https://github.com/dataify-server/mcp) · [Skills](https://github.com/dataify-server/skills)

</div>

---

## Why Dataify

Agents need current sources, readable pages and structured results. The public web is dynamic, fragmented and often difficult to access reliably. Dataify gives your workflow one place to discover, retrieve and deliver the data it needs.

Use the same foundation for a quick question, a research agent or a production pipeline. Start with the smallest interface that fits your job, then add products as the workflow grows.

- **Built for agents.** MCP, Skills and SDKs keep live web data close to the tools your agent already uses.
- **From source to context.** Search, extract, map, scrape and monitor without stitching together a separate path for every request.
- **Clear boundaries.** Product docs and repository READMEs show the current interface, setup and supported workflows.

## What Dataify Provides

Start with the outcome you need, then choose the smallest tool that gets you there.

| I want to… | Use | What I get |
| --- | --- | --- |
| Connect an AI agent | [MCP](https://github.com/dataify-server/mcp) · [Skills](https://github.com/dataify-server/skills) | Tools inside your agent |
| Search the live web | [Search API](https://www.dataify.com/en/products/search) · [SERP API](https://www.dataify.com/en/products/serp-api) | Results with source URLs |
| Read a page or discover a site | [Extract](https://www.dataify.com/products/extract) · [Map](https://www.dataify.com/products/map) | Clean content and page links |
| Collect structured records | [Web Scraper API](https://www.dataify.com/en/products/web-scraper) | JSON, CSV and XLSX records |
| Unlock dynamic or protected pages | [Web Unlocker API](https://www.dataify.com/en/products/universal-scraping) | HTML or PNG from public pages |
| Collect video, audio and captions | [Video Scraper API](https://www.dataify.com/en/products/video-scraping) | Media, metadata and subtitles |
| Track changes over time | [Monitor API](https://www.dataify.com/products/monitor) | Scheduled checks and webhooks |
| Build datasets for training and RAG | [Dataset Store](https://www.dataify.com/products/dataset/store) | Text, image, audio and video data |
| Browse ready-made collection workflows | [Scraper Store](https://www.dataify.com/products/scrapers) | Prebuilt scrapers and custom collection paths |

## Built for the work around the data.

Use the same foundation for research, automation, monitoring and production pipelines.

<table width="100%"><tbody>
<tr bgcolor="#f6f8fa"><td width="50%" align="left"><strong>AI research &amp; agents</strong></td><td width="50%" align="left"><strong>Market intelligence</strong></td></tr>
<tr><td>Give an agent live sources, page context and repeatable web actions.</td><td>Track products, prices, reviews and public signals across sites.</td></tr>
<tr bgcolor="#f6f8fa"><td width="50%" align="left"><strong>Training &amp; RAG data</strong></td><td width="50%" align="left"><strong>Change monitoring</strong></td></tr>
<tr><td>Collect source-linked text and structured records for retrieval pipelines.</td><td>Watch pages on a schedule and route meaningful changes to your systems.</td></tr>
<tr bgcolor="#f6f8fa"><td width="50%" align="left"><strong>Data operations</strong></td><td width="50%" align="left"><strong>Developer workflows</strong></td></tr>
<tr><td>Move from a one-off request to a repeatable, observable collection flow.</td><td>Use MCP, CLI or an SDK without rebuilding the same plumbing.</td></tr>
</tbody></table>

## Repositories

| Repository | Purpose |
|---|---|
| [mcp](https://github.com/dataify-server/mcp) | Hosted MCP connection guidance and a local npm stdio MCP package for Dataify tools. |
| [cli](https://github.com/dataify-server/cli) | Cross-platform CLI for listing, inspecting, and calling tools exposed by the hosted Dataify MCP service. |
| [skills](https://github.com/dataify-server/skills) | Reusable skills and scripts for routing, searching, scraping, asynchronous tasks, and business intelligence workflows. |
| [dataify-quickstart-templates](https://github.com/dataify-server/dataify-quickstart-templates) | Unified navigation for Dataify products, documentation, SDKs, CLI, MCP, datasets, network services, and solutions. |
| [plugin](https://github.com/dataify-server/plugin) | OpenClaw/ClawHub bundle plugin that registers the remote Dataify MCP server and usage guidance. |
| [dataify-sdk-go](https://github.com/dataify-server/dataify-sdk-go) | Go SDK for API-key-based SERP, Web Unlocker, Scraper Builder, task-status, and result-download APIs. |
| [dataify-sdk-java](https://github.com/dataify-server/dataify-sdk-java) | Java 8-compatible SDK for API-key-based SERP, Web Unlocker, and Scraper Builder APIs. |
| [dataify-sdk-ts](https://github.com/dataify-server/dataify-sdk-ts) | Typed TypeScript SDK for Dataify public APIs, including task status and result downloads. |
| [dataify-sdk-python](https://github.com/dataify-server/dataify-sdk-python) | Synchronous, standard-library Python SDK for direct REST calls, task status, and result downloads. |
| [dataify-server](https://github.com/dataify-server/dataify-server) | This public repository overview. |

## Quick Start

### Hosted MCP

Use Streamable HTTP when supported by your MCP client:

```text
https://mcp.dataify.com/mcp?token=YOUR_DATAIFY_TOKEN&tools=web_unlocker,google_serp,amazon,youtube
```

For clients that require SSE:

```text
https://mcp.dataify.com/sse?token=YOUR_DATAIFY_TOKEN&tools=web_unlocker,google_serp,amazon,youtube
```

The `tools` query parameter selects hosted MCP tool groups. Add only the groups required by your workflow. See the [MCP README](https://github.com/dataify-server/mcp#readme) for the current group list and client-specific configuration.

> Treat the API token as a password. Prefer your MCP client's secret storage or environment-variable interpolation, and do not commit a real token.

### Local MCP over stdio

The local npm package calls public Dataify APIs directly. It is not identical to the hosted service: tools that require internal MySQL, ClickHouse, or Redis data stores may be visible for compatibility but are unsupported locally.

```json
{
  "mcpServers": {
    "dataify": {
      "command": "npx",
      "args": ["@dataify/dataify-mcp"],
      "env": {
        "DATAIFY_API_TOKEN": "YOUR_DATAIFY_TOKEN",
        "GROUPS": "web_unlocker,google_serp,amazon,youtube"
      }
    }
  }
}
```

For local stdio, `GROUPS` selects tool groups and `TOOLS` can select individual tool names.

### CLI

The npm package is `dataify-mcp-cli`. It connects to the hosted MCP endpoint.

```bash
# List tools available to the token
npx dataify-mcp-cli tools --token YOUR_DATAIFY_TOKEN

# Inspect one tool
npx dataify-mcp-cli schema google_search --token YOUR_DATAIFY_TOKEN

# Call Google Search
npx dataify-mcp-cli google_search --q "latest AI news" --json 1 --token YOUR_DATAIFY_TOKEN

# Call Web Unlocker
npx dataify-mcp-cli request_web_unlocker --url https://example.com --type html --token YOUR_DATAIFY_TOKEN
```

You can also save the token with `dataify config set`, or provide it through `DATAIFY_API_TOKEN`. See the [CLI README](https://github.com/dataify-server/cli#readme) for configuration, interactive mode, and generic `call` syntax. The CLI requires Node.js 18.17 or newer.

### Go SDK

```bash
go get github.com/dataify-server/dataify-sdk-go
```

```go
token := dataify.TokenFromEnv()
client := dataify.NewClient(token)
resp, err := client.Google.Search(ctx, dataify.GoogleSearchRequest{
    Q:    "coffee",
    JSON: "1",
})
```

The Go SDK also provides `client.Scraper.TaskStatus`, `DownloadTaskResult`, and `DownloadTaskFile`. New integrations should set `DATAIFY_API_TOKEN`; `DATAIFY_TOKEN` and `DATAIFY_API_KEY` remain compatibility aliases.

### Java SDK

The Java SDK currently builds from source with JDK 8+ and Maven 3+:

```bash
git clone https://github.com/dataify-server/dataify-sdk-java.git
cd dataify-sdk-java
mvn package
```

```java
DataifyClient client = DataifyClient.create("YOUR_DATAIFY_API_TOKEN");

RawResponse response = client.google().search(
    new GoogleSearchRequest()
        .setQ("coffee")
        .setJson("1")
);
```

### TypeScript SDK

```bash
npm install dataify-sdk
```

```typescript
import { DataifyClient } from "dataify-sdk";

const client = new DataifyClient({
  apiKey: process.env.DATAIFY_API_TOKEN,
});

const result = await client.tools.google({ q: "coffee" });
```

Task workflows use `client.scraper.getTaskStatus`, `downloadTaskResult`, and `downloadTaskFile`. File downloads support JSON, CSV, and XLSX.

### Python SDK

The Python SDK is synchronous and calls Dataify REST APIs directly; it does not use MCP transport.

```bash
pip install dataify-sdk
```

```python
from dataify_sdk import DataifyClient
from dataify_sdk.tools.googlesearch import google_search

client = DataifyClient(token="YOUR_DATAIFY_API_TOKEN")
result = google_search(q="coffee", client=client)
```

Python 3.10 or newer is required. The client also provides `query_scraper_task_status` and `download_scraper_task_result`; downloads support JSON, CSV, and XLSX. `DATAIFY_API_TOKEN` is the preferred environment variable, with `DATAIFY_TOKEN` retained for compatibility.

## Tool Selection

Hosted MCP and local stdio use different selection mechanisms:

| Runtime | Selection mechanism | Example |
|---|---|---|
| Hosted MCP | `tools` URL query parameter | `tools=web_unlocker,google_serp,youtube` |
| Local npm MCP | `GROUPS` environment variable | `GROUPS=web_unlocker,google_serp,youtube` |
| Local npm MCP | `TOOLS` environment variable | `TOOLS=google_search,request_web_unlocker` |

Common hosted groups include:

`user_info`, `web_unlocker`, `google_serp`, `bing_serp`, `yandex_serp`, `duckduckgo_serp`, `amazon`, `youtube`, `facebook`, `instagram`, `reddit`, `walmart`, `google`, `booking`, `indeed`, `airbnb`, `google_play_store`, `github`, `tiktok`, `linkedin`, `glassdoor`, `twitter`, `crunchbase`, `zillow`, and `ebay`.

The available tools within each group can change. Inspect them through your MCP client or run:

```bash
npx dataify-mcp-cli tools --token YOUR_DATAIFY_TOKEN
```

## Documentation

- [Product and API documentation](https://doc.dataify.com)
- [MCP Server README](https://github.com/dataify-server/mcp#readme)
- [MCP Server 中文说明](https://github.com/dataify-server/mcp/blob/main/README.zh-CN.md)
- [CLI README](https://github.com/dataify-server/cli#readme)
- [Skills README](https://github.com/dataify-server/skills#readme)
- [Quickstart Templates](https://github.com/dataify-server/dataify-quickstart-templates#readme)
- [Quickstart Templates 中文说明](https://github.com/dataify-server/dataify-quickstart-templates/blob/main/README.zh-CN.md)
- [Plugin README](https://github.com/dataify-server/plugin#readme)
- [Go SDK README](https://github.com/dataify-server/dataify-sdk-go#readme)
- [Java SDK README](https://github.com/dataify-server/dataify-sdk-java#readme)
- [TypeScript SDK README](https://github.com/dataify-server/dataify-sdk-ts#readme)
- [Python SDK README](https://github.com/dataify-server/dataify-sdk-python#readme)

The repository runs an automated README validation on changes and every Monday. It checks that every public `dataify-server` repository is linked here, verifies the documented npm/PyPI packages and documentation endpoint, and rejects known obsolete package names and URLs.

## Common questions

### What's the best place to start?

Create a Dataify API token, then choose MCP for an agent workflow or an SDK for an application.

### Which tool should I use for search and extraction?

Use Search or SERP APIs to find sources, then Extract, Map or Scraper API when you need page content or structured records.

### Can I use Dataify with Claude Code, Codex or Cursor?

Yes. Hosted MCP, Skills and the CLI are designed for compatible agent and coding workflows.

### Where are availability and costs documented?

Check the linked product documentation and each repository README for current availability, usage and account requirements.

## License

Licensing is defined by each repository. Check the repository's `LICENSE` file and package metadata before redistribution or integration.

---

<div align="center">

[Dataify Dashboard](https://www.dataify.com/dashboard) · [Documentation](https://doc.dataify.com) · [MCP Server](https://github.com/dataify-server/mcp) · [Report MCP Issues](https://github.com/dataify-server/mcp/issues)

</div>
