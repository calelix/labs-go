# Context7 Plugin for Codex

Context7 solves a common problem with AI coding agents: outdated training data and hallucinated APIs. Instead of relying on stale knowledge, Context7 fetches current documentation directly from source repositories.

## Installation

Open this repository as a trusted project in Codex. The repository's `.agents/plugins/marketplace.json` lists the bundled plugin as `context7@context7`, and `.codex/config.toml` enables it for this project. If the plugin appears as available in the plugin browser, install it from the `context7` marketplace. Start a new Codex thread in the repository to load the skill and MCP tools.

## What's Included

This plugin provides:

- **MCP Server** - Connects Codex to Context7's documentation service
- **Skills** - Auto-triggers documentation lookups when you ask about libraries

## Authentication

The plugin connects to the hosted Context7 MCP server:

```json
{
  "type": "http",
  "url": "https://mcp.context7.com/mcp"
}
```

The repository marketplace uses `ON_INSTALL` for authentication. If Codex prompts you to connect Context7 during installation, follow the sign-in prompt. On a headless machine, `npx ctx7 setup --codex` uses the OAuth device flow and writes an API-key-backed configuration to `~/.codex/config.toml`. Manage API keys in the [Context7 dashboard](https://context7.com/dashboard?tab=settings).

## Available Tools

### resolve-library-id

Searches for libraries and returns Context7-compatible identifiers.

```text
Input: "next.js"
Output: { id: "/vercel/next.js", name: "Next.js", versions: ["v16.2.9", "v15.1.8", ...] }
```

### query-docs

Fetches documentation for a specific library, ranked by relevance to your question.

```text
Input: { libraryId: "/vercel/next.js", query: "app router proxy" }
Output: Relevant documentation snippets with code examples
```

## Usage Examples

The bundled skill works automatically when you ask about libraries:

- "How do I set up authentication in Next.js 16?"
- "Show me React Server Components examples"
- "What's the Prisma syntax for relations?"

You can also invoke it explicitly:

```text
use context7 for Next.js proxy docs
use context7 for Prisma query examples with relations
use context7 for the Supabase syntax for row-level security
```

To get documentation for a specific version, include the version in the library ID:

```text
/vercel/next.js/v16.2.9
/supabase/supabase/v2.45.0
```
