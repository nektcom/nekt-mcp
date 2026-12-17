# Claude.ai and Claude Desktop

Add Nekt as a custom connector. Use this link, which opens Claude with the connector already filled in, then click **Add**:

```text
https://claude.ai/customize/connectors?modal=add-custom-connector&connectorName=Nekt&connectorUrl=https%3A%2F%2Fmcp.nekt.com%2Fmcp
```

To add it manually, open **Settings > Connectors > Add custom connector** in Claude (web or desktop) and fill in:

| Field | Value |
| --- | --- |
| Name | `Nekt` |
| Remote MCP server URL | `https://mcp.nekt.com/mcp` |

Then click **Connect** and sign in to Nekt in the window that opens. The connector is also available in the mobile app.

On your own cloud (GCP or AWS), use the endpoint shown on the Nekt MCP page in Nekt instead of `https://mcp.nekt.com/mcp`.

Guide: https://docs.nekt.com/integrations/claude
