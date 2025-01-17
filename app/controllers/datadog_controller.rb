class DatadogController < ApplicationController
  skip_before_action :verify_authenticity_token, only: [ :disable_users, :get_all_users ]

  def get_all_users
    users = DatadogService.get_all_users(params[:api_key], params[:app_key])
    render json: users
  rescue StandardError => e
    render json: { error: e.message }, status: :internal_server_error
  end

  def disable_users
    DatadogService.disable_users(params[:id], params[:api_key], params[:app_key])
    head :no_content
  rescue StandardError => e
    render json: { error: e.message }, status: :internal_server_error
  end
end
