# /signnow:scaffold — Use-Case-Driven Project Scaffolding

Generate an architecture-appropriate project skeleton based on a specific SignNow integration use case.

**Usage:** `/signnow:scaffold [use-case] [language]`

Where `[use-case]` is one of: `embedded-signing`, `connector`, `multi-tenant`, `kiosk`, `billing-integration`, or a freeform description. `[language]` is one of: `javascript`, `python`, `csharp`, `php`, `java`. Both default to prompting the user if omitted.

## Arguments

$ARGUMENTS

## Instructions

1. Parse `$ARGUMENTS` for the use case and language. If either is missing, ask the user to choose:
   - **Use case:** Present the following options with a one-line description of each:
     - `embedded-signing` — In-app signing via iframe (customer portals, onboarding flows)
     - `connector` — Connect SignNow to an external system (CRM, ERP, DMS)
     - `multi-tenant` — B2B SaaS platform with per-tenant signing (Organizations API)
     - `kiosk` — Point-of-sale or shared-device signing
     - `billing-integration` — Commercial app that rebills SignNow usage via Stripe
     - Or describe a custom use case in your own words
   - **Language:** `javascript`, `python`, `csharp`, `php`, `java`

2. Use MCP tools to gather context:
   - `get_signnow_api_info` with a query matching the use case (e.g., "embedded signing invite link" for embedded-signing)
   - `search_signnow_api_reference` with the most relevant category

3. Before generating code, ask up to 3 clarifying questions relevant to the use case:

   **For `embedded-signing`:**
   - Single signer or multi-signer? Sequential or parallel?
   - Does the signer need authentication (password, phone verification)?
   - Do you need a custom redirect URL after signing?

   **For `connector`:**
   - Which external system (CRM name, ERP, DMS, or custom)?
   - What triggers a signing request (deal stage change, form submission, manual action)?
   - Do you need to write signed documents back to the external system?

   **For `multi-tenant`:**
   - How are tenants provisioned (self-service signup, admin creation, API)?
   - Do tenants need separate branding?
   - Approximate number of tenants and documents per tenant per month?

   **For `kiosk`:**
   - Single document type or multiple?
   - Do signers need to fill in fields or just sign?
   - Is there an attendant/operator flow before the signer?

   **For `billing-integration`:**
   - What billing model (per-document, per-user, tiered plans)?
   - Using Stripe, or another payment processor?
   - Do you need usage dashboards for tenants?

4. Generate the project skeleton based on the use case. Apply the SDK maturity gate — for Python, use direct HTTP; for PHP, prefer SDK; for others, use a hybrid approach where appropriate.

   ### Skeleton structure by use case:

   **`embedded-signing`:**
   - Auth module (OAuth 2.0 token management)
   - HTTP client with retry logic
   - Embedded signing service (upload -> add fields -> create invite -> generate link)
   - Signing session page/component with iframe embedding
   - Webhook handler for `document.complete`
   - `.env.example` with SignNow credentials + redirect URL

   **`connector`:**
   - Auth module
   - HTTP client
   - SignNow service (upload, invite, download, template prefill)
   - External system adapter (stub interface for CRM/ERP operations)
   - Variable mapping config (external fields -> SignNow template fields)
   - Webhook handler for `document.complete` with writeback logic
   - `.env.example` with SignNow + external system credentials

   **`multi-tenant`:**
   - Auth module with per-tenant token management
   - HTTP client
   - Organization service (create org, add users, assign roles)
   - Tenant provisioning workflow
   - Tenant-scoped document service (upload, invite, download — scoped to org)
   - Per-tenant branding configuration
   - Template namespacing (prefix templates with tenant ID)
   - `.env.example` with admin-level SignNow credentials

   **`kiosk`:**
   - Auth module
   - HTTP client
   - Kiosk session manager (create invite -> generate link -> track completion -> reset)
   - Signing page optimized for touch/kiosk display
   - Session reset handler (prepare next signer)
   - Webhook handler for session tracking
   - `.env.example`

   **`billing-integration`:**
   - Auth module
   - HTTP client
   - SignNow service (core signing operations)
   - Usage tracker (count API calls, documents, signatures per tenant)
   - Stripe integration stubs (create products, record usage, handle billing webhooks)
   - Billing webhook handler (`invoice.paid`, `invoice.payment_failed`)
   - `.env.example` with SignNow + Stripe credentials

5. After generating the skeleton, provide:
   - A brief architecture overview explaining how the components connect
   - Setup instructions (install dependencies, configure env, run)
   - Suggested next steps for the user to customize the skeleton
