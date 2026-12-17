# Claude Code: use a Nekt MCP access token (Bearer token)
# Create the token in the "Access tokens" section of the Nekt MCP page in Nekt.
# Replace MCP_TOKEN with the token. A token works like a password: do not commit it.
claude mcp add --transport http nekt https://mcp.nekt.com/mcp \
  --header "Authorization: Bearer MCP_TOKEN"
