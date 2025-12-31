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

    product_data = {
      id: product.id,
      name: product.name,
      description: product.description.to_plain_text,
      created_at: product.created_at,
      updated_at: product.updated_at
    }

    content = [ {
      type: "text",
      text: "Product details:\n#{JSON.pretty_generate(product_data)}"
    } ]

    if product.featured_image.attached?
      image_data = product.featured_image.download
      base64_data = Base64.strict_encode64(image_data)

      content << {
        type: "image",
        data: base64_data,
        mimeType: product.featured_image.content_type,
        annotations: {
          audience: [ "user" ],
          priority: 0.9
        }
      }
    end

    MCP::Tool::Response.new(content)
  end
end
