module Prompts
  def self.all
    # Get all constants defined in the Prompts module that are classes
    # and inherit from MCP::Prompt
    constants.map { |const_name| const_get(const_name) }
             .select { |const| const.is_a?(Class) && const < MCP::Prompt }
  end
end
