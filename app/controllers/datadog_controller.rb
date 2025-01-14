class DatadogController < ApplicationController
  skip_before_action :verify_authenticity_token, only: [:disable_users]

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

  def disable_users
    DatadogService.disable_users(params[:id])
    head :no_content
  rescue StandardError => e
    render json: { error: e.message }, status: :internal_server_error
  end
end
