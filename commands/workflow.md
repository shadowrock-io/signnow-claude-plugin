# /signnow:workflow — Design a Signing Workflow

Design a complete signing workflow and generate the corresponding API call sequence with code.

**Usage:** `/signnow:workflow [description]`

## Arguments

$ARGUMENTS

## Instructions

1. Parse the user's workflow description from `$ARGUMENTS`. If no description is provided, ask the user to describe their signing scenario (e.g., "NDA with two signers", "employee onboarding with HR approval", "contract with sequential signing").

2. Use the following MCP tools to gather relevant documentation:
   - `search_signnow_api_reference` with category "documents" for document operations
   - `search_signnow_api_reference` with category "invites" for invite/signer operations
   - `search_signnow_api_reference` with category "templates" if the workflow involves templates
   - `get_signnow_api_info` with a query specific to the described workflow

3. Design the workflow by producing:

   **Workflow Diagram** — ASCII art or markdown showing the flow:
   ```
   Upload Document → Add Fields → Create Invite → Signers Sign → Download Signed Document
   ```

   **API Call Sequence** — Ordered list of API calls needed:
   1. Upload document (`POST /document`)
   2. Add signature fields (`PUT /document/{id}`)
   3. Create signing invite (`POST /document/{id}/invite`)
   4. (Webhook: document completed)
   5. Download signed document (`GET /document/{id}/download`)

   **Signer Roles** — Define who signs, in what order:
   - Role assignments (signer, viewer, approver)
   - Signing order (parallel vs sequential)
   - Authentication requirements per signer

   **Code Implementation** — Generate implementation code that:
   - Executes the full workflow end-to-end
   - Handles each API call with proper error handling
   - Waits for or polls signing completion (or uses webhooks)
   - Downloads the final signed document

4. Include considerations for:
   - Error recovery (what if a signer declines?)
   - Expiration and reminders
   - Webhook-based vs polling-based completion detection
   - Template reuse for recurring workflows

5. Ask the user what programming language they prefer for the code implementation.
