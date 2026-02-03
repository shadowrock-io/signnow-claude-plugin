# /signnow:changelog — View SignNow API Changelog

View recent SignNow API changes, new features, and release notes.

**Usage:** `/signnow:changelog [since]`

Where `[since]` is an optional ISO date (YYYY-MM-DD) to filter changes from that date forward. If omitted, shows the most recent changes.

## Arguments

$ARGUMENTS

## Instructions

1. Parse `$ARGUMENTS` for an optional `since` date. If provided, validate that it looks like a date (YYYY-MM-DD format).

2. Use the `get_signnow_changelog` MCP tool with the `since` parameter (if provided) and `max_results` of 10.

3. Present the results as a timeline:

   For each entry, show:
   - **Date** (if available)
   - **Feature/change name**
   - **Brief description**

4. After showing the timeline, highlight any entries that may be particularly relevant to the user's current project context (if known from conversation history). For example:
   - If the user is working on embedded signing, highlight embedded-related changes
   - If the user is working with webhooks, highlight webhook-related changes
   - If the user is building a multi-tenant app, highlight organization-related changes

5. End with a note that the full changelog is available at the official documentation site, and remind the user to use MCP tools to verify specific feature details before relying on changelog summaries.
