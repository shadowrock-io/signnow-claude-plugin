# /signnow:brand — Configure White-Label Branding

Set up branding and white-labeling for SignNow signing sessions, emails, and embedded experiences.

**Usage:** `/signnow:brand [language]`

Where `[language]` is one of: `javascript`, `python`, `csharp`, `php`, `java`, `curl`. Defaults to `curl` if omitted.

## Arguments

$ARGUMENTS

## Instructions

1. Parse the language from `$ARGUMENTS`.

2. Use MCP tools to retrieve current branding documentation:
   - `get_signnow_api_info` with query "branding white label create brand"
   - `search_signnow_api_reference` with query "brand resource logo"
   - `get_signnow_code_example` with operation "create brand" and the specified language

3. Walk the user through the complete branding setup:

   **Step 1: Create a brand**
   - Show the `POST /v2/brand` request with configurable properties
   - Explain the brand object structure (name, colors, settings)

   **Step 2: Upload logo resources**
   - Signing session logo
   - Email notification logo
   - Editor logo
   - Sending page logo
   - Explain recommended image dimensions and formats

   **Step 3: Apply the brand**
   - How to attach the brand to documents
   - How to apply the brand to embedded sessions (signing, editor, sending)
   - How to apply the brand to email notifications
   - Separate branding for CC recipients

   **Step 4: Verify**
   - Test in sandbox with a sample document
   - Check each touchpoint (signing session, emails, editor)

4. Generate a complete branding module in the specified language that:
   - Creates a brand programmatically
   - Uploads logo images
   - Applies the brand to documents and invites
   - Includes helper functions for updating and deleting brands

5. Cover:
   - Organization brands vs personal brands (who can create/modify each)
   - Best practices for logo dimensions and file formats
   - How branding appears across different touchpoints
   - Mobile rendering considerations
   - The `accessibility.enabled` attribute for editor branding

6. Reference links:
   - [Branding Guide](https://docs.signnow.com/docs/signnow/guides-branding)
   - [Create Brand API](https://docs.signnow.com/docs/signnow/i7n8qng15a64w-create-brand)
   - [Apply Custom Branding](https://www.signnow.com/developers/features/apply-custom-branding-via-an-esignature-api)
