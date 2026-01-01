class Products::SummaryService
  ANTHROPIC_MCP_SERVER_URL = "https://f0b5ad86e363.ngrok-free.app/mcp"

  def self.generate
    client = Anthropic::Client.new(api_key: Rails.application.credentials.anthropic_api_key)

    stream = client.beta.messages.stream(
      model: "claude-haiku-4-5",
      max_tokens: 64_000,
      messages: [
        {
          role: "user",
          content: <<~TEXT.squish
            Retrieve and summarize all available products in the store-mcp.

            Instructions:
            1. First, use the "products list" tool to retrieve all available products.
            2. Then, for each product, use the "products get" tool to retrieve detailed information.
            3. Provide a concise summary of each product using bullet points.

            Present the information in a clear, organized format that's easy to read.
          TEXT
        }
      ],
      mcp_servers: [
        {
          type: "url",
          url: ANTHROPIC_MCP_SERVER_URL,
          name: "store-mcp"
        }
      ],
      tools: [
        {
          type: "mcp_toolset",
          mcp_server_name: "store-mcp"
        }
      ],
      betas: [ "mcp-client-2025-11-20" ]
    )

    # Consume the stream to allow it to complete
    events = []
    stream.each do |event|
      events << event
    end

    # Return the accumulated message
    [ stream.accumulated_message, events ]
  end
end
