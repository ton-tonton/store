class Tools::Products::UpdateTool < Tools::BaseTool
  title "Update product"
  description "Updates an existing product's name and description."
  input_schema(
    properties: {
      id: { type: "number", description: "The product ID" },
      name: { type: "string", description: "The new product name" },
      description: { type: "string", description: "The new product description" },
      image: {
        type: "object",
        description: "Optional product image (base64-encoded)",
        properties: {
          data: { type: "string", description: "Base64-encoded image data" },
          mimeType: { type: "string", description: "Image MIME type (e.g., image/png, image/jpeg)" }
        }
      }
    },
    required: [ "id" ]
  )

  def self.call(id:, name: nil, description: nil, image: nil, server_context:)
    product = Product.find(id)
    attributes = { name: name, description: description }.compact
    product.update!(attributes)

    if image && image[:data] && image[:mimeType]
      image_data = Base64.strict_decode64(image[:data])
      filename = "product_#{product.name}.#{mime_type_to_extension(image[:mimeType])}"
      product.featured_image.attach(
        io: StringIO.new(image_data),
        filename: filename,
        content_type: image[:mimeType]
      )
    end

    MCP::Tool::Response.new([ {
      type: "text",
      text: "Product updated successfully. ID: #{product.id}, Name: #{product.name}"
    } ])
  end

  private

  def self.mime_type_to_extension(mime_type)
    case mime_type
    when "image/png" then "png"
    when "image/jpeg", "image/jpg" then "jpg"
    when "image/gif" then "gif"
    when "image/webp" then "webp"
    else
      raise "Unsupported MIME type: #{mime_type}"
    end
  end
end
