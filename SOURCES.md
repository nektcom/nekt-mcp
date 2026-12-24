# Sources

This file lists every factual claim in [README.md](README.md) with the documentation page that supports it. [README.pt-BR.md](README.pt-BR.md) says the same things and uses the same sources.

## Introduction

| Claim | Source | Checked on |
| --- | --- | --- |
| Nekt MCP is a remote MCP server that runs on Nekt; there is nothing to install | https://docs.nekt.com/mcp-server/introduction | 2026-12-17 |
| Claude, ChatGPT, Maestro, Cursor, VS Code, Codex or any MCP client can connect | https://docs.nekt.com/mcp-server/introduction | 2026-12-17 |
| n8n and Make connect with an access token | https://docs.nekt.com/mcp-server/introduction | 2026-12-17 |
| One server gives agents your data, your context layer and your apps | https://docs.nekt.com/mcp-server/introduction | 2026-12-17 |

## At a glance

| Claim | Source | Checked on |
| --- | --- | --- |
| The endpoint for workspaces hosted by Nekt is `https://mcp.nekt.com/mcp` | https://docs.nekt.com/mcp-server/introduction | 2026-12-17 |
| On your own cloud (GCP or AWS), you enable the server first and use the dedicated endpoint shown on the Nekt MCP page | https://docs.nekt.com/mcp-server/setup | 2026-12-17 |
| Transport is Streamable HTTP | https://docs.nekt.com/mcp-server/introduction | 2026-12-17 |
| Authentication is OAuth 2.1 with PKCE or a Bearer token | https://docs.nekt.com/mcp-server/authentication | 2026-12-17 |
| Available on every plan, including Free | https://docs.nekt.com/mcp-server/introduction | 2026-12-17 |
| The documentation lives at docs.nekt.com/mcp-server/introduction | https://docs.nekt.com/mcp-server/introduction | 2026-12-17 |

The registry name `com.nekt/mcp` comes from this repository's server.json, not from the documentation.

## What your agent can do

| Claim | Source | Checked on |
| --- | --- | --- |
| Explore data: discover tables, preview contents, read schemas | https://docs.nekt.com/mcp-server/introduction | 2026-12-17 |
| Query with natural language: Nekt generates and runs SQL against your data warehouse | https://docs.nekt.com/mcp-server/introduction | 2026-12-17 |
| Use the context layer: read context documents that define metrics and business rules | https://docs.nekt.com/mcp-server/introduction | 2026-12-17 |
| Work with apps attached to the workspace in real time | https://docs.nekt.com/mcps/overview | 2026-12-17 |
| Read files: browse layers, volumes and files, and read their contents | https://docs.nekt.com/mcp-server/introduction | 2026-12-17 |
| Build and run pipelines: create Queries and Notebooks, schedule them, trigger runs | https://docs.nekt.com/mcp-server/introduction | 2026-12-17 |
| The full list of tools is on the Tools page | https://docs.nekt.com/mcp-server/tools | 2026-12-17 |
| The apps you can attach are listed under MCPs | https://docs.nekt.com/mcps/overview | 2026-12-17 |

## Quick start

