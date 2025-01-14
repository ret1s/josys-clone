class DatadogController < ApplicationController
  def index
    users = DatadogService.get_all_users
    render json: users
  rescue StandardError => e
    render json: { error: e.message }, status: :internal_server_error
  end

  def active_users
    active_users = DatadogService.get_active_users
    render json: active_users
  rescue StandardError => e
    render json: { error: e.message }, status: :internal_server_error
  end
end
