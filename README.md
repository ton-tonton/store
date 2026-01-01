# Store MCP Server

This is an experimental Rails application to explore and play with the **Model Context Protocol (MCP)** server. The project demonstrates how to build MCP tools and integrate them with AI agents using Anthropic's Claude SDK.

## What is MCP?

[Model Context Protocol (MCP)](https://modelcontextprotocol.io/) is a standardized protocol that enables AI agents to interact with external tools and resources in a secure and structured way. This project implements an MCP server that exposes product management tools to AI agents.

## Features

- 🛠️ **MCP Tools**: CRUD operations for products (List, Get, Create, Update, Delete)
- 🤖 **AI Agent Integration**: Uses Anthropic's Claude to generate natural language summaries
- 📚 **Dynamic Resources**: Exposes product data via MCP resources
- 🔗 **REST API**: Product summaries endpoint that leverages AI agent capabilities

For a detailed explanation of how the MCP server works, see [FLOW.md](FLOW.md).

## Prerequisites

Before setting up this project, ensure you have the following installed:

- **Ruby**: 3.4.7
- **Rails**: 8.1.1
- **SQLite**: 3
- **MCP Inspector**: For testing and debugging the MCP server - [Install from GitHub](https://github.com/modelcontextprotocol/inspector)
- **Anthropic API Key**: Required for AI agent functionality

## Setup

### 1. Clone the Repository

```bash
git clone <repository-url>
cd store
```

### 2. Install Dependencies

```bash
bundle install
```

### 3. Database Setup

```bash
# Create the database
rails db:create

# Run migrations
rails db:migrate

# (Optional) Seed the database with sample products
rails db:seed
```

### 4. Configure Credentials

Add your Anthropic API key to the Rails credentials:

```bash
rails credentials:edit
```

Add the following:

```yaml
anthropic_api_key: your-api-key-here
```

### 5. Start the Server

```bash
rails server
```

The application will be available at `http://localhost:3000`.

### 6. (Optional) Expose MCP Server

To allow external AI agents to access your MCP server, you'll need to expose it publicly. You can use [ngrok](https://ngrok.com/):

```bash
ngrok http 3000
```

Update the `ANTHROPIC_MCP_SERVER_URL` in `app/services/products/summary_service.rb` with your ngrok URL.

## Usage

### MCP Endpoint

The MCP server is available at `POST /mcp`. It handles MCP protocol requests for:
- **Tools**: List, Get, Create, Update, Delete products
- **Resources**: Access product data via URIs like `store://products/:id`

### API Endpoint

Generate AI-powered product summaries:

```bash
GET /api/v1/products/summaries
```

This endpoint uses Claude to:
1. List all products
2. Get detailed information for each product
3. Generate a natural language summary

## Project Structure

```
app/
├── controllers/
│   ├── api/v1/products/
│   │   └── summaries_controller.rb  # Product summaries API
│   └── mcp_controller.rb             # MCP server endpoint
├── mcp/
│   ├── tools/
│   │   └── products/                 # Product CRUD tools
│   ├── resources/                    # MCP resources
│   └── prompts/                      # MCP prompts
└── services/
    └── products/
        └── summary_service.rb        # AI agent integration
```
