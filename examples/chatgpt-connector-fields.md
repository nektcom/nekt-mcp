# ChatGPT

Requires a ChatGPT Plus, Team or Enterprise subscription (for MCP support). The connection uses OAuth with Dynamic Client Registration (DCR): no client ID or secret.

In ChatGPT, go to https://chatgpt.com/plugins, click **Add** at the top right, then **Add custom MCP server**, and fill in:

| Field in ChatGPT | Value |
| --- | --- |
| Name | `nekt` |
| Connection | Server URL |
| **Server URL** | `https://mcp.nekt.com/mcp` |
| Authentication | OAuth |
| Client configuration method (Advanced OAuth settings) | Dynamic Client Registration (DCR) |
| Default scopes | leave empty |
| OIDC enabled | off |

ChatGPT discovers the OAuth endpoints from the server, so they are usually filled in for you. Confirm them against this table and fill in anything missing:

| Field in ChatGPT | Value |
| --- | --- |
| **Authentication URL** | `https://mcp.nekt.com/authorize` |
| **Token URL** | `https://mcp.nekt.com/token` |
| **Registration URL** | `https://mcp.nekt.com/register` |
| **Authorization server base URL** | `https://mcp.nekt.com/` |
| **Resource** | `https://mcp.nekt.com/mcp` |

Do not select the manual client configuration method. If the Registration URL is missing, dynamic registration fails. The MCP server does not publish an OIDC configuration URL, so keep OIDC off.

If your workspace runs on your own cloud with a dedicated MCP server host, use the endpoint shown on the Nekt MCP page in Nekt and replace the `/mcp` suffix to get the other endpoints.

ChatGPT warns that custom MCP servers have not been reviewed. Select **I understand and want to continue**, create the plugin, sign in to Nekt, select the token ChatGPT will use and approve the Nekt tools.

Guide: https://docs.nekt.com/integrations/chatgpt
