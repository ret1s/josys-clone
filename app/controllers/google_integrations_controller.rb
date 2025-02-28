require "google/apis/admin_directory_v1"
require "googleauth"
require "googleauth/stores/redis_token_store"
require "redis"
require "json"

class GoogleIntegrationsController < ApplicationController
  def new
    @integration = Integration.new
  end

  def create
    authorizer = build_authorizer
    auth_uri = authorizer.get_authorization_url(request: request)
    session[:integration_label] = params[:integration][:label]

    respond_to do |format|
      format.html { redirect_to auth_uri, allow_other_host: true }
    end
  end

  def oauth2callback
    authorizer = build_authorizer
    credentials = authorizer.handle_auth_callback(current_user.id.to_s, request)
    session[:credentials] = credentials.to_json

    begin
      integration = Integration.create(
        label: session[:integration_label],
        app_id: App.find_by(name: "Google").id,
        credentials: session[:credentials],
        last_refresh_at: Time.now,
        provisioner_id: current_user.id,
        workspace_id: Time.now
      )
    rescue StandardError => e
      redirect_to new_google_integration_path, notice: "Integration creation failed: #{e.message}"
      return
    end

    session.delete(:integration_label)
    session.delete(:credentials)

    GetGoogleDataJob.perform_later(JSON.parse(integration.credentials).first["access_token"], integration.id)

    redirect_to user_integrations_integrations_path(app_id: App.find_by(name: "Google").id)
  rescue StandardError => e
    redirect_to new_google_integration_path, notice: "Internal Server Error: #{e.message}"
  end

  private

  def build_authorizer
    client_id = Google::Auth::ClientId.from_file("config/secrets/client_secret.json")
    scope = %w[https://www.googleapis.com/auth/admin.directory.user https://www.googleapis.com/auth/admin.directory.user.readonly https://www.googleapis.com/auth/cloud-platform https://www.googleapis.com/auth/admin.reports.audit.readonly]
    token_store = Google::Auth::Stores::RedisTokenStore.new(redis: Redis.new)
    callback_uri = "http://localhost:3000/oauth2callback"
    Google::Auth::WebUserAuthorizer.new(client_id, scope, token_store, callback_uri)
  end
end