class DatadogController < ApplicationController
  def index
    users = DatadogService.get_all_users
    render json: users
  rescue StandardError => e
    render json: { error: e.message }, status: :internal_server_error
  end
end
