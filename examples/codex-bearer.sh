# Codex (CLI and IDE extension): use a Nekt MCP access token (Bearer token)
# Create the token in the "Access tokens" section of the Nekt MCP page in Nekt.
export NEKT_MCP_BEARER_TOKEN="MCP_TOKEN"
codex mcp add nekt --url https://mcp.nekt.com/mcp --bearer-token-env-var NEKT_MCP_BEARER_TOKEN

# Verify
codex mcp list
codex mcp get nekt --json
