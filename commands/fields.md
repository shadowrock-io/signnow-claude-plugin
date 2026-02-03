# /signnow:fields — Design Fillable Field Configurations

Design fillable field configurations for SignNow documents and generate field placement code.

**Usage:** `/signnow:fields [description]`

## Arguments

$ARGUMENTS

## Instructions

1. Parse the user's field description from `$ARGUMENTS`. If no description is provided, ask the user what kind of document they're working with and what fields they need (e.g., "contract with signature, date, and initials on each page", "form with checkboxes and dropdown").

2. Use the following MCP tools to gather relevant documentation:
   - `search_signnow_api_reference` with category "fields" and query about field types and placement
   - `get_signnow_api_info` with a query about the specific field types mentioned
   - `get_signnow_code_example` with operation "add fields to document"

3. Present the available field types in SignNow:
   - **Signature** — Electronic signature capture
   - **Initials** — Signer's initials
   - **Text** — Free-form text input
   - **Date** — Date picker
   - **Checkbox** — Boolean selection
   - **Radiobutton** — Single selection from a group
   - **Dropdown** — Selection from a predefined list
   - **Attachment** — File upload
   - **Hyperlink** — Clickable link
   - **Stamp** — Predefined stamp/seal

4. Design the field configuration by producing:

   **Field Layout** — Table showing each field:
   | Field Name | Type | Page | Position (x, y) | Size (w, h) | Required | Assigned To |
   |------------|------|------|-----------------|-------------|----------|-------------|

   **Field Properties** — For each field, specify:
   - Validation rules (required, format, min/max length)
   - Default values (if applicable)
   - Conditional visibility (if applicable)
   - Role assignment (which signer fills this field)

   **API Payload** — Generate the JSON payload for the `PUT /document/{id}` request that adds all fields

   **Code Implementation** — Generate code that:
   - Adds all fields to a document programmatically
   - Sets proper field properties and validation
   - Assigns fields to the correct signer roles

5. Provide tips on:
   - Field positioning best practices (coordinate system, page dimensions)
   - Grouping related fields
   - Using prefilled values for known data
   - Field naming conventions for data extraction after signing

6. Ask the user what programming language they prefer for the code implementation.
