module BitbucketDataHelper
  def process_bitbucket_data(access_token, integration_id, workspace_name)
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
    rescue StandardError => e
      puts("Error: #{e.message}")
    end
  end
end
