class Prompts::SummarizeProductPrompt < MCP::Prompt
  title "Summarize Product"
  description "Asks the LLM to summarize product by id"
  arguments [
    MCP::Prompt::Argument.new(
      name: "product_id",
      title: "Product ID",
      description: "Product ID",
      required: true
    )
  ]
  meta({ version: "1.0", category: "product" })

  def self.template(args, server_context:)
    product = Product.find_by(id: args[:product_id])

    MCP::Prompt::Result.new(
      description: "Summarize product prompt",
      messages: [
        MCP::Prompt::Message.new(
          role: "user",
          content: MCP::Content::Text.new(
            <<~TEXT.squish
              Below is the product with id: #{args[:product_id]}, it is a text json.
              Summarize the product use bullet to describe the product.
            TEXT
          )
        ),
        MCP::Prompt::Message.new(
          role: "user",
          content: MCP::Content::Text.new(product.to_json)
        )
      ]
    )
  end
end
