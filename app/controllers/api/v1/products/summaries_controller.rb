class Api::V1::Products::SummariesController < Api::V1::BaseController
  def index
    summary, events = Products::SummaryService.generate
    render_json_success({ summary: summary || "No summary available", events: events })
  rescue Anthropic::Errors::Error => e
    render_json_error("Failed to generate summary: #{e.message}", status: :internal_server_error)
  rescue StandardError => e
    render_json_error("An error occurred: #{e.message}", status: :internal_server_error)
  end
end
