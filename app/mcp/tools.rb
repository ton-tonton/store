module Tools
  def self.all
    # Recursively find all classes that inherit from MCP::Tool
    # in the Tools module and its nested modules
    find_tool_classes(self)
  end

  private

  def self.find_tool_classes(mod)
    tools = []

    mod.constants.each do |const_name|
      const = mod.const_get(const_name)

      if const.is_a?(Class) && const < MCP::Tool && const != BaseTool
        # This is a tool class, add it
        tools << const
      elsif const.is_a?(Module) && const != mod
        # This is a nested module, recursively search it
        tools.concat(find_tool_classes(const))
      end
    end

    tools
  end
end
