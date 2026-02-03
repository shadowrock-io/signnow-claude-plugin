# /signnow:diagnose — Diagnose SignNow Integration Issues

Scan the current project for common SignNow integration issues, deprecated patterns, and configuration problems.

**Usage:** `/signnow:diagnose`

## Arguments

$ARGUMENTS

## Instructions

1. Scan the current project directory for files that appear to contain SignNow integration code. Look for:
   - Files importing SignNow SDKs or referencing SignNow API URLs
   - Environment files (`.env`, `.env.example`) with SignNow configuration
   - Webhook handler files
   - Package manifests (`package.json`, `requirements.txt`, `composer.json`, `pom.xml`, `.csproj`) for SignNow SDK dependencies

2. For each file found, check for the following issues:

   **Security issues (Critical):**
   - Hardcoded API keys, tokens, or passwords (check for string literals that look like credentials)
   - HTTP URLs instead of HTTPS for SignNow API calls
   - Tokens stored in localStorage, cookies without HttpOnly, or URL parameters
   - Credentials committed to version control (check `.gitignore` for `.env` exclusion)

   **SDK version issues (Warning):**
   - Check installed SDK versions against known current versions
   - For Python: flag any use of the SignNow Python SDK and recommend direct HTTP calls
   - For other languages: note the SDK version and whether it may be outdated

   **Deprecated patterns (Warning):**
   - Use `get_signnow_changelog` MCP tool to check for API changes that may affect the project
   - Look for deprecated endpoint patterns (v1 endpoints that have v2 replacements)
   - Flag old authentication patterns (basic auth instead of OAuth 2.0)

   **Best practice issues (Suggestion):**
   - Missing error handling around SignNow API calls
   - Missing retry logic for rate-limited requests
   - Missing webhook signature verification
   - Missing token refresh logic
   - Production URL without sandbox URL support (no environment-based URL switching)

3. Present findings organized by severity:

   ```
   ## SignNow Integration Diagnosis

   ### Project Summary
   - Language: [detected]
   - SDK: [name and version, or "direct API"]
   - Files scanned: [count]

   ### Critical Issues
   1. **[Issue]** — [File:Line] — [Description and fix]

   ### Warnings
   1. **[Issue]** — [File:Line] — [Description and recommendation]

   ### Suggestions
   1. **[Issue]** — [File:Line] — [Description and recommendation]

   ### Healthy
   - [List of things that were checked and found to be correct]
   ```

4. If no SignNow integration code is found in the current project, inform the user and suggest using `/signnow:setup` or `/signnow:scaffold` to start a new integration.
