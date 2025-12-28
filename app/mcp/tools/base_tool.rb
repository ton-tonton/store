class Tools::BaseTool < MCP::Tool
  def self.inherited(subclass)
    super

    # Automatically wrap the call method with error handling
    subclass.singleton_class.prepend(Module.new do
      def call(**args)
        super
      rescue StandardError => e
        handle_error(e)
      end
    end)
  end

  def self.handle_error(e)
    MCP::Tool::Response.new(
      [ {
        type: "text",
        text: e.message
      } ],
      error: true
    )
  end
end
