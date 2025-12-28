module Tools
  def self.all
    # Get all constants defined in the Tools module that are classes
    # and inherit from MCP::Tool, but exclude BaseTool itself
    constants.map { |const_name| const_get(const_name) }
             .select { |const| const.is_a?(Class) && const < MCP::Tool && const != BaseTool }
  end
end
