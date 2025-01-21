class DatadogController < ApplicationController
  include EncryptionHelper
  before_action :authenticate_user!, only: [ :disable_user, :integrate, :get_user_test ]
  skip_before_action :verify_authenticity_token, only: [ :disable_user, :integrate, :get_user_test ]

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

  # This is a test endpoint to parse the response from Datadog API
  def get_user_test
    response = DatadogService.get_all_users(params[:api_key], params[:app_key])
    users = response["data"]
    roles = response["included"].select { |item| item["type"] == "roles" }.map { |role| [ role["id"], role["attributes"]["name"] ] }.to_h
    res = users.map do |user|
      {
        id: user["id"],
        name: user["attributes"]["name"],
        email: user["attributes"]["email"],
        status: user["attributes"]["status"],
        roles: user["relationships"]["roles"]["data"].map { |role| roles[role["id"]] }
      }
    end
    render json: res
  rescue StandardError => e
    render json: { error: e.message }, status: :internal_server_error
  end

  # This is a test endpoint to get the current user
  def get_current_user
    logger.info "Current user id: #{current_user.id}"
    render json: { current_user: current_user }
  end

  def disable_user
    DatadogService.disable_user(params[:id], params[:api_key], params[:app_key])
    head :no_content
  rescue StandardError => e
    render json: { error: e.message }, status: :internal_server_error
  end
end
