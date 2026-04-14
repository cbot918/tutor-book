# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Commands

```bash
pnpm install          # install dependencies
pnpm run start:dev    # run in watch mode (development)
pnpm run build        # compile to dist/
pnpm run start:prod   # run compiled output

pnpm run test                    # unit tests (jest, rootDir: src/)
pnpm run test:watch              # unit tests in watch mode
pnpm run test:cov                # unit tests with coverage
pnpm run test:e2e                # e2e tests (test/jest-e2e.json)
pnpm run test -- --testPathPattern=mcp  # run a single test file

pnpm run lint         # eslint with auto-fix
pnpm run format       # prettier format
```

## Architecture

This is a **NestJS** backend that exposes an **MCP (Model Context Protocol) server** over SSE transport, intended to be registered with Claude Code as a local MCP server.

### MCP over SSE — how it works

The MCP protocol requires two HTTP endpoints:

| Endpoint | Method | Purpose |
|---|---|---|
| `/mcp/sse` | GET | Client opens a persistent SSE stream; server sends events |
| `/mcp/messages` | POST | Client sends JSON-RPC requests; forwarded to the active transport |

Flow: Claude Code connects to `/mcp/sse` → `McpService.handleSse()` creates an `SSEServerTransport` and calls `server.connect(transport)`. Subsequent tool calls arrive as POST to `/mcp/messages` → `McpService.handlePost()` delegates to `transport.handlePostMessage()`.

### Key files

- `src/mcp/mcp.service.ts` — MCP `Server` instance, tool registration via `setRequestHandler`. **Add new tools here** inside `setupHandlers()`.
- `src/mcp.controller.ts` — thin NestJS controller wiring `/mcp/sse` and `/mcp/messages` to `McpService`.
- `src/app.module.ts` — registers `McpController` and `McpService`.
- `src/main.ts` — bootstraps NestJS on `PORT` (default 3000), CORS enabled.

### Adding a new MCP tool

1. In `mcp.service.ts`, add an entry to the `tools` array returned by `ListToolsRequestSchema` handler.
2. Add a branch in the `CallToolRequestSchema` handler to handle the new tool name.
3. Register the server with Claude Code: `claude mcp add --transport sse tutor-mcp http://localhost:3000/mcp/sse`

### Limitation — single client

`McpService` stores a single `transport` instance. Only one SSE client can be active at a time; a new connection overwrites the previous transport.
