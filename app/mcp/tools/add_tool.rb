class Tools::AddTool < MCP::Tool
  title "Add numbers"
  description "Adds two numbers."
  input_schema(
    properties: {
      a: { type: "number" },
      b: { type: "number" }
    },
    required: [ "a", "b" ],
  )

  class << self
    def call(a:, b:)
      MCP::Tool::Response.new([ {
        type: "text",
        text: "The sum of #{a} and #{b} is #{a + b}"
      } ])
    end
  end
end
