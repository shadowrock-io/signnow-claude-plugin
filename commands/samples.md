# /signnow:samples — Browse SignNow Sample Applications

Find and explore SignNow sample applications, SDK examples, and reference implementations.

**Usage:** `/signnow:samples [language or topic]`

## Arguments

$ARGUMENTS

## Instructions

1. Parse the user's request from `$ARGUMENTS`. They may specify:
   - A programming language (e.g., `php`, `node`, `python`, `java`, `csharp`)
   - A topic (e.g., `embedded signing`, `webhooks`, `postman`)
   - Nothing — show the full catalog

2. Use the `get_signnow_api_info` MCP tool with query "sample application example" to check for any recently added samples.

3. Present the appropriate sample resources based on the user's request:

### Full Catalog (default)

**Official Sample App (PHP/Laravel):**
- Repository: [github.com/signnow/sample-app](https://github.com/signnow/sample-app)
- Demonstrates: authentication, document upload, field placement, embedded signing, iframe editor
- Stack: PHP 8.2, Laravel 10, SignNow PHP SDK, Docker
- Setup: `git clone` → `make build` → `make up` → `make setup`

**SDK Repositories with Examples:**
| Language | Repository | Highlights |
|----------|-----------|-----------|
| PHP | [signnow/SignNowPHPSDK](https://github.com/signnow/SignNowPHPSDK) | `examples/` directory |
| Node.js | [signnow/SignNowNodeSDK](https://github.com/signnow/SignNowNodeSDK) | README usage examples |
| Java | [signnow/SignNowJavaAPiClient](https://github.com/signnow/SignNowJavaAPiClient) | Spring Boot `example-app` module |
| C# | [signnow/SignNowCSharpExample](https://github.com/signnow/SignNowCSharpExample) | WebAPI with 3 endpoints |
| C# SDK | [signnow/SignNow.NET](https://github.com/signnow/SignNow.NET) | .NET Standard library |

**Postman Collections:**
- [Full API Collection](https://www.postman.com/signnow-api/signnow-public-collection/overview) — complete endpoint coverage
- [Embedded Signing Collection](https://www.postman.com/signnow-api/signnow-public-collection/documentation/ejfvdp9/signnow-embedded-signing-test-collection) — focused workflow

4. If the user specified a language, focus on that SDK and provide:
   - Installation instructions
   - Quick start code snippet
   - Link to examples in the repository
   - How to configure credentials

5. If the user specified a topic (e.g., "embedded signing"), show:
   - Which sample apps demonstrate that feature
   - Relevant Postman collection entries
   - A quick code example using the appropriate SDK

6. Always include:
   - How to get a developer account at [signnow.com/developers](https://www.signnow.com/developers)
   - Sandbox vs production setup
   - Link to the [API Quickstart](https://docs.signnow.com/docs/signnow/get-started)
