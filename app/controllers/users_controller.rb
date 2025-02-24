class UsersController < ApplicationController
  before_action :authenticate_user!
  before_action :authenticate_admin!

  def index
    @users = User.where(organization_id: current_user.organization_id)
  end

  def integration_accounts
    @integration_user = IntegrationUser.where(matching_user_id: params[:id])
  end
end
