class DatadogController < ApplicationController
  include EncryptionHelper
  before_action :authenticate_user!, only: [ :disable_user, :new, :create, :edit_user, :update_user ]

  def new
    @integration = Integration.new
  end

  def create
    begin
      workspace_id = DatadogService.get_workspace_id(params[:integration][:api_key], params[:integration][:app_key])
    rescue StandardError
      flash[:notice] = "Invalid credentials"
      redirect_to datadog_new_path
      return
    end

    begin
      integration = Integration.create!(app_id: App.find_by(name: "Datadog").id,
                                        provisioner_id: current_user.id,
                                        label: params[:integration][:label].blank? ? "-" : params[:integration][:label],
                                        last_refresh_at: Time.now,
                                        credentials: {
                                          api_key: encrypt(params[:integration][:api_key]),
                                          app_key: encrypt(params[:integration][:app_key])
                                        },
                                        workspace_id: workspace_id
      )
    rescue StandardError
      flash[:notice] = "Integration already exists"
      redirect_to datadog_new_path
      return
    end

    GetDatadogDataJob.perform_later(params[:integration][:api_key], params[:integration][:app_key], integration.id)

    redirect_to user_integrations_integrations_path(app_id: integration.app_id), notice: "Integrated successfully!"
  rescue StandardError => e
    flash[:notice] = "Internal Server Error"
    redirect_to datadog_new_path
  end

  def refresh
    RefreshDatadogDataJob.perform_later(params[:id])
    redirect_to user_integrations_integrations_path(app_id: App.find_by(name: "Datadog").id), notice: "Refresh successfully triggered! Reload to see the changes."
  end

  def disable_user
    DatadogService.disable_user(params[:id], params[:api_key], params[:app_key])
    redirect_to user_integrations_integrations_path(app_id: App.find_by(name: "Datadog").id), notice: "Disabled successfully! You have to refresh to see the changes."
  end

  def edit_user
    @integration_user = IntegrationUser.find_by(id: params[:id])
  end

  def update_user
    DatadogService.update_user(params[:id], params[:api_key], params[:app_key], params[:name], params[:email], params[:disabled])
    redirect_to user_integrations_integrations_path(app_id: 1), notice: "User updated successfully!"
  end
end
