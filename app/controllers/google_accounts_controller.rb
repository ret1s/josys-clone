class GoogleAccountsController < ApplicationController
  def update
  end

  def edit
  end

  def make_admin
  end

  def refresh
    RefreshGoogleDataJob.perform_later(params[:integration_id])
    redirect_to user_integrations_integrations_path(app_id: App.find_by(name: "Google").id), notice: "Refresh successfully triggered! Reload to see the changes."
  end
end
