class RefreshGoogleDataJob < ApplicationJob
  queue_as :default

  def perform(*args)
    integration_id = args[0]
    integration = Integration.find(integration_id)
    integration_users = IntegrationUser.where(integration_id: integration_id)
    access_token = JSON.parse(integration.credentials).first["access_token"]
    begin
      integration_users.destroy_all
      response = GoogleService.get_all_users(access_token, integration_id)
      users = response["users"]

      emails = users.map { |user| user["primaryEmail"] }
      employees = Employee.where(email: emails).index_by(&:email)

      users.each do |user|
        IntegrationUser.create!(integration_id: integration_id,
                                integration_info: {
                                  id: user["id"],
                                  email: user["primaryEmail"],
                                  name: user["name"]["fullName"],
                                  is_admin: user["isAdmin"],
                                  is_delegated_admin: user["isDelegatedAdmin"],
                                  is_suspended: user["suspended"],
                                  is_mailbox_setup: user["isMailboxSetup"],
                                  last_login_time: user["lastLoginTime"]
                                },
                                employee_id: employees[user["primaryEmail"]]&.id
        )
      rescue StandardError => e
        puts("Error: #{e.message}")
      end
    end
  end
end
