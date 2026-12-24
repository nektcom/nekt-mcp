# Nekt MCP

The remote MCP server of [Nekt](https://www.nekt.com). Connect Claude, ChatGPT, Maestro, Cursor, VS Code, Codex, n8n, Make or any MCP client to your company data, a governed data warehouse, your context layer and the apps your team uses, through one server.

This repository holds documentation and client configuration examples. There is no code to install: the server runs on Nekt. The reference is the [Nekt documentation](https://docs.nekt.com/mcp-server/introduction); this repository is kept in sync with it.

[Português (Brasil)](README.pt-BR.md) | [Examples](examples/) | [Registry entry](server.json)

## At a glance

| | |
| --- | --- |
| Endpoint (workspaces hosted by Nekt) | `https://mcp.nekt.com/mcp` |
| Own cloud (GCP or AWS) | Enable the MCP server in Nekt, then use the dedicated endpoint shown on the **Nekt MCP** page |
| Transport | Streamable HTTP (remote server, nothing to install) |
| Authentication | OAuth 2.1 with PKCE (sign in through the browser) or Bearer token |
| Plans | Every plan, including Free |
| Official MCP registry | [`com.nekt/mcp`](https://registry.modelcontextprotocol.io/v0.1/servers?search=com.nekt/mcp) |
| Documentation | <https://docs.nekt.com/mcp-server/introduction> |
| Free account | <https://app.nekt.ai> |

## What your agent can do

- **Explore your data**: discover which tables exist, preview their contents and read their schemas.
- **Query with natural language**: ask in plain English and let Nekt generate and run SQL against your data warehouse.
- **Use your context layer**: read the context documents that define your metrics and business rules before answering.
- **Work with your apps**: use the tools of the apps attached to your workspace in real time.
- **Read files**: browse layers, volumes and files stored in Nekt, and read their contents.
- **Build and run pipelines**: create Queries and Notebooks, schedule them and trigger runs.

The full list of tools is in the [Tools page](https://docs.nekt.com/mcp-server/tools), and the apps you can attach are in [MCPs](https://docs.nekt.com/mcps/overview).

## Quick start

The examples use the endpoint for workspaces hosted by Nekt, `https://mcp.nekt.com/mcp`. On your own cloud, replace it with the endpoint shown on the Nekt MCP page (click **Nekt MCP** in Nekt, or open <https://app.nekt.ai/mcp>). Ready-to-copy files are in [`examples/`](examples/).

### Claude.ai and Claude Desktop

1. Open [Add Nekt to Claude](https://claude.ai/customize/connectors?modal=add-custom-connector&connectorName=Nekt&connectorUrl=https%3A%2F%2Fmcp.nekt.com%2Fmcp). Claude opens with the connector filled in. Click **Add**.
2. To add it manually instead, open **Settings > Connectors > Add custom connector**, name it `Nekt` and paste `https://mcp.nekt.com/mcp`.
3. Click **Connect**. In the Nekt window that opens, either paste an access token under **Connect with a token** and click **Connect**, or use the link at the bottom of the screen to sign in to Nekt and select a token.

Guide: [Claude](https://docs.nekt.com/integrations/claude).

### Claude Code

```bash
claude mcp add --transport http --scope user nekt https://mcp.nekt.com/mcp
```

Start Claude Code, run `/mcp`, choose **nekt** and sign in to Nekt in the browser window that opens. To use a token instead, see [`examples/claude-code-bearer.sh`](examples/claude-code-bearer.sh).

### ChatGPT

Requires a ChatGPT Plus, Team or Enterprise subscription. The connection uses OAuth with Dynamic Client Registration (DCR), so you do not need a client ID or secret.

1. Go to [chatgpt.com/plugins](https://chatgpt.com/plugins), click **Add** at the top right, then **Add custom MCP server**.
2. Name it `nekt`, keep **Server URL** selected, enter `https://mcp.nekt.com/mcp` and set **Authentication** to **OAuth**.
3. In **Advanced OAuth settings**, select **Dynamic Client Registration (DCR)**, leave the default scopes empty and leave **OIDC enabled** off.
4. Confirm the custom server warning, create the plugin and sign in to Nekt.

The OAuth endpoints are in [`examples/chatgpt-connector-fields.md`](examples/chatgpt-connector-fields.md). Guide: [ChatGPT](https://docs.nekt.com/integrations/chatgpt).

### Maestro

Nekt is in the connector catalog of Maestro, Adapta's AI agent, so you start the connection in Maestro.

1. In Maestro, click **Conectores** in the sidebar and stay on the **Conectores** tab (not **Integrações**).
2. Search for `Nekt` and click **Conectar**.
3. Sign in to Nekt in the window that opens and allow the connection.

On your own cloud (GCP or AWS), use **Adicionar via URL** instead, with **Tipo** `http`, your workspace's endpoint and an access token created on the Nekt MCP page.

Guide: [Adapta Maestro](https://docs.nekt.com/integrations/adapta-maestro).

### Cursor

Put this in `~/.cursor/mcp.json` and sign in to Nekt when Cursor asks:

```json
{
  "mcpServers": {
    "nekt": {
      "url": "https://mcp.nekt.com/mcp"
    }
  }
}
```

The install link and the bearer token variants are in [`examples/`](examples/). Guide: [Cursor](https://docs.nekt.com/integrations/cursor).

### VS Code

Add this to your `mcp.json`, start the `nekt` server and sign in to Nekt when asked. The install link is in [`examples/vscode-install-link.txt`](examples/vscode-install-link.txt).

```json
{
  "servers": {
    "nekt": {
      "type": "http",
      "url": "https://mcp.nekt.com/mcp"
    }
  }
}
```

### Codex

```bash
codex mcp add nekt --url https://mcp.nekt.com/mcp
```

Codex detects that Nekt supports OAuth and opens the Nekt sign-in page in your browser. Sign in and choose the token Codex will use. If the browser does not open, or the sign-in expires later, run `codex mcp login nekt`. The Codex CLI and the IDE extension share this setup. To use a bearer token where a browser sign-in is not possible, see [`examples/codex-bearer.sh`](examples/codex-bearer.sh) and [`examples/codex-config.toml`](examples/codex-config.toml).

Guide: [Codex](https://docs.nekt.com/integrations/codex).

### More clients

The Nekt documentation has step-by-step guides for these clients:

- [Microsoft 365 Copilot](https://docs.nekt.com/integrations/microsoft-365-copilot): add Nekt as a Model Context Protocol tool to a Copilot Studio agent, with a bearer token.
- [OpenClaw](https://docs.nekt.com/integrations/openclaw): register Nekt with the mcporter skill and a bearer token.
- [Hermes](https://docs.nekt.com/integrations/hermes): add Nekt under `mcp_servers` in `~/.hermes/config.yaml`, with a bearer token.
- [Lovable](https://docs.nekt.com/integrations/lovable): add Nekt as a personal connector with OAuth or a bearer token to build apps on your data.

### n8n, Make, servers and headless agents

Where a browser sign-in is not possible, send an access token as a Bearer token:

| Setting | Value |
| --- | --- |
| MCP endpoint | `https://mcp.nekt.com/mcp` |
| Transport | Streamable HTTP |
| Header | `Authorization: Bearer MCP_TOKEN` |

Create the token in the **Access tokens** section of the Nekt MCP page. For automations, a scoped token with only the access the workflow needs is the safer choice. The same configuration as JSON is in [`examples/generic-bearer-mcp.json`](examples/generic-bearer-mcp.json).

### Any other MCP client

Add a remote MCP server with the endpoint and sign in to Nekt with OAuth when the client opens the browser. More guides are in [Integrations](https://docs.nekt.com/integrations/overview).

## Authentication

- **OAuth 2.1 with PKCE**, for desktop and chat apps: the client opens a browser window, you sign in to Nekt (or SSO) and choose which token the app uses. Clients can register themselves with Dynamic Client Registration.
- **Bearer token**, for automation platforms, servers, CI and clients that cannot open a browser: send `Authorization: Bearer MCP_TOKEN`. Tokens are created on the Nekt MCP page, or through the Platform API, which hands a person a one-time link instead of the secret.

Details: [Authentication](https://docs.nekt.com/mcp-server/authentication).

## Permissions

A token reaches only what its creator can reach in Nekt. A scoped token narrows that further, per resource type and per tool. Treat every token like a password: keep it out of version control and prefer an environment variable. Details: [Permissions](https://docs.nekt.com/mcp-server/permissions).

## Example questions

- What data do I have in Nekt? Start with a summary of the tables you can see.
- Which tables should I use to analyze customer churn?
- Explain how we define monthly recurring revenue.
- What were the top 5 customers by revenue this month?
- Create a daily Query that aggregates revenue by customer and saves the result as a table.

## Documentation

- [Nekt MCP](https://docs.nekt.com/mcp-server/introduction)
- [Setup](https://docs.nekt.com/mcp-server/setup), including your own cloud
- [Authentication](https://docs.nekt.com/mcp-server/authentication)
- [Permissions](https://docs.nekt.com/mcp-server/permissions)
- [Tools](https://docs.nekt.com/mcp-server/tools)
- [MCPs](https://docs.nekt.com/mcps/overview)
- [Integrations](https://docs.nekt.com/integrations/overview)
- Any docs page as Markdown: append `.md` to its URL. All documentation in one file: <https://docs.nekt.com/llms-full.txt>

## About this repository

Nekt provides the server and the platform. This repository documents how to connect to it and is updated from the Nekt documentation whenever the MCP pages change. If the two ever differ, the documentation is the reference. For help, use the support channels in Nekt; issues are not tracked here.

## License

The documentation and examples in this repository are under the [MIT License](LICENSE). The Nekt name and logo are trademarks of Nekt and are not covered by it.
