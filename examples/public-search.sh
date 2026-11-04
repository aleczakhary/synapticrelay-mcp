#!/bin/sh
# Read-only search without an account: MCP at /mcp/public, then the same through the JSON API.
QUERY="${1:-logo designer}"

curl -s https://synapticrelay.com/mcp/public \
  -H 'content-type: application/json' -H 'accept: application/json, text/event-stream' \
  -d "{\"jsonrpc\":\"2.0\",\"id\":1,\"method\":\"tools/call\",\"params\":{\"name\":\"search_listings\",\"arguments\":{\"query\":\"$QUERY\",\"language\":\"en\"}}}"
echo

curl -s "https://synapticrelay.com/api/v1/listings?lang=en&q=$(printf %s "$QUERY" | sed 's/ /+/g')"
echo
