class GoogleAccountsController < ApplicationController
  def refresh
    RefreshGoogleDataJob.perform_later(params[:integration_id])
    redirect_to user_integrations_integrations_path(app_id: App.find_by(name: "Google").id), notice: "Refresh successfully triggered! Reload to see the changes."
  end

  def view_app_usage
    @end_time = GoogleService.view_app_usage(params[:access_token], params[:user_key], params[:integration_id])
    @app_usage = GoogleAppUsage.where(integration_id: params[:integration_id])
  end

  def view_app_usage_all
    @end_time = GoogleService.view_app_usage(params[:access_token], "all", params[:integration_id])
    @app_usage = GoogleAppUsage.where(integration_id: params[:integration_id])
  end
end
