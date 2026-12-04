#!/bin/sh
# Smoke test for the Locl MCP server. Needs only curl.
# Usage: sh examples/smoke-test.sh [city]   (default: oslo)
set -eu
URL="${LOCL_MCP_URL:-https://locl.no/api/mcp}"
CITY="${1:-oslo}"

call() {
  curl -sS --fail-with-body -X POST "$URL" \
    -H 'Content-Type: application/json' \
    -H 'Accept: application/json, text/event-stream' \
    -H 'MCP-Protocol-Version: 2025-06-18' \
    -d "$1"
  echo
}

echo "== initialize"
call '{"jsonrpc":"2.0","id":1,"method":"initialize","params":{"protocolVersion":"2025-06-18","capabilities":{},"clientInfo":{"name":"locl-smoke-test","version":"1.0.0"}}}'

echo "== tools/list"
call '{"jsonrpc":"2.0","id":2,"method":"tools/list","params":{}}'

echo "== whats_on ($CITY, today, 3 events)"
call "{\"jsonrpc\":\"2.0\",\"id\":3,\"method\":\"tools/call\",\"params\":{\"name\":\"whats_on\",\"arguments\":{\"city\":\"$CITY\",\"when\":\"today\",\"limit\":3}}}"
