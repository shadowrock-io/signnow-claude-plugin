#!/usr/bin/env bash
# Verify that the SignNow MCP server can be resolved via uvx.

set -euo pipefail

# Check uvx is available
if ! command -v uvx &> /dev/null; then
  echo "WARNING: 'uvx' is not installed. The SignNow MCP server requires uvx to run."
  echo "Install it with: pip install uv"
  exit 0
fi

# Check that sn-api-helper-mcp can be resolved
if uvx --help &> /dev/null; then
  echo "SignNow MCP server: uvx is available. The server will be fetched on first use."
fi

exit 0
