class DatadogController < ApplicationController
  # before_action :authenticate_user!
  skip_before_action :verify_authenticity_token, only: [ :disable_user, :get_all_users, :get_user_test ]

  def get_all_users
    response = DatadogService.get_all_users(params[:api_key], params[:app_key])
    users = response["data"]
    roles = response["included"].select { |item| item["type"] == "roles" }.map { |role| [ role["id"], role["attributes"]["name"] ] }.to_h
    new_integration_users = []
    if response
      Integration.create!(label: "",
                          app_id: AppCatalog.find_by(name: "Datadog").id,
                          provisioner_id: 2, # TODO: current_user.id not work here
                          label: "-",
                          last_refresh_at: Time.now,
                          credentials: { api_key: params[:api_key], app_key: params[:app_key] }
      )
      users.map do |user|
        new_user = IntegrationUser.create!(integration_id: Integration.last.id,
                                integration_info: { id: user["id"],
                                                    name: user["attributes"]["name"],
                                                    email: user["attributes"]["email"],
                                                    status: user["attributes"]["status"],
                                                    roles: user["relationships"]["roles"]["data"].map { |role| roles[role["id"]] }
                                }
        )
        new_integration_users << new_user
      end
    end
    render json: new_integration_users
  rescue StandardError => e
    render json: { error: e.message }, status: :internal_server_error
  end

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

  def disable_user
    DatadogService.disable_user(params[:id], params[:api_key], params[:app_key])
    head :no_content
  rescue StandardError => e
    render json: { error: e.message }, status: :internal_server_error
  end
end
