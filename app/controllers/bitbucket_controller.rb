class BitbucketController < ApplicationController
  def index
    users = BitbucketService.get_all_users("taskel-it")
    render json: users
  rescue StandardError => e
    render json: { error: e.message }, status: :internal_server_error
  end
end
