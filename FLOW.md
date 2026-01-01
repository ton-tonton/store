# MCP Server Flow

This document explains how the MCP (Model Context Protocol) server works in this application.

## Overview

The MCP server enables AI agents (via Anthropic's Claude) to interact with the Rails application using standardized tools and resources. The flow involves the Rails API, the Anthropic SDK, and the MCP server working together to process requests and generate AI-powered responses.

## Flow Diagram

```mermaid
sequenceDiagram
    participant Client
    participant API as API Controller<br/>/api/v1/products/summaries
    participant Service as Products::SummaryService
    participant Anthropic as Anthropic::Client SDK
    participant MCP as MCP Controller<br/>/mcp
    participant Tools as MCP Tools

    Client->>API: GET /api/v1/products/summaries
    API->>Service: Products::SummaryService.generate
    Service->>Anthropic: client.beta.messages.stream()
    Note over Service,Anthropic: Includes prompt, MCP server URL,<br/>and toolset configuration

    Anthropic->>MCP: POST /mcp (list_tools request)
    MCP->>Tools: Tools.all
    Tools-->>MCP: [Products::ListTool, Products::GetTool, ...]
    MCP-->>Anthropic: Tool definitions (JSON-RPC)

    Anthropic->>MCP: POST /mcp (call tool: "products list")
    MCP->>Tools: Products::ListTool.call
    Tools-->>MCP: MCP::Tool::Response
    MCP-->>Anthropic: Tool result (JSON-RPC)

    Anthropic->>MCP: POST /mcp (call tool: "products get")
    MCP->>Tools: Products::GetTool.call
    Tools-->>MCP: MCP::Tool::Response
    MCP-->>Anthropic: Tool result (JSON-RPC)

    Note over Anthropic: Agent processes tool results<br/>and generates summary

    Anthropic-->>Service: Stream events with final message
    Service-->>API: [summary, events]
    API-->>Client: JSON response with summary
```

## Detailed Flow Steps

### 1. API Endpoint Call

**Endpoint:** `GET /api/v1/products/summaries`

**Controller:** [`Api::V1::Products::SummariesController`](app/controllers/api/v1/products/summaries_controller.rb)

The client initiates the flow by calling the API endpoint. The controller delegates the processing to the summary service.

```ruby
def index
  summary, events = Products::SummaryService.generate
  render_json_success({ summary: summary, events: events })
end
```

### 2. Anthropic Client SDK Invocation

**Service:** [`Products::SummaryService`](app/services/products/summary_service.rb)

The service creates an Anthropic client and initiates a streaming message request with:
- **Model:** `claude-haiku-4-5`
- **Prompt:** Instructions to retrieve and summarize products
- **MCP Server Configuration:** URL pointing to the local MCP endpoint
- **Tools:** MCP toolset from the configured server

```ruby
client.beta.messages.stream(
  model: "claude-haiku-4-5",
  max_tokens: 64_000,
  messages: [{ role: "user", content: "..." }],
  mcp_servers: [{ type: "url", url: ANTHROPIC_MCP_SERVER_URL, name: "store-mcp" }],
  tools: [{ type: "mcp_toolset", mcp_server_name: "store-mcp" }]
)
```

### 3. MCP Controller Response to Anthropic SDK

**Endpoint:** `POST /mcp`

**Controller:** [`McpController`](app/controllers/mcp_controller.rb)

The Anthropic SDK makes multiple requests to the MCP endpoint to:
- **Discover available tools** (list_tools)
- **Execute tools** (call_tool)

The MCP controller processes these JSON-RPC requests and returns responses:

```ruby
def create
  result = mcp_server.handle_json(request.body.read)
  render(json: result)
end
```

The MCP server is configured with:
- **Tools:** All tools from `Tools.all` (e.g., `Products::ListTool`, `Products::GetTool`)
- **Resources:** Dynamic product resources
- **Resource Templates:** Templates for resource URIs

### 4. Anthropic Agent Processing

The Anthropic Claude agent:
1. **Receives the tool definitions** from the MCP server
2. **Analyzes the user prompt** (summarize products)
3. **Decides which tools to use** (e.g., first `products list`, then `products get` for each product)
4. **Calls the tools** via the MCP server
5. **Processes the tool results** and generates a natural language summary
6. **Streams the response** back through events

Example tool calls:
- `products list` → Returns all product IDs
- `products get(id: 1)` → Returns detailed product information
- `products get(id: 2)` → Returns detailed product information

### 5. JSON Response

**Final Response Format:**

```json
{
  "success": true,
  "data": {
    "summary": "Here is a summary of all products:\n\n• Product 1: ...\n• Product 2: ...",
    "events": [...]
  }
}
```

The response includes:
- **summary:** The AI-generated natural language summary of products
- **events:** All streaming events from the Anthropic SDK (for debugging/monitoring)

## Key Components

### MCP Tools

**Location:** `app/mcp/tools/products/`

Tools implement the `BaseTool` class and define:
- **title:** Human-readable tool name
- **description:** What the tool does
- **input_schema:** JSON schema for tool parameters
- **call method:** Tool execution logic

Example: [`Products::GetTool`](app/mcp/tools/products/get_tool.rb)

```ruby
class Tools::Products::GetTool < Tools::BaseTool
  title "Get product"
  description "Retrieves detailed information about a specific product by ID."
  input_schema(
    properties: { id: { type: "number", description: "The product ID" } },
    required: ["id"]
  )

  def self.call(id:, server_context:)
    product = Product.find(id)
    # ... returns MCP::Tool::Response
  end
end
```

### MCP Server Configuration

The MCP server is initialized with:
- **name:** `store_mcp`
- **tools:** Dynamically loaded from `Tools.all`
- **resources:** Product data accessible via URIs like `store://products/:id`

## Error Handling

- **Anthropic SDK errors:** Caught and returned as 500 with error message
- **Tool execution errors:** Wrapped in `MCP::Tool::Response` with error flag
- **General errors:** Caught and returned with appropriate error messages

## Notes

- The MCP server URL is currently configured via ngrok: `https://f0b5ad86e365.ngrok-free.app/mcp`
- CORS and authentication are disabled for the MCP endpoint to allow external access
- The service uses streaming to handle long-running AI agent operations (>10 minutes)
