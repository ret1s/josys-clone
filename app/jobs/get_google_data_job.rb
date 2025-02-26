class GetGoogleDataJob < ApplicationJob
  queue_as :default

  def perform(access_token, integration_id)
    response = GoogleService.get_all_users(access_token)
    users = response["users"]

    # TODO: modify this later when being able to access this api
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
