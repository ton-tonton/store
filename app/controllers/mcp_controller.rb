class McpController < ApplicationController
  skip_forgery_protection
  skip_before_action :require_authentication

  # GET /mcp
  # This action only tells that we support MCP
  def index
    head :accepted
  end

  # POST /mcp
  # Handles MCP protocol requests (resources, tools, prompts)
  def create
    result = mcp_server.handle_json(request.body.read)

    logger.info "============ Result calss: #{result.class.name} ============"
    logger.debug result
    logger.info "============================================================"

    render(json: result)
  end

  private

  def mcp_server
    server = MCP::Server.new(
      name: "store_mcp",
      title: "StoreMCP",
      version: "1.0.0",
      instructions: "This give you CRUD the products",
      tools: Tools.all,
      resources: Resources.all,
      resource_templates: ResourceTemplates.all,
      prompts: Prompts.all,
      server_context: {},
    )

    server.resources_read_handler do |params|
      [ Resources.handle(uri: params[:uri]) ]
    end

    server
  end
end
