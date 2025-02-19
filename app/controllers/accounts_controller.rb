class AccountsController < ApplicationController
  include EncryptionHelper

  def edit
    @integration_user = IntegrationUser.find_by(id: params[:id])
  end

  def update
    credential = Integration.find(params[:integration_id]).credentials
    DatadogService.update_user(IntegrationUser.find(params[:id]).integration_info["id"], decrypt(credential["api_key"]), decrypt(credential["app_key"]), params[:name], params[:email], params[:disabled])
    redirect_to user_integrations_integrations_path(app_id: 1), notice: "User updated successfully!"
  end
end
