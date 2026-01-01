class Api::V1::BaseController < ActionController::API
  # # Skip CSRF token verification for API requests
  # skip_before_action :verify_authenticity_token

  # # TODO: Add API authentication if needed
  # # before_action :authenticate_api_user

  private

  def render_json_error(message, status: :unprocessable_entity)
    render json: { error: message }, status: status
  end

  def render_json_success(data, status: :ok)
    render json: data, status: status
  end
end
