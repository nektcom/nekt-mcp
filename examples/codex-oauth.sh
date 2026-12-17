# Codex (CLI and IDE extension): sign in to Nekt through the browser (OAuth)
codex mcp add nekt --url https://mcp.nekt.com/mcp

# Codex detects that Nekt supports OAuth and opens the Nekt sign-in page in your browser.
# Sign in with your Nekt credentials and choose the token Codex will use.
# If the browser does not open, or the sign-in expires later, run:
# codex mcp login nekt

# Verify
codex mcp list
codex mcp get nekt --json
