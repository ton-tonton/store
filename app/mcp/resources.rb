module Resources
  def self.all
    [
      MCP::Resource.new(
        uri: "store://products",
        name: "products",
        title: "Products",
        description: "List all products",
        mime_type: "application/json",
      )
    ]
  end

  def self.handle(uri:)
    # Parse URI to extract path after store://
    path = uri.sub("store://", "")

    # Match against different patterns
    if path == "products"
      # Return all products
      {
        uri: uri,
        mime_type: "application/json",
        text: Product.all.to_json
      }
    elsif match = path.match(/^products\/(\d+)$/)
      # Extract ID and find specific product
      product_id = match[1].to_i
      product = Product.find_by(id: product_id)

      if product
        {
          uri: uri,
          mime_type: "application/json",
          text: product.to_json
        }
      else
        {
          uri: uri,
          mime_type: "application/json",
          text: { error: "Product not found" }.to_json
        }
      end
    else
      {
        uri: uri,
        mime_type: "application/json",
        text: { error: "Unknown resource" }.to_json
      }
    end
  end
end
