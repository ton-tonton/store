class Tools::Products::UpdateTool < Tools::BaseTool
  title "Update product"
  description "Updates an existing product's name and description."
  input_schema(
    properties: {
      id: { type: "number", description: "The product ID" },
      name: { type: "string", description: "The new product name" },
      description: { type: "string", description: "The new product description" }
    },
    required: [ "id" ]
  )

  def self.call(id:, name: nil, description: nil, server_context:)
    product = Product.find(id)
    attributes = { name: name, description: description }.compact
    product.update!(attributes)

    MCP::Tool::Response.new([ {
      type: "text",
      text: "Product updated successfully. ID: #{product.id}, Name: #{product.name}"
    } ])
  end
end
