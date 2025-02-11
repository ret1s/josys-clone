class DatadogController < ApplicationController
  include EncryptionHelper
  before_action :authenticate_user!, only: [ :disable_user, :new, :create ]
  skip_before_action :verify_authenticity_token, only: [ :disable_user, :new, :create ]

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

    integration_label = params[:integration][:label].blank? ? "-" : params[:integration][:label]
    encrypted_api_key = encrypt(params[:integration][:api_key])
    encrypted_app_key = encrypt(params[:integration][:app_key])

    begin
      integration = Integration.create!(app_id: App.find_by(name: "Datadog").id,
                                        provisioner_id: current_user.id,
                                        label: integration_label,
                                        last_refresh_at: Time.now,
                                        credentials: {
                                          api_key: encrypted_api_key,
                                          app_key: encrypted_app_key
                                        },
                                        workspace_id: workspace_id
      )
    rescue StandardError
      flash[:notice] = "Integration already exists"
      redirect_to datadog_new_path
      return
    end

    GetAllUsersJob.perform_later(params[:integration][:api_key], params[:integration][:app_key], integration.id)

    redirect_to user_integrations_integrations_path(app_id: integration.app_id), notice: "Integrated successfully!"
  rescue StandardError => e
    flash[:notice] = "Internal Server Error"
    redirect_to datadog_new_path
  end
  def refresh
    begin
      response = DatadogService.get_all_users(params[:api_key], params[:app_key])
      users = response["data"]
      roles = response["included"].select { |item| item["type"] == "roles" }.map { |role| [ role["id"], role["attributes"]["name"] ] }.to_h

      # TODO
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

  private

  def integration_params
    params.require(:integration).permit(:api_key, :app_key, :label)
  end
end
