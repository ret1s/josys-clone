class RefreshBitbucketDataJob < ApplicationJob
  include EncryptionHelper
  include BitbucketDataHelper
  queue_as :default

  def perform(*args)
    integration_id = args[0]
    integration = Integration.find(integration_id)
    integration_users = IntegrationUser.where(integration_id: integration_id)
    access_token = decrypt(integration.credentials["access_token"])
    workspace_name = integration.credentials["workspace_name"]
    begin
      integration_users.destroy_all
      process_bitbucket_data(access_token, integration_id, workspace_name)
    end
  end
end
