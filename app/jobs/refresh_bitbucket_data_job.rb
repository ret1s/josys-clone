class RefreshBitbucketDataJob < ApplicationJob
  include EncryptionHelper
  queue_as :default

  def perform(*args)
    integration_id = args[0]
    integration = Integration.find(integration_id)
    integration_users = IntegrationUser.where(integration_id: integration_id)
    access_token = decrypt(integration.credentials["access_token"])
    workspace_name = integration.credentials["workspace_name"]
    begin
      integration_users.destroy_all
      response = BitbucketService.get_all_users(workspace_name, access_token)
      users = response["values"]

      users.each do |user|
        IntegrationUser.create!(integration_id: integration_id,
                                integration_info: {
                                  id: user["user"]["account_id"],
                                  name: user["user"]["display_name"],
                                  nickname: user["user"]["nickname"],
                                  type: user["user"]["type"]
                                }
        )
      end
    rescue StandardError => e
      puts("Error: #{e.message}")
    end
  end
end
