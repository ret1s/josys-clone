class BitbucketAccountsController < ApplicationController
  include EncryptionHelper
  before_action :authenticate_user!
  before_action :authenticate_admin!

  def new
    @integration = Integration.new
  end

  def create
    begin
      users = BitbucketService.get_all_users(params[:integration][:workspace_name], params[:integration][:access_token])
    rescue StandardError
      flash[:notice] = "Invalid credentials"
      redirect_to new_bitbucket_account_path
      return
    end

    begin
      integration = Integration.create!(app_id: App.find_by(name: "Bitbucket").id,
                                        provisioner_id: current_user.id,
                                        label: params[:integration][:label].blank? ? "-" : params[:integration][:label],
                                        last_refresh_at: Time.now,
                                        credentials: {
                                          access_token: encrypt(params[:integration][:access_token]),
                                          workspace_name: params[:integration][:workspace_name]
                                        },
                                        workspace_id: Time.now.to_i
      )
    rescue StandardError
      flash[:notice] = "Integration already exists"
      redirect_to new_bitbucket_account_path
      return
    end

    GetBitbucketDataJob.perform_later(params[:integration][:access_token], params[:integration][:workspace_name], integration.id)

    redirect_to user_integrations_integrations_path(app_id: integration.app_id)
  rescue StandardError => e
    flash[:notice] = "Internal Server Error"
    redirect_to new_bitbucket_account_path
  end

  def refresh
    RefreshBitbucketDataJob.perform_later(params[:integration_id])
    redirect_to user_integrations_integrations_path(app_id: App.find_by(name: "Bitbucket").id), notice: "Refresh successfully triggered! Reload to see the changes."
  end
end
