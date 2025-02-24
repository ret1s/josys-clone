class IntegrationUsersController < ApplicationController
  before_action :authenticate_user!
  before_action :authenticate_admin!

  def index
    if params[:integration_id]
      @integration_users = IntegrationUser.where(integration_id: params[:integration_id])
    else
      @integration_users = IntegrationUser.all
    end
    app_name = App.find(Integration.find(params[:integration_id]).app_id).name.downcase
    render "integration_users/#{app_name}"
  end
end
