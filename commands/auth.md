# /signnow:auth — SignNow OAuth 2.0 Authentication Setup

Guide through SignNow OAuth 2.0 setup and generate a reusable authentication module.

**Usage:** `/signnow:auth [language]`

Where `[language]` is one of: `javascript`, `python`, `csharp`, `php`, `java`, `curl`. Defaults to showing cURL examples if omitted.

## Arguments

$ARGUMENTS

## Instructions

1. Use the `get_signnow_api_info` MCP tool with query "OAuth 2.0 authentication bearer token" to retrieve current auth documentation.

2. Also use `get_signnow_code_example` with operation "authentication" and the user's specified language to get relevant code examples.

3. Walk the user through SignNow's OAuth 2.0 flow:

   **Step 1: Obtain Client Credentials**
   - Explain where to get `client_id` and `client_secret` from the SignNow dashboard
   - Mention sandbox vs production credentials

   **Step 2: Request an Access Token**
   - Show the token request endpoint and payload
   - Explain grant types: `password` (for server-to-server) and `authorization_code` (for user-facing apps)

   **Step 3: Use the Token**
   - Show how to include the Bearer token in API requests
   - Explain token expiration and refresh flow

   **Step 4: Generate Auth Module**
   - Generate a complete, production-ready authentication module in the requested language
   - Include: token request, token caching, automatic refresh, error handling
   - Use environment variables for all credentials
   - Add clear inline comments

4. The generated auth module should:
   - Default to sandbox URL (`https://api-eval.signnow.com`)
   - Support switching to production via environment variable
   - Handle network errors gracefully
   - Log authentication events (token obtained, refreshed, failed) at appropriate levels
   - Be importable/reusable from other modules
