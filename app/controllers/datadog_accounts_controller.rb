class DatadogAccountsController < ApplicationController
  include EncryptionHelper
  before_action :authenticate_user!

  def edit
    @integration_user = IntegrationUser.find_by(id: params[:id])
  end

  def update
    credential = Integration.find(params[:integration_id]).credentials
    DatadogService.update_user(IntegrationUser.find(params[:id]).integration_info["id"], decrypt(credential["api_key"]), decrypt(credential["app_key"]), params[:name], params[:email], params[:disabled])
    redirect_to user_integrations_integrations_path(app_id: 1), notice: "User updated successfully!"
  end

  def refresh
    RefreshDatadogDataJob.perform_later(params[:integration_id])
    redirect_to user_integrations_integrations_path(app_id: App.find_by(name: "Datadog").id), notice: "Refresh successfully triggered! Reload to see the changes."
  end

  def disable
    credential = Integration.find(params[:integration_id]).credentials
    DatadogService.disable_user(params[:id], decrypt(credential["api_key"]), decrypt(credential["app_key"]))
    redirect_to user_integrations_integrations_path(app_id: App.find_by(name: "Datadog").id), notice: "Disabled successfully! You have to refresh to see the changes."
  end
end
