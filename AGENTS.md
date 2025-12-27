# Store - MCP Server

This file provides guidance to AI coding agents working with this repository.

## What is Store?

Store is an MCP (Model Context Protocol) server implementation built with Ruby on Rails. It provides a server that enables AI models to interact with external data sources and tools through a standardized protocol.

## Tech Stack

- **Ruby**: 3.4.7
- **Rails**: 8.0
- **Database**: SQLite
- **Protocol**: Model Context Protocol (MCP)

## Development Commands

### Setup and Server
```bash
bin/setup              # Initial setup (installs gems, creates DB, loads schema)
bin/rails server       # Start development server
bin/dev                # Start development server (if using Procfile)
```

Development URL: http://localhost:3000

### Testing
```bash
bin/rails test                    # Run all tests
bin/rails test test/path/file_test.rb  # Run single test file
bin/rails test:system             # Run system tests
```

### Database
```bash
bin/rails db:create            # Create database
bin/rails db:migrate           # Run migrations
bin/rails db:seed              # Load seed data
bin/rails db:reset             # Drop, create, migrate, and seed
```

### Console
```bash
bin/rails console              # Open Rails console
bin/rails dbconsole            # Open database console
```

## Architecture Overview

### MCP Server Implementation

This application implements the Model Context Protocol (MCP) server specification, which enables AI models to:
- Access external data sources through a standardized interface
- Execute tools and functions in a controlled manner
- Maintain context across interactions
- Handle resources and capabilities dynamically

**Key Components**:
- MCP protocol handlers for request/response cycles
- Resource management for data access
- Tool/function registry for available operations
- Session and context management

### Database Architecture

**SQLite Configuration**:
- Lightweight, serverless database
- File-based storage for simplicity
- Suitable for development and small-to-medium deployments
- Configured in `config/database.yml`

### Rails 8 Features

This project leverages Rails 8 capabilities:
- Modern asset pipeline with Propshaft or Importmap
- Hotwire (Turbo + Stimulus) for reactive UIs without complex JavaScript
- Solid Queue for background jobs (optional, database-backed)
- Solid Cache for caching (optional, database-backed)
- Action Cable for WebSocket connections if needed

## MCP Protocol Endpoints

Document your MCP endpoints here as you develop them:

### Resources
- List available resources
- Get resource content
- Subscribe to resource updates

### Tools
- Register available tools
- Execute tool requests
- Handle tool results

### Prompts
- Define prompt templates
- Handle prompt requests
- Manage prompt context

## Code Structure

```
app/
├── controllers/       # HTTP request handlers, MCP protocol endpoints
├── models/           # Data models and business logic
├── services/         # MCP service layer, protocol implementations
├── jobs/             # Background job processors
└── views/            # Templates (if building admin/debug UI)

config/
├── routes.rb         # Route definitions
└── database.yml      # SQLite configuration

db/
├── migrate/          # Database migrations
└── seeds.rb          # Seed data

test/
├── controllers/      # Controller tests
├── models/          # Model tests
├── services/        # Service layer tests
└── system/          # End-to-end tests
```

## Development Workflow

1. **Define MCP Resources**: Start by identifying what data/resources your server will expose
2. **Implement Protocol Handlers**: Create controllers/services to handle MCP requests
3. **Add Business Logic**: Implement models and services for core functionality
4. **Write Tests**: Ensure reliability with comprehensive test coverage
5. **Document APIs**: Keep this file updated with endpoint documentation

## Coding Style

Read from STYLE.md file.

## Best Practices

- Follow Rails conventions and the MCP specification
- Keep controllers thin, move logic to models/services
- Write tests for all MCP protocol interactions
- Use meaningful commit messages
- Document complex MCP protocol flows
- Handle errors gracefully with appropriate MCP error responses

## Resources

- [Model Context Protocol Specification](https://modelcontextprotocol.io/specification/2025-11-25)
- [Rails 8 Guides](https://guides.rubyonrails.org)
- [Ruby 3.4 Documentation](https://docs.ruby-lang.org/en/3.4/)
