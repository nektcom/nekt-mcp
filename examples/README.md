# Examples

Configuration for each client, as shown in the Nekt documentation. All files use the endpoint for workspaces hosted by Nekt, `https://mcp.nekt.com/mcp`. On your own cloud (GCP or AWS), use the endpoint shown on the Nekt MCP page in Nekt (<https://app.nekt.ai/mcp>).

`MCP_TOKEN` is a placeholder. Create a token in the **Access tokens** section of the Nekt MCP page, with **Full access** or a **Custom scope**. A token works like a password: keep it out of files committed to version control, and prefer an environment variable where your client supports one.

| Client | Sign-in | File |
| --- | --- | --- |
| Claude.ai, Claude Desktop | OAuth (browser) | [`claude-ai-connector.md`](claude-ai-connector.md) |
| Claude Code | OAuth (browser) | [`claude-code-oauth.sh`](claude-code-oauth.sh) |
| Claude Code | Bearer token | [`claude-code-bearer.sh`](claude-code-bearer.sh), [`claude-code-mcp-config.json`](claude-code-mcp-config.json) |
| ChatGPT | OAuth with DCR | [`chatgpt-connector-fields.md`](chatgpt-connector-fields.md) |
| Cursor | OAuth (browser) | [`cursor-mcp.json`](cursor-mcp.json), [`cursor-install-link.txt`](cursor-install-link.txt) |
| Cursor | Bearer token | [`cursor-bearer-mcp.json`](cursor-bearer-mcp.json), [`cursor-bearer-env-mcp.json`](cursor-bearer-env-mcp.json) |
| VS Code | OAuth (browser) | [`vscode-mcp.json`](vscode-mcp.json), [`vscode-install-link.txt`](vscode-install-link.txt) |
| Codex | OAuth (browser) | [`codex-oauth.sh`](codex-oauth.sh) |
| Codex | Bearer token | [`codex-bearer.sh`](codex-bearer.sh), [`codex-config.toml`](codex-config.toml) |
| n8n, Make, servers, CI, headless agents | Bearer token | [`generic-bearer-mcp.json`](generic-bearer-mcp.json) |

Notes:

- Codex signs in to Nekt with OAuth in the browser (`codex-oauth.sh`). The Codex bearer token files are for places where a browser sign-in is not possible, such as a server or CI. The Codex CLI and the IDE extension share this setup.
- `cursor-bearer-env-mcp.json` applies the tip from the Cursor guide: keep the token in an environment variable and reference it with `${env:NEKT_MCP_BEARER_TOKEN}`.
- The `vscode:` and `cursor:` install links are the ones shown in the Nekt documentation, kept as plain text so you can copy them.

Documentation: <https://docs.nekt.com/mcp-server/introduction>
