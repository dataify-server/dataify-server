<div align="center">

# Dataify — Web Data Infrastructure for AI Agents

Give AI agents access to supported public web data through hosted MCP, a local MCP package, a CLI, reusable agent skills, and language SDKs.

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

## What Dataify Provides

- **Web Unlocker** for rendered HTML or PNG output, with proxy, header, cookie, resource-blocking, and wait options.
- **SERP APIs** for Google, Bing, Yandex, and DuckDuckGo search products.
- **Scraper Builder APIs** for supported e-commerce, social media, travel, jobs, business, developer, and real-estate data sources.
- **Hosted MCP** over Streamable HTTP or SSE, including account, balance, task, and product-related tools where permitted.
- **Local MCP** over stdio through the `@dataify/dataify-mcp` npm package.
- **SDK task workflows** for submitting scraper jobs, checking task status, and downloading JSON, CSV, or XLSX results where supported.
- **Datasets and network services** for AI training, evaluation, market research, and high-volume public-web data workflows.
- **CLI, agent skills, plugin, quickstart templates, and SDKs** for different integration workflows.

Availability, parameters, permissions, and credit usage vary by tool and account. Use the product documentation or the relevant repository README as the source of truth.

---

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

---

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

---

## Product Navigation

The [Dataify Quickstart Templates](https://github.com/dataify-server/dataify-quickstart-templates) repository maintains the detailed navigation tables. Key entry points include:

| Area | Entry point |
|---|---|
| Account and trial | [Dashboard](https://dashboard.dataify.com) · [Quick Start](https://dashboard.dataify.com/quick-start) |
| Documentation | [Product Docs](https://doc.dataify.com) · [API Docs](https://doc.dataify.com/8826798m0) · [MCP Guide](https://doc.dataify.com/9142554m0) |
| Data services | [SERP API](https://www.dataify.com/products/serp-api) · [Web Scraper API](https://www.dataify.com/products/web-scraper) · [Universal Scraping API](https://www.dataify.com/products/universal-scraping) · [Video Data API](https://www.dataify.com/products/video-scraping) |
| Datasets | [Dataset Store](https://www.dataify.com/dataset/store) · [Text](https://www.dataify.com/products/text-dataset) · [Image](https://www.dataify.com/products/image-dataset) · [Audio & Video](https://www.dataify.com/products/audio-video-dataset) |
| Network services | [Residential](https://www.dataify.com/products/residential) · [High Bandwidth](https://www.dataify.com/products/high-bandwidth) · [Static ISP](https://www.dataify.com/products/isp) · [Datacenter](https://www.dataify.com/products/datacenter) |
| Solutions | [Generative AI Training](https://www.dataify.com/solutions/generative-ai-training) · [Model Evaluation](https://www.dataify.com/solutions/model-evaluation) · [Market Research](https://www.dataify.com/solutions/market-research) · [SEO & Search](https://www.dataify.com/solutions/seo-search) |

---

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

---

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

---

## License

Licensing is defined by each repository. Check the repository's `LICENSE` file and package metadata before redistribution or integration.

---

<div align="center">

[Dataify Dashboard](https://www.dataify.com/dashboard) · [Documentation](https://doc.dataify.com) · [MCP Server](https://github.com/dataify-server/mcp) · [Report MCP Issues](https://github.com/dataify-server/mcp/issues)

</div>
