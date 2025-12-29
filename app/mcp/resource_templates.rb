module ResourceTemplates
  def self.all
    [
      MCP::ResourceTemplate.new(
        uri_template: "store://products/{id}",
        name: "product",
        title: "Product",
        description: "Get product by id",
        mime_type: "application/json",
      )
    ]
  end
end
