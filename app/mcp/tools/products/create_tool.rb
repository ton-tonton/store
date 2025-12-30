class Tools::Products::CreateTool < Tools::BaseTool
  title "Create product"
  description "Creates a new product with the specified name and description."
  input_schema(
    properties: {
      name: { type: "string", description: "The product name" },
      description: { type: "string", description: "The product description" }
    },
    required: [ "name", "description" ]
  )

  def self.call(name:, description:, server_context:)
    product = Product.create!(name: name, description: description)

    MCP::Tool::Response.new([ {
      type: "text",
      text: "Product created successfully. ID: #{product.id}, Name: #{product.name}"
    } ])
  end
end
