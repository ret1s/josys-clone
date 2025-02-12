class DatadogController < ApplicationController
  include EncryptionHelper
  before_action :authenticate_user!, only: [ :disable_user, :new, :create ]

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
    integration = Integration.find(params[:id])
    integration_users = IntegrationUser.where(integration_id: params[:id])
    api_key = decrypt(integration.credentials["api_key"])
    app_key = decrypt(integration.credentials["app_key"])
    puts("api_key: #{api_key} - app_key: #{app_key}")
    begin
      integration_users.destroy_all
      GetDatadogDataJob.perform_later(api_key, app_key, params[:id])
      flash[:notice] = "Refresh successfully! Reload the page to see the changes."
      render inline: "<script>setTimeout(function(){ location.reload(); }, 2000);</script>"
    rescue StandardError => e
      render json: { error: e.message }, status: :internal_server_error
    end
  end

  def disable_user
    DatadogService.disable_user(params[:id], params[:api_key], params[:app_key])
    head :no_content
  rescue StandardError => e
    render json: { error: e.message }, status: :internal_server_error
  end
end
