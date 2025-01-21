class DatadogController < ApplicationController
  include EncryptionHelper
  before_action :authenticate_user!, only: [ :disable_user, :integrate]
  skip_before_action :verify_authenticity_token, only: [ :disable_user, :integrate ]

  def integrate
    workspace_id = DatadogService.get_workspace_id(params[:api_key], params[:app_key])
    response = DatadogService.get_all_users(params[:api_key], params[:app_key])
    integration_label = params[:label].blank? ? "-": params[:label]
    users = response["data"]
    roles = response["included"].select { |item| item["type"] == "roles" }.map { |role| [ role["id"], role["attributes"]["name"] ] }.to_h
    if response
      encrypted_api_key = encrypt(params[:api_key])
      encrypted_app_key = encrypt(params[:app_key])
      Integration.create!(app_id: AppCatalog.find_by(name: "Datadog").id,
                          provisioner_id: current_user.id, # TODO: set a fixed value here if wanna test in postman easily
                          label: integration_label,
                          last_refresh_at: Time.now,
                          credentials: {
                            api_key: encrypted_api_key,
                            app_key: encrypted_app_key
                          },
                          workspace_id: workspace_id
      )
      users.map do |user|
        IntegrationUser.create!(integration_id: Integration.last.id,
                                integration_info: {
                                  id: user["id"],
                                  name: user["attributes"]["name"],
                                  email: user["attributes"]["email"],
                                  status: user["attributes"]["status"],
                                  service_account: user["attributes"]["service_account"],
                                  verified: user["attributes"]["verified"],
                                  mfa_enabled: user["attributes"]["mfa_enabled"],
                                  disabled: user["attributes"]["disabled"],
                                  roles: user["relationships"]["roles"]["data"].map { |role| roles[role["id"]] }
                                }
        )
      end
    end
    logger.info "Number of users: #{users.size}"
    render json: { message: "Integrated successfully!" }
  rescue StandardError => e
    render json: { error: e.message }, status: :internal_server_error
  end

  # def refresh
  #   workspace_id = DatadogService.get_workspace_id(params[:api_key], params[:app_key])
  #   response = DatadogService.get_all_users(params[:api_key], params[:app_key])
  #   users = response["data"]
  #   roles = response["included"].select { |item| item["type"] == "roles" }.map { |role| [ role["id"], role["attributes"]["name"] ] }.to_h
  #
  # end

  def disable_user
    DatadogService.disable_user(params[:id], params[:api_key], params[:app_key])
    head :no_content
  rescue StandardError => e
    render json: { error: e.message }, status: :internal_server_error
  end
end
