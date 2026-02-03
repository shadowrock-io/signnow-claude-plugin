# /signnow:api — Look Up SignNow API Reference

Search and display SignNow API endpoint documentation as formatted reference cards.

**Usage:** `/signnow:api [topic]`

## Arguments

$ARGUMENTS

## Instructions

1. Take the user's topic from `$ARGUMENTS`. If no topic is provided, ask the user what API endpoint or feature they want to look up.

2. Use the `search_signnow_api_reference` MCP tool with the user's topic as the query. If the topic clearly maps to a category (authentication, documents, invites, templates, webhooks, fields, groups, folders, users), pass that as the `category` parameter.

3. Format the results as an **API Reference Card** with:
   - **Endpoint** — HTTP method and path
   - **Description** — What the endpoint does
   - **Parameters** — Required and optional parameters
   - **Request body** — Expected payload structure (if applicable)
   - **Response** — Key fields in the response
   - **Example** — A cURL or code snippet showing usage

4. If the results don't contain enough detail for a complete reference card, use the `get_signnow_api_info` tool with a more specific query to fill in gaps.

5. If multiple endpoints match the topic, present a brief list and let the user choose which one to expand.

6. Always note:
   - Whether the endpoint requires authentication (most do)
   - The base URL to use (sandbox: `https://api-eval.signnow.com`, production: `https://api.signnow.com`)
   - Any rate limiting considerations
