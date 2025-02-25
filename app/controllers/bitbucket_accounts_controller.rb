class BitbucketAccountsController < ApplicationController
  def refresh
    RefreshBitbucketDataJob.perform_later(params[:integration_id])
    redirect_to user_integrations_integrations_path(app_id: App.find_by(name: "Bitbucket").id), notice: "Refresh successfully triggered! Reload to see the changes."
  end
end
