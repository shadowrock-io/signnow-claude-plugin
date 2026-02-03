#!/usr/bin/env bash
# Lint generated/edited code for SignNow API integration best practices.
# Called as a PostToolUse hook on Write and Edit operations.
#
# Checks:
#   1. No hardcoded API credentials or tokens
#   2. HTTPS enforcement (no http:// for SignNow endpoints)
#   3. Missing error handling patterns
#   4. Incorrect base URL usage
#   5. Missing Authorization header in API calls

set -euo pipefail

FILE_PATH="${1:-}"

# Only lint code files (skip markdown, json, configs)
case "$FILE_PATH" in
  *.md|*.json|*.yaml|*.yml|*.toml|*.cfg|*.ini|*.txt|*.lock|*.csv)
    exit 0
    ;;
esac

# Skip if file doesn't exist or is empty
if [[ ! -f "$FILE_PATH" ]] || [[ ! -s "$FILE_PATH" ]]; then
  exit 0
fi

WARNINGS=""

# 1. Check for hardcoded credentials
if grep -qEi '(client_id|client_secret|api_key|access_token|bearer)\s*[:=]\s*["\x27][A-Za-z0-9+/=_-]{10,}' "$FILE_PATH" 2>/dev/null; then
  WARNINGS="${WARNINGS}\n⚠️  SECURITY: Possible hardcoded API credentials detected. Use environment variables instead."
fi

# Check for hardcoded passwords
if grep -qEi '(password|passwd|secret)\s*[:=]\s*["\x27][^"\x27]{4,}' "$FILE_PATH" 2>/dev/null; then
  # Exclude common false positives (env var references, placeholder text)
  if ! grep -qEi '(password|secret)\s*[:=]\s*["\x27](process\.env|os\.environ|getenv|Environment\.|env\(|your_|<|CHANGE_ME|xxx)' "$FILE_PATH" 2>/dev/null; then
    WARNINGS="${WARNINGS}\n⚠️  SECURITY: Possible hardcoded password or secret. Use environment variables."
  fi
fi

# 2. Check for HTTP (non-HTTPS) SignNow URLs
if grep -qEi 'http://[a-z-]*\.?signnow\.com' "$FILE_PATH" 2>/dev/null; then
  WARNINGS="${WARNINGS}\n⚠️  SECURITY: HTTP URL detected for SignNow API. Always use HTTPS."
fi

# 3. Check for incorrect base URLs (common mistakes)
if grep -qEi 'api\.signnow\.com' "$FILE_PATH" 2>/dev/null; then
  if ! grep -qEi 'api-eval\.signnow\.com' "$FILE_PATH" 2>/dev/null; then
    WARNINGS="${WARNINGS}\nℹ️  NOTE: Production URL (api.signnow.com) detected without sandbox URL. Consider supporting both via environment variable."
  fi
fi

# 4. Check for API calls without error handling (language-specific)
case "$FILE_PATH" in
  *.js|*.ts|*.mjs|*.cjs)
    # Check for fetch/axios calls without try-catch or .catch()
    if grep -qE '(fetch|axios\.(get|post|put|delete|patch))\(' "$FILE_PATH" 2>/dev/null; then
      if ! grep -qE '(try\s*\{|\.catch\(|catch\s*\()' "$FILE_PATH" 2>/dev/null; then
        WARNINGS="${WARNINGS}\n⚠️  PRACTICE: API calls detected without visible error handling (try/catch or .catch())."
      fi
    fi
    ;;
  *.py)
    # Check for requests/httpx calls without try-except
    if grep -qE '(requests\.(get|post|put|delete|patch)|httpx\.(get|post|put|delete|patch))\(' "$FILE_PATH" 2>/dev/null; then
      if ! grep -qE '(try:|except\s)' "$FILE_PATH" 2>/dev/null; then
        WARNINGS="${WARNINGS}\n⚠️  PRACTICE: API calls detected without visible error handling (try/except)."
      fi
    fi
    ;;
  *.php)
    # Check for Guzzle/curl calls without try-catch
    if grep -qE '(\$client->(get|post|put|delete|request)|curl_exec)\(' "$FILE_PATH" 2>/dev/null; then
      if ! grep -qE '(try\s*\{|catch\s*\()' "$FILE_PATH" 2>/dev/null; then
        WARNINGS="${WARNINGS}\n⚠️  PRACTICE: API calls detected without visible error handling (try/catch)."
      fi
    fi
    ;;
esac

# 5. Check for missing rate limit handling
if grep -qEi 'signnow\.com' "$FILE_PATH" 2>/dev/null; then
  if ! grep -qEi '(rate.?limit|retry|backoff|429|too.?many.?requests|Retry-After)' "$FILE_PATH" 2>/dev/null; then
    WARNINGS="${WARNINGS}\nℹ️  PRACTICE: No rate limit or retry logic detected. Consider adding exponential backoff for 429 responses."
  fi
fi

# Output warnings if any were found
if [[ -n "$WARNINGS" ]]; then
  echo -e "\n🔍 SignNow Integration Lint Results for: $(basename "$FILE_PATH")"
  echo -e "$WARNINGS"
  echo ""
fi

exit 0
