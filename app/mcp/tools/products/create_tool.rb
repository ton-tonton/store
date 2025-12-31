class Tools::Products::CreateTool < Tools::BaseTool
  title "Create product"
  description "Creates a new product with the specified name and description."
  input_schema(
    properties: {
      name: { type: "string", description: "The product name" },
      description: { type: "string", description: "The product description" },
      image: {
        type: "object",
        description: "Optional product image (base64-encoded)",
        properties: {
          data: { type: "string", description: "Base64-encoded image data" },
          mimeType: { type: "string", description: "Image MIME type (e.g., image/png, image/jpeg)" }
        }
      }
    },
    required: [ "name", "description" ]
  )

  def self.call(name:, description:, image: nil, server_context:)
    product = Product.create!(name: name, description: description)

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
      text: "Product created successfully. ID: #{product.id}, Name: #{product.name}"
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
