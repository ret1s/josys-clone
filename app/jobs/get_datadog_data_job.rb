class GetDatadogDataJob < ApplicationJob
  queue_as :default

  def perform(api_key, app_key, integration_id)
    response = DatadogService.get_all_users(api_key, app_key)
    users = response["data"]
    roles = response["included"].select { |item| item["type"] == "roles" }.map { |role| [ role["id"], role["attributes"]["name"] ] }.to_h
    puts(users)

    users.map do |user|
      IntegrationUser.create!(integration_id: integration_id,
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
end
