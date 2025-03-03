class RefreshGoogleDataJob < ApplicationJob
  include GoogleDataHelper
  queue_as :default

  def perform(*args)
    integration_id = args[0]
    integration = Integration.find(integration_id)
    integration_users = IntegrationUser.where(integration_id: integration_id)
    access_token = JSON.parse(integration.credentials).first["access_token"]
    begin
      integration_users.destroy_all
      process_google_data(access_token, integration_id)
    end
  end
end
