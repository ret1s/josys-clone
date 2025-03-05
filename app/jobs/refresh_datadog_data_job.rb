class RefreshDatadogDataJob < ApplicationJob
  include EncryptionHelper
  include DatadogDataHelper
  queue_as :default

  def perform(*args)
    integration_id = args[0]
    integration = Integration.find(integration_id)
    integration_users = IntegrationUser.where(integration_id: integration_id)
    api_key = decrypt(integration.credentials["api_key"])
    app_key = decrypt(integration.credentials["app_key"])
    begin
      integration_users.destroy_all
      process_datadog_data(api_key, app_key, integration_id)
    end
  end
end
