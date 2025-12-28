class Tools::AddTool < Tools::BaseTool
  title "Add numbers"
  description "Adds two numbers."
  input_schema(
    properties: {
      a: { type: "number" },
      b: { type: "number" }
    },
    required: [ "a", "b" ],
  )

  def self.call(a:, b:, server_context:)
    raise "The first number must be a positive number" unless a.positive?
    raise "The second number must be a positive number" unless b.positive?

    MCP::Tool::Response.new([ {
      type: "text",
      text: "The sum of #{a} and #{b} is #{a + b}"
    } ])
  end
end
