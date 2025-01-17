class BitbucketController < ApplicationController
  skip_before_action :verify_authenticity_token, only: [ :get_all_users ]

  def get_all_users
    users = BitbucketService.get_all_users(params[:workspace_name], params[:access_token])
    render json: users
  rescue StandardError => e
    render json: { error: e.message }, status: :internal_server_error
  end
end
