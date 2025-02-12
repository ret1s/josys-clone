class GetBitbucketDataJob < ApplicationJob
  queue_as :default

  def perform(access_token, workspace_name, integration_id)
    response = BitbucketService.get_all_users(workspace_name, access_token)
    users = response["values"]

    users.each do |user|
      IntegrationUser.create!(integration_id: integration_id,
                              integration_info: {
                                id: user["user"]["account_id"],
                                name: user["user"]["display_name"],
                                uuid: user["user"]["account_id"],
                                nickname: user["user"]["nickname"],
                                type: user["user"]["type"]
                              }
      )
    end
  end
end
