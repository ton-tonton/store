class Tools::Products::GetTool < Tools::BaseTool
  title "Get product"
  description "Retrieves detailed information about a specific product by ID."
  input_schema(
    properties: {
      id: { type: "number", description: "The product ID" }
    },
    required: [ "id" ]
  )

  def self.call(id:, server_context:)
    product = Product.find(id)

    if product.featured_image.attached?
      image_url = Rails.application.routes.url_helpers.rails_blob_url(product.featured_image)
    else
      image_url = nil
    end

    product_data = {
      id: product.id,
      name: product.name,
      description: product.description.to_plain_text,
      image_url: image_url,
      created_at: product.created_at,
      updated_at: product.updated_at
    }

    content = [ {
      type: "text",
      text: "Product details:\n#{JSON.pretty_generate(product_data)}"
    } ]

    MCP::Tool::Response.new(content)
  end
end
