class BitbucketController < ApplicationController
  include EncryptionHelper
  skip_before_action :verify_authenticity_token, only: [ :create, :new, :get_all_users ]

  def get_all_users
    users = BitbucketService.get_all_users(params[:workspace_name], params[:access_token])
    render json: users
  rescue StandardError => e
    render json: { error: e.message }, status: :internal_server_error
  end

  def new
    @integration = Integration.new
  end

  def create
    begin
      users = BitbucketService.get_all_users(params[:integration][:workspace_name], params[:integration][:access_token])
    rescue StandardError
      flash[:notice] = "Invalid credentials"
      redirect_to bitbucket_new_path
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
      redirect_to bitbucket_new_path
      return
    end

    GetBitbucketDataJob.perform_later(params[:integration][:access_token], params[:integration][:workspace_name], integration.id)

    redirect_to user_integrations_integrations_path(app_id: integration.app_id)
  rescue StandardError => e
    flash[:notice] = "Internal Server Error"
    redirect_to bitbucket_new_path
  end

  def refresh
    RefreshBitbucketDataJob.perform_later(params[:id])
    redirect_to user_integrations_integrations_path(app_id: App.find_by(name: "Bitbucket").id), notice: "Refresh successfully triggered! Reload to see the changes."
  end
end
