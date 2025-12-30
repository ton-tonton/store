class Tools::Products::DeleteTool < Tools::BaseTool
  title "Delete product"
  description "Deletes a product by ID."
  input_schema(
    properties: {
      id: { type: "number", description: "The product ID to delete" }
    },
    required: [ "id" ]
  )

  def self.call(id:, server_context:)
    product = Product.find(id)
    product_name = product.name
    product.destroy!

    MCP::Tool::Response.new([ {
      type: "text",
      text: "Product '#{product_name}' (ID: #{id}) deleted successfully."
    } ])
  end
end
