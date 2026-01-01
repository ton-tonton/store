class Tools::Products::ListTool < Tools::BaseTool
  title "List products"
  description "Returns a list of all products."
  input_schema(
    properties: {},
    required: []
  )

  def self.call(server_context:)
    products = Product.all.select(:id, :name).as_json

    MCP::Tool::Response.new([ {
      type: "text",
      text: "Found #{products.size} product(s):\n#{JSON.pretty_generate(products)}"
    } ])
  end
end
