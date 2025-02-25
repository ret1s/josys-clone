class RefreshDatadogDataJob < ApplicationJob
  include EncryptionHelper
  queue_as :default

  def perform(*args)
    integration_id = args[0]
    integration = Integration.find(integration_id)
    integration_users = IntegrationUser.where(integration_id: integration_id)
    api_key = decrypt(integration.credentials["api_key"])
    app_key = decrypt(integration.credentials["app_key"])
    begin
      integration_users.destroy_all
      response = DatadogService.get_all_users(api_key, app_key)
      users = response["data"]
      roles = response["included"].select { |item| item["type"] == "roles" }.map { |role| [ role["id"], role["attributes"]["name"] ] }.to_h

      emails = users.map { |user| user["attributes"]["email"] }
      employees = Employee.where(email: emails).index_by(&:email)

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
                                },
                                employee_id: employees[user["attributes"]["email"]]&.id
        )
      rescue StandardError => e
        puts("Error: #{e.message}")
      end
    end
  end
end
