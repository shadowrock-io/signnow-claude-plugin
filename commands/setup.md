# /signnow:setup — Generate SignNow Integration Boilerplate

Generate a complete starter project for a new SignNow API integration.

**Usage:** `/signnow:setup [language]`

Where `[language]` is one of: `javascript`, `python`, `csharp`, `php`, `java`. Defaults to `javascript` if omitted.

## Arguments

$ARGUMENTS

## Instructions

1. First, use the `get_signnow_api_info` MCP tool with the query "authentication setup OAuth 2.0" to retrieve current authentication documentation.

2. Based on the user's requested language (from `$ARGUMENTS`, defaulting to `javascript`), generate a complete starter project with the following files:

### For JavaScript/Node.js:
- `package.json` — with `axios` or `node-fetch` dependency
- `.env.example` — with `SIGNNOW_API_BASE_URL`, `SIGNNOW_CLIENT_ID`, `SIGNNOW_CLIENT_SECRET`, `SIGNNOW_USERNAME`, `SIGNNOW_PASSWORD` placeholders
- `src/auth.js` — reusable OAuth 2.0 token module (request token, refresh token, token caching)
- `src/client.js` — configured HTTP client with base URL, auth headers, error handling
- `src/index.js` — example main file demonstrating a basic API call (e.g., get user info)

### For Python:
- `requirements.txt` — with `requests` and `python-dotenv`
- `.env.example` — same environment variables
- `src/auth.py` — OAuth 2.0 token management
- `src/client.py` — configured HTTP client
- `src/main.py` — example entry point

### For C#:
- `.csproj` file with `System.Net.Http.Json` and `DotNetEnv`
- `appsettings.example.json` — configuration template
- `Auth/SignNowAuth.cs` — token management class
- `Client/SignNowClient.cs` — HTTP client wrapper
- `Program.cs` — example entry point

### For PHP:
- `composer.json` — with `guzzlehttp/guzzle` and `vlucas/phpdotenv`
- `.env.example`
- `src/Auth.php` — OAuth 2.0 token management
- `src/Client.php` — HTTP client wrapper
- `index.php` — example entry point

### For Java:
- `pom.xml` — with OkHttp or Java 11 HttpClient
- `src/main/resources/application.properties.example`
- `src/main/java/com/example/signnow/Auth.java`
- `src/main/java/com/example/signnow/SignNowClient.java`
- `src/main/java/com/example/signnow/App.java`

3. All generated code must:
   - Use the sandbox API base URL (`https://api-eval.signnow.com`) by default
   - Include comments explaining each step
   - Handle token expiration gracefully
   - Follow the language's idiomatic patterns
   - Never hardcode credentials — always use environment variables

4. After generating the files, provide a brief "Getting Started" section explaining:
   - How to install dependencies
   - How to configure environment variables
   - How to run the example