| Claim | Source | Checked on |
| --- | --- | --- |
| On your own cloud, replace the endpoint with the one on the Nekt MCP page (sidebar item **Nekt MCP**, app.nekt.ai/mcp) | https://docs.nekt.com/mcp-server/setup | 2026-12-17 |
| Claude: the add-custom-connector link opens Claude with the connector filled in; click **Add** | https://docs.nekt.com/mcp-server/introduction | 2026-12-17 |
| Claude, manual setup: **Settings > Connectors > Add custom connector**, name `Nekt`, paste the endpoint | https://docs.nekt.com/mcp-server/introduction | 2026-12-17 |
| Claude: click **Connect**, then either paste a token under **Connect with a token** and click **Connect**, or use the link at the bottom of the screen to sign in to Nekt and select a token | https://docs.nekt.com/integrations/claude | 2026-12-24 |
| Claude Code: `claude mcp add --transport http --scope user nekt https://mcp.nekt.com/mcp`, then `/mcp`, choose **nekt** and sign in | https://docs.nekt.com/mcp-server/introduction | 2026-12-17 |
| Claude Code with a token: `--header "Authorization: Bearer MCP_TOKEN"` | https://docs.nekt.com/mcp-server/introduction | 2026-12-17 |
| ChatGPT requires a Plus, Team or Enterprise subscription | https://docs.nekt.com/integrations/chatgpt | 2026-12-17 |
| ChatGPT uses OAuth with Dynamic Client Registration (DCR); no client ID or secret | https://docs.nekt.com/integrations/chatgpt | 2026-12-17 |
| ChatGPT steps: chatgpt.com/plugins, **Add** at the top right, **Add custom MCP server**, name, Server URL, OAuth, DCR, empty scopes, OIDC off, accept the warning, create the plugin, sign in | https://docs.nekt.com/integrations/chatgpt | 2026-12-17 |
| ChatGPT OAuth endpoints (authorize, token, register, base URL, resource) | https://docs.nekt.com/integrations/chatgpt | 2026-12-17 |
| Maestro, Adapta's AI agent, has Nekt in its connector catalog; **Conectores**, search `Nekt`, **Conectar**, sign in | https://docs.nekt.com/integrations/adapta-maestro | 2026-12-17 |
| Maestro on your own cloud: **Adicionar via URL** with **Tipo** `http`, your endpoint and an access token | https://docs.nekt.com/integrations/adapta-maestro | 2026-12-17 |
| Cursor: `~/.cursor/mcp.json` with only the URL; sign in to Nekt when Cursor asks | https://docs.nekt.com/mcp-server/introduction | 2026-12-17 |
| Cursor: the install link | https://docs.nekt.com/mcp-server/introduction | 2026-12-17 |
| Cursor: the bearer token configurations, including the token in an environment variable | https://docs.nekt.com/integrations/cursor | 2026-12-17 |
| VS Code: `mcp.json` with `servers.nekt` of type `http`, the install link, start the server and sign in | https://docs.nekt.com/mcp-server/introduction | 2026-12-17 |
| Codex signs in with OAuth: `codex mcp add nekt --url https://mcp.nekt.com/mcp` opens the Nekt sign-in page, where you choose the token Codex uses | https://docs.nekt.com/integrations/codex | 2026-12-17 |
| Codex: if the browser does not open or the sign-in expires, run `codex mcp login nekt` | https://docs.nekt.com/integrations/codex | 2026-12-17 |
| The Codex CLI and the IDE extension share this setup | https://docs.nekt.com/integrations/codex | 2026-12-17 |
| Codex with a bearer token where a browser sign-in is not possible: `NEKT_MCP_BEARER_TOKEN` with `--bearer-token-env-var`, or `~/.codex/config.toml` | https://docs.nekt.com/integrations/codex | 2026-12-17 |
| Tokens are created in the **Access tokens** section of the Nekt MCP page | https://docs.nekt.com/mcp-server/setup | 2026-12-17 |
| Microsoft 365 Copilot: add Nekt as a Model Context Protocol tool to a Copilot Studio agent, with a bearer token | https://docs.nekt.com/integrations/microsoft-365-copilot | 2026-12-17 |
| OpenClaw: register Nekt with the mcporter skill and a bearer token | https://docs.nekt.com/integrations/openclaw | 2026-12-17 |
| Hermes: add Nekt under `mcp_servers` in `~/.hermes/config.yaml`, with a bearer token | https://docs.nekt.com/integrations/hermes | 2026-12-17 |
| Lovable: add Nekt as a personal connector with OAuth or a bearer token | https://docs.nekt.com/integrations/lovable | 2026-12-17 |
| Where a browser sign-in is not possible (n8n, Make, servers, headless agents), send a Bearer token | https://docs.nekt.com/mcp-server/introduction | 2026-12-17 |
| Header: `Authorization: Bearer MCP_TOKEN`; transport is Streamable HTTP | https://docs.nekt.com/mcp-server/introduction | 2026-12-17 |
| For automations, a scoped token with only the access the workflow needs is safer | https://docs.nekt.com/mcp-server/setup | 2026-12-17 |
| Any other MCP client: add a remote MCP server with the endpoint and sign in with OAuth | https://docs.nekt.com/mcp-server/introduction | 2026-12-17 |
| More guides are listed in Integrations | https://docs.nekt.com/integrations/overview | 2026-12-17 |

## Authentication

| Claim | Source | Checked on |
| --- | --- | --- |
| OAuth 2.1 with PKCE: the browser opens, you sign in (or use SSO) and choose a token | https://docs.nekt.com/mcp-server/authentication | 2026-12-17 |
| Clients can register themselves with Dynamic Client Registration | https://docs.nekt.com/integrations/chatgpt | 2026-12-17 |
| Bearer token for automation platforms and custom integrations | https://docs.nekt.com/mcp-server/authentication | 2026-12-17 |
| Tokens can be created through the Platform API, which returns a one-time link instead of the secret | https://docs.nekt.com/mcp-server/authentication | 2026-12-17 |

## Permissions

| Claim | Source | Checked on |
| --- | --- | --- |
| A token reaches only what its creator can reach | https://docs.nekt.com/mcp-server/permissions | 2026-12-17 |
| A scoped token narrows access per resource type and per tool | https://docs.nekt.com/mcp-server/permissions | 2026-12-17 |
| A token works like a password: keep it out of version control and prefer an environment variable | https://docs.nekt.com/mcp-server/introduction | 2026-12-17 |

## Example questions

| Claim | Source | Checked on |
| --- | --- | --- |
| "What data do I have in Nekt? Start with a summary of the tables you can see." | https://docs.nekt.com/mcp-server/introduction | 2026-12-17 |
| "Which tables should I use to analyze customer churn?" and "Explain how we define monthly recurring revenue." | https://docs.nekt.com/mcp-server/tools | 2026-12-17 |
| "What were the top 5 customers by revenue this month?" | https://docs.nekt.com/integrations/hermes | 2026-12-17 |
| Creating a daily Query that aggregates revenue by customer | https://docs.nekt.com/mcp-server/tools | 2026-12-17 |

## Documentation

| Claim | Source | Checked on |
| --- | --- | --- |
| Append `.md` to any docs page URL for Markdown; all documentation is available at llms-full.txt | https://docs.nekt.com/mcp-server/introduction | 2026-12-17 |
| Setup covers your own cloud (GCP and AWS) | https://docs.nekt.com/mcp-server/setup | 2026-12-17 |

## About this repository

| Claim | Source | Checked on |
| --- | --- | --- |
| Help is available through Nekt support | https://docs.nekt.com/mcp-server/setup | 2026-12-17 |
