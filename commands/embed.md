# /signnow:embed — Set Up Embedded Experiences

Guide through implementing embedded signing, embedded editor, or embedded sending in your application.

**Usage:** `/signnow:embed [type] [language]`

Where `[type]` is one of: `signing`, `editor`, `sending`. Defaults to `signing` if omitted.
Where `[language]` is one of: `javascript`, `python`, `csharp`, `php`, `java`, `curl`. Defaults to showing general API guidance if omitted.

## Arguments

$ARGUMENTS

## Instructions

1. Parse the embed type and language from `$ARGUMENTS`. If no type is specified, default to "signing" (the most common use case).

2. Use MCP tools to retrieve current documentation:
   - `get_signnow_api_info` with query matching the embed type (e.g., "embedded signing invite link")
   - `search_signnow_api_reference` with category "invites" (for signing/sending) or "documents" (for editor)
   - `get_signnow_code_example` with the relevant operation and language

3. Based on the embed type, guide the user through the complete implementation:

### For embedded signing:

   **Workflow:**
   ```
   Upload Doc → Add Fields → Create Embedded Invite → Generate Link → Embed in iframe → Handle Completion
   ```

   Generate code that:
   - Authenticates and obtains a token
   - Uploads a document
   - Adds signature and other fields with role assignments
   - Creates an embedded signing invite (`POST /v2/documents/{id}/embedded-invites`)
   - Generates a signing link (`POST /v2/documents/{id}/embedded-invites/{invite_id}/link`)
   - Shows how to embed the link in an iframe (HTML example)
   - Handles the completion callback/webhook

### For embedded editor:

   **Workflow:**
   ```
   Upload Doc → Generate Editor Link → Embed Editor → User Edits → Handle Save Callback
   ```

   Generate code that:
   - Uploads a document
   - Generates an embedded editor link
   - Shows iframe embedding (HTML example)
   - Handles the save/close callback

### For embedded sending:

   **Workflow:**
   ```
   Upload Doc → Generate Sending Link → Embed Sender UI → User Sends → Track Status
   ```

   Generate code that:
   - Uploads a document
   - Generates an embedded sending link
   - Shows iframe embedding (HTML example)
   - Sets up webhook to track invite status

4. For all types, include:
   - Complete HTML/JavaScript for the iframe embedding
   - How to apply branding to the embedded session
   - Error handling for expired links, failed loads
   - Security considerations (link expiration, signer authentication)
   - How to handle mobile responsiveness

5. Provide a working end-to-end example the user can run immediately in sandbox mode.
